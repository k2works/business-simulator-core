---------------------------- MODULE Registration ----------------------------
(***************************************************************************)
(* 業務システムへの登録 1 件を、送る前の記録から結果が決まるまでたどる。     *)
(* 確かめること: 二重に登録しない（BR-35）、本番に登録しない（BR-28、BR-36）。 *)
(* 設計の正本: docs/design/simulation-engine/architecture_backend.md        *)
(***************************************************************************)
EXTENDS Naturals, Sequences, FiniteSets

CONSTANTS
  Workers,       \* 担当になりうるプロセス
  MaxTime,       \* 調べる時間の長さ
  Lease,         \* 担当の期限の長さ
  RespWait,      \* 応答を待つ時間
  SendBy,        \* 送る前の記録から、送り始めてよい締め切りまで
  MaxDelay,      \* 送った登録が、相手に遅れて受け付けられうる最長の時間
  Settle,        \* 送る前の記録から、確かめの照会までに必ずあける時間
  CheckSendBy,   \* 送る直前に、締め切りを確かめるか
  DrainOnChange, \* 区分の変更を、送った登録が片付くまで待たせるか
  PartnerDedup   \* 相手が、操作の番号で二重を防ぐか

VARIABLES
  now, owner, leaseUntil,
  local,     \* プロセスの記憶: "idle"、"prepared"（記録した、まだ送っていない）、"waiting"
  mine,      \* プロセスが受け持つ試みの番号
  attempts,  \* 送る前の記録（時刻の列）。消えない
  net,       \* 送ったが、まだ受け付けられていない登録
  status,    \* 操作の結果（データベースの値）
  class,     \* 接続先の区分
  count,     \* 相手が受け付けた登録の数
  prodHits   \* 区分が本番になった後に受け付けた登録の数

vars == <<now, owner, leaseUntil, local, mine, attempts, net, status, class, count, prodHits>>

None == "none"
Final == {"success", "halted"}
LastAt == attempts[Len(attempts)]
Settled == IF attempts = <<>> \/ status = "success" THEN TRUE ELSE now >= LastAt + Settle

Init ==
  /\ now = 0 /\ owner = None /\ leaseUntil = 0
  /\ local = [w \in Workers |-> "idle"] /\ mine = [w \in Workers |-> 0]
  /\ attempts = <<>> /\ net = {} /\ status = "planned" /\ class = "test"
  /\ count = 0 /\ prodHits = 0

\* 時間が進む。相手が受け付ける最長の時間を過ぎた登録は、届くか消えるかのどちらかになる
Tick ==
  /\ now < MaxTime
  /\ \A m \in net : m.at + MaxDelay > now
  /\ now' = now + 1
  /\ UNCHANGED <<owner, leaseUntil, local, mine, attempts, net, status, class, count, prodHits>>

\* 担当の期限が切れていれば、だれでも担当になれる
TakeOver(w) ==
  /\ status \notin Final /\ now >= leaseUntil
  /\ owner' = w /\ leaseUntil' = now + Lease
  /\ UNCHANGED <<now, local, mine, attempts, net, status, class, count, prodHits>>

Renew(w) ==
  /\ owner = w /\ now < leaseUntil /\ status \notin Final
  /\ leaseUntil' = now + Lease
  /\ UNCHANGED <<now, owner, local, mine, attempts, net, status, class, count, prodHits>>

\* 関門の 2〜6: 区分、担当、期限を確かめ、送る前の記録を書く（1 つのトランザクション）
Prepare(w) ==
  /\ owner = w /\ leaseUntil > now + RespWait
  /\ local[w] = "idle" /\ status \in {"planned", "resend"} /\ class = "test"
  /\ attempts' = Append(attempts, now)
  /\ mine' = [mine EXCEPT ![w] = Len(attempts) + 1]
  /\ local' = [local EXCEPT ![w] = "prepared"]
  /\ status' = "pending"
  /\ UNCHANGED <<now, owner, leaseUntil, net, class, count, prodHits>>

\* 関門の 7: 送る。記録から送るまでの間に、プロセスは長く止まることがある
Send(w) ==
  /\ local[w] = "prepared"
  /\ CheckSendBy => now <= attempts[mine[w]] + SendBy
  /\ net' = net \cup {[n |-> mine[w], by |-> w, at |-> now]}
  /\ local' = [local EXCEPT ![w] = "waiting"]
  /\ UNCHANGED <<now, owner, leaseUntil, mine, attempts, status, class, count, prodHits>>

