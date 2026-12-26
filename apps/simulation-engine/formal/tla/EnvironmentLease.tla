-------------------------- MODULE EnvironmentLease --------------------------
(***************************************************************************)
(* 連動実行が、使う環境を確保して動き、返す。実行は何度でも依頼される。       *)
(* 確かめること: 1 つの環境を 2 つの実行が使わない（BR-32）、行き詰まらない、  *)
(* 待っている実行は、いつか始まる。                                          *)
(***************************************************************************)
EXTENDS Naturals, Sequences, FiniteSets

CONSTANTS Mode   \* "each" 1 つずつ取る、"all" まとめて取る、"queue" 待っている順を守ってまとめて取る

Runs == {"cross1", "cross2", "sales", "production"}
Needs == [cross1 |-> {"A", "B"}, cross2 |-> {"A", "B"}, sales |-> {"A"}, production |-> {"B"}]

VARIABLES state, held, line
vars == <<state, held, line>>

Init == state = [r \in Runs |-> "none"] /\ held = [r \in Runs |-> {}] /\ line = <<>>

Free(e) == \A r \in Runs : e \notin held[r]
Pos(r) == CHOOSE i \in 1..Len(line) : line[i] = r
\* 自分より先に受け付けられ、同じ環境を待っている実行が無い
MyTurn(r) == \A i \in 1..(Pos(r) - 1) : Needs[line[i]] \cap Needs[r] = {}

Request(r) ==
  /\ state[r] = "none" /\ state' = [state EXCEPT ![r] = "waiting"]
  /\ line' = Append(line, r) /\ UNCHANGED held

TakeOne(r) ==
  /\ Mode = "each" /\ state[r] = "waiting"
  /\ \E e \in Needs[r] \ held[r] : Free(e) /\ held' = [held EXCEPT ![r] = @ \cup {e}]
  /\ UNCHANGED <<state, line>>

Start(r) ==
  /\ state[r] = "waiting"
  /\ IF Mode = "each" THEN held[r] = Needs[r]
     ELSE (\A e \in Needs[r] : Free(e)) /\ (Mode = "queue" => MyTurn(r))
  /\ held' = [held EXCEPT ![r] = Needs[r]]
  /\ state' = [state EXCEPT ![r] = "running"]
  /\ line' = SelectSeq(line, LAMBDA x : x # r)

Finish(r) ==
  /\ state[r] = "running" /\ state' = [state EXCEPT ![r] = "none"]
  /\ held' = [held EXCEPT ![r] = {}] /\ UNCHANGED line

Next == \E r \in Runs : Request(r) \/ TakeOne(r) \/ Start(r) \/ Finish(r)

\* 始められる実行はいつか始まり、動いている実行はいつか終わる（依頼は、来なくてもよい）
Fairness == \A r \in Runs : WF_vars(TakeOne(r)) /\ SF_vars(Start(r)) /\ WF_vars(Finish(r))
Spec == Init /\ [][Next]_vars /\ Fairness

Exclusive == \A r, s \in Runs : r # s => held[r] \cap held[s] = {}
EventuallyStarts == \A r \in Runs : state[r] = "waiting" ~> state[r] = "running"
=============================================================================