GiveUpSend(w) ==
  /\ local[w] = "prepared" /\ CheckSendBy /\ now > attempts[mine[w]] + SendBy
  /\ local' = [local EXCEPT ![w] = "idle"]
  /\ UNCHANGED <<now, owner, leaseUntil, mine, attempts, net, status, class, count, prodHits>>

\* 相手が受け付ける。応答は、担当に届くことも、失われることもある
Deliver(m) ==
  /\ m \in net /\ net' = net \ {m}
  /\ count' = IF PartnerDedup /\ count > 0 THEN count ELSE count + 1
  /\ prodHits' = IF class = "prod" THEN prodHits + 1 ELSE prodHits
  /\ \/ /\ local[m.by] = "waiting" /\ mine[m.by] = m.n
        /\ now <= m.at + RespWait /\ owner = m.by /\ status = "pending"
        /\ status' = "success"
        /\ local' = [local EXCEPT ![m.by] = "idle"]
     \/ UNCHANGED <<status, local>>
  /\ UNCHANGED <<now, owner, leaseUntil, mine, attempts, class>>

Lose(m) ==
  /\ m \in net /\ net' = net \ {m}
  /\ UNCHANGED <<now, owner, leaseUntil, local, mine, attempts, status, class, count, prodHits>>

\* 応答を待つ時間が過ぎた、またはプロセスが落ちた
Forget(w) ==
  /\ local[w] # "idle"
  /\ local' = [local EXCEPT ![w] = "idle"]
  /\ UNCHANGED <<now, owner, leaseUntil, mine, attempts, net, status, class, count, prodHits>>

\* 結果が分からない登録を照会で確かめる。送り直しは 1 回だけ
Query(w) ==
  /\ owner = w /\ now < leaseUntil /\ local[w] = "idle" /\ status = "pending"
  /\ now >= LastAt + Settle
  /\ status' = IF count > 0 THEN "success"
               ELSE IF Len(attempts) = 1 THEN "resend" ELSE "halted"
  /\ UNCHANGED <<now, owner, leaseUntil, local, mine, attempts, net, class, count, prodHits>>

QueryFails(w) ==
  /\ owner = w /\ now < leaseUntil /\ local[w] = "idle" /\ status = "pending"
  /\ status' = "halted"
  /\ UNCHANGED <<now, owner, leaseUntil, local, mine, attempts, net, class, count, prodHits>>

\* 運用者が、接続先の区分を本番に変える
AskChange ==
  /\ class = "test" /\ class' = IF DrainOnChange THEN "changing" ELSE "prod"
  /\ UNCHANGED <<now, owner, leaseUntil, local, mine, attempts, net, status, count, prodHits>>

FinishChange ==
  /\ class = "changing" /\ Settled /\ class' = "prod"
  /\ UNCHANGED <<now, owner, leaseUntil, local, mine, attempts, net, status, count, prodHits>>

Next ==
  \/ Tick \/ AskChange \/ FinishChange
  \/ \E w \in Workers : TakeOver(w) \/ Renew(w) \/ Prepare(w) \/ Send(w) \/ GiveUpSend(w)
                        \/ Forget(w) \/ Query(w) \/ QueryFails(w)
  \/ \E m \in net : Deliver(m) \/ Lose(m)

Spec == Init /\ [][Next]_vars

----------------------------------------------------------------------------
TypeOK ==
  /\ now \in 0..MaxTime /\ owner \in Workers \cup {None}
  /\ status \in {"planned", "pending", "resend"} \cup Final
  /\ class \in {"test", "changing", "prod"} /\ Len(attempts) <= 2

AtMostOnce == count <= 1                      \* BR-35: 二重に登録しない
NoProductionWrite == prodHits = 0             \* BR-28、BR-36: 本番に登録しない
SuccessIsReal == status = "success" => count >= 1

\* 空回りの確認: 次の 3 つは「破れる」ことを確かめる（その状態に実際に届く）
NeverResent == ~(Len(attempts) = 2 /\ status = "success")
NeverHalted == status # "halted"
NeverChanged == ~(class = "prod" /\ count = 1)
=============================================================================
