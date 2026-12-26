---
type: Design
title: "データモデル設計 - シミュレーションエンジン"
description: "エンジンが残す記録の形。定義、実行、操作、照合、テスト、利用者の概念モデルと論理モデル、保存の期間、量の見込み、権限を整理。"
tags: [design]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2026-12-26T09:33:16Z }
verified:
  - { by: human:k2works, at: 2026-12-26T06:02:07Z }
  - { by: human:k2works, at: 2026-12-26T08:32:55Z }
  - { by: human:k2works, at: 2026-12-26T08:46:41Z }
  - { by: human:k2works, at: 2026-12-26T09:02:52Z }
  - { by: human:k2works, at: 2026-12-26T09:35:58Z }
---

# データモデル設計 - シミュレーションエンジン

## 文書の目的

エンジンが残す記録の形を決めます。まず業務の言葉で関係を整理し（概念モデル）、次に表の形にします（論理モデル）。規則は [ドメインモデル設計](domain-model.md)、残し方の方針は [ADR-002](../../adr/simulation-engine/002-event-log-and-immutable-records.md) に従います。

型の細かい指定や索引の追加は、Unit ごとの開発で決めます。表の追加と変更は、そのつど確認を受けてから行います。

## 設計の要点

| 決めたこと | 理由 |
| :--- | :--- |
| モデル、接続の定義、テストの定義などを、「定義の版」という 1 つの形で持つ | どれも「名前と版を持ち、変わらない」という同じ規則だから。種類が増えても表を増やさずに済む |
| 計算の結果は、対象とシナリオの組ごとに 1 行にまとめる | 1,000 対象の実行で、約 470 万行が 3,000 行で済む |
| 操作は「予定」「送った記録」「結果」の 3 つの表に分け、追記だけにする | 送る前の記録が必ず残り、後から変えられない（BR-37） |
| 消した実行も、番号と消した日だけは残す | 「期限切れ」と消した日を返す（UC-06） |
| 認証の情報の値は、どの表にも入れない | 漏れても、置き場所の名前しか分からない（NFR-19） |

## 概念モデル

```plantuml
@startuml
!pragma layout smetana
title 概念モデル

entity "利用者" as P
entity "許可" as G
entity "定義" as D
entity "定義の版" as V
entity "接続先" as C
entity "実行" as R
entity "実行の経過" as E
entity "シナリオ" as S
entity "対象と入力" as I
entity "結果" as O
entity "操作" as X
entity "取引のつながり" as L
entity "照合" as Q
entity "テスト" as T
entity "測定" as M
entity "監査の記録" as A

P ||--o{ G
P ||--o{ R : 依頼する
P ||--o{ A
D ||--|{ V
V }o--o{ V : 使う
V }o--o{ C : つなぐ
V ||--o{ R : 使われる
R ||--|{ E
R ||--|{ S
R ||--|{ I
S ||--o{ O
I ||--o{ O
R ||--o{ X
C ||--o{ X
R ||--o{ L
L ||--|{ X
R ||--o{ Q
T ||--o{ R
R ||--o{ M
@enduml
```

要件定義の情報モデルとの違いは、次の 3 つです。

- モデルの変数・式・遅れ・単位は、別々の表にせず、定義の中身としてまとめて持ちます。1 つだけを取り出して変えることが無いためです。
- 拠点・経路・市場の定義・モデルのつながり・接続の組み合わせも、「定義の版」の種類にします。
- 「開始の状態」は、期待する値を定義に、実際に確かめた値を実行の経過に持ちます。

## 論理モデル

### 定義と接続先

```plantuml
@startuml
!pragma layout smetana
title 定義と接続先

entity definition {
  * id
  --
  kind
  name
}
entity definition_version {
  * definition_id
  * version
  --
  content
  content_digest
  created_by
  created_at
}
entity definition_reference {
  * definition_id
  * version
  * role
  --
  to_definition_id
  to_version
}
entity model_status {
  * definition_id
  * version
  --
  status
  validation
  confirmed_by
  revision
}
entity connection_target {
  * id
  --
  name
  owner_id
  base_url
  environment_class
  class_change_requested_at
  max_accept_delay
  secret_name
  limits
  revision
}

definition ||--|{ definition_version
definition_version ||--o{ definition_reference
definition_version ||--o| model_status
@enduml
```

| 表 | 列 | 決まり |
| :--- | :--- | :--- |
| `definition` | `kind`、`name` | 種類と名前の組で一意。種類は、モデル、モデルのつながり、市場、サプライチェーン、接続、接続の組み合わせ、テスト |
| `definition_version` | `version`、`content`、`content_digest`、`created_by`、`created_at` | 版は 1 から。書き換えと削除を許さない。`content_digest` は中身の要約で、直前の版と同じかを調べる |
| `definition_reference` | `role`、使う側と使われる側の版 | 接続の組み合わせが使う接続の定義など。使われている版は消せない |
| `model_status` | `status`、`validation`、`confirmed_by`、`revision` | モデルだけが持つ。利用可能のときは `confirmed_by` が必ずある |
| `connection_target` | `base_url`、`environment_class`、`secret_name`、1 秒あたりの回数、同時の数、応答を待つ時間、`max_accept_delay`（遅れて受け付けられうる最長の時間）、`class_change_requested_at`、負荷テスト用の上限、`owner_id`、`revision` | `environment_class` は `verification` か `production` で、空を許さない。`class_change_requested_at` に値がある間は区分の変更中で、登録をすべて拒む（[ADR-015](../../adr/simulation-engine/015-formal-methods-by-risk.md)）。負荷テスト用の上限が空なら、負荷をかけられない |

接続の定義には、接続先の番号ではなく **名前** を書きます。手元で使った定義を、常設の環境にそのまま登録するためです（FR-76）。どの接続先を使ったかは、実行の側に残します。

### 実行

```plantuml
@startuml
!pragma layout smetana
title 実行

entity run {
  * id
  --
  requester_id
  request_no
  request_digest
  mode
  model_ref
  connection_set_ref
  conditions
  status
  current_period
  stop_reason
  engine_version
  source_run_id
  test_execution_id
  purge_after
  purged_at
}
entity run_event {
  * run_id
  * seq
  --
  type
  schema_version
  payload
  occurred_at
}
entity run_queue {
  * run_id
  --
  worker_kind
  available_at
  lease_token
  lease_until
}
entity run_target {
  * run_id
  * connection_name
  --
  target_id
}
entity environment_lease {
  * target_id
  --
  run_id
  acquired_at
}
entity run_scenario {
  * run_id
  * scenario_no
  --
  name
  overrides
}
entity run_subject {
  * run_id
  * subject_no
  --
  subject_key
  input
  input_errors
}
entity run_result {
  * run_id
  * subject_no
  * scenario_no
  --
  status
  failure
  series
  metrics
  digest
}

run ||--|{ run_event
run ||--o| run_queue
run ||--o{ run_target
run ||--o{ environment_lease
run ||--|{ run_scenario
run ||--|{ run_subject
run_scenario ||--o{ run_result
run_subject ||--o{ run_result
@enduml
```

| 表 | 列 | 決まり |
| :--- | :--- | :--- |
| `run` | 上の図のとおり | `requester_id` と `request_no` の組で一意（BR-25）。`request_digest` が違えば、同じ番号の別の依頼として拒む。状態と進み具合は `run_event` から作り直せる |
| `run_event` | `seq`、`type`、`schema_version`、`payload`、`occurred_at` | `run_id` と `seq` の組で一意。2 つの処理が同時に書くと、片方だけが成功する。書き換えを許さない |
| `run_queue` | `worker_kind`（実行か測定）、`available_at`、`lease_token`、`lease_until` | 終わった実行の行は消す。受け付けた順に始め、同じ環境を先に待つ実行を追い越さない。`lease_token` は、担当が替わるたびに増える |
| `run_target` | `connection_name`、`target_id` | その実行で実際に使う接続先 |
| `environment_lease` | `target_id`、`run_id`、`acquired_at` | **`target_id` が主キーなので、1 つの環境を 2 つの実行が確保できない**（BR-32）。停止中も残す |
| `run_scenario` | `name`、`overrides` | 変えられるのは値だけ（BR-18） |
| `run_subject` | `subject_key`、`input`、`input_errors` | 実行の中で `subject_key` は一意。問題のある対象も、理由とともに残す（FR-09） |
| `run_result` | `status`、`failure`、`series`、`metrics`、`digest` | `series` は全変数の時系列を圧縮したもの。`metrics` は最初の欠品の期や変動の増幅。`digest` は再現したときに比べる要約 |

`run` には、依頼のときの条件をすべて残します。基準日、期間の単位と数、刻み、積分方法、接続の区分、保存する変数です（FR-14）。

### 操作と照合

```plantuml
@startuml
!pragma layout smetana
title 操作と照合

entity operation {
  * run_id
  * operation_no
  --
  scenario_no
  subject_no
  period
  target_id
  common_operation
  kind
  business_date
  transaction_key
  request
}
entity operation_attempt {
  * run_id
  * operation_no
  * attempt_no
  --
  purpose
  request
  baseline
  lease_token
  prepared_at
}
entity operation_outcome {
  * run_id
  * operation_no
  * attempt_no
  --
  outcome
  external_no
  response
  reason
  duration_us
  responded_at
}
entity transaction_link {
  * run_id
  * transaction_key
  * step_no
  --
  target_id
  external_no
  operation_no
}
entity reconciliation {
  * run_id
  * scenario_no
  * period
  * kind
  --
  compared_count
  difference_count
}
entity reconciliation_difference {
  * run_id
  * difference_no
  --
  scenario_no
  period
  kind
  subject_no
  item
  expected
  actual
  transaction_key
}

operation ||--o{ operation_attempt
operation_attempt ||--o| operation_outcome
operation ||--o| transaction_link
reconciliation ||--o{ reconciliation_difference
@enduml
```

| 表 | 列 | 決まり |
| :--- | :--- | :--- |
| `operation` | 上の図のとおり | 期の計画と同じトランザクションで書く。`kind` は照会か登録。`transaction_key` は、またぐ取引をまとめる番号 |
| `operation_attempt` | `purpose`、`request`、`baseline`、`lease_token`、`prepared_at` | **送る前に書く。** `purpose` は、送信、送り直し、確かめの照会。`baseline` は、番号で探せない操作を確かめるときに比べる元の値。1 つの操作で、送り直しは 1 行まで |
| `operation_outcome` | `outcome`、`external_no`、`response`、`reason`、`duration_us`、`responded_at` | 応答を受けた後に書く。行が無い `operation_attempt` は「不明」とみなす |
| `transaction_link` | `step_no`、`target_id`、`external_no`、`operation_no` | `target_id` と `external_no` に索引を付け、仕訳の番号からも受注番号をたどれるようにする（FR-60） |
| `reconciliation` | 比べた件数、違った件数 | 一致した項目は、件数だけを残す |
| `reconciliation_difference` | `item`、`expected`、`actual`、`transaction_key` | 違った項目だけを 1 行ずつ残す。値は十進数 |

- `request` と `response` は、接続の定義で「伏せる」とした項目を消してから書きます。認証の情報は、指定が無くても必ず消します（NFR-09、NFR-19）。
- 連動実行の再現では、`operation_outcome` の応答を順に使い、業務システムを呼びません（FR-15）。

### テスト

| 表 | 主な列 | 決まり |
| :--- | :--- | :--- |
| `test_execution` | 依頼した相手と依頼番号、テストの定義の版、基準の接続、食い違いで止めるか、負荷のかけ方、状態、判定 | 依頼番号の扱いは `run` と同じ。1 件が、接続と繰り返しの数だけ `run` を持つ |
| `test_case_result` | テスト、流れの名前、接続、判定、足りない操作、最初の食い違い | 「未実施」と「対応していない」には、足りない操作の一覧を残す（FR-75） |
| `measurement` | 実行、共通の操作、API の呼び出し、件数、失敗の数、中央値、95%・99% 値、1 秒あたりの件数、送りきれなかった回数 | `operation_outcome` の `duration_us` から求める。暖機の期間は除く（BR-54） |
| `environment_record` | 実行、接続先、業務システムの版、設定、動作環境、データの件数 | 欠けた項目は空のまま残し、「同じ条件か確かめられない」と判断する材料にする（UC-23） |

### 利用者と監査

| 表 | 主な列 | 決まり |
| :--- | :--- | :--- |
| `principal` | 種類（業務システムか担当者）、認証の仕組みでの番号、表示名、有効か | 認証の仕組みでの番号は一意。パスワードは持たない |
| `principal_role` | 利用者、役割 | 担当者だけが持つ |
| `permission` | 利用者、対象の業務システム、できること、与えた人、与えた日時、取り消した日時 | 有効な許可は、同じ組で 1 つだけ。取り消しても行は消さない |
| `session` | 合い言葉の要約、利用者、期限 | 合い言葉そのものは持たない。期限を過ぎたら消す |
| `audit_record` | 日時、だれが、何を、どれに、許したか、詳しい内容 | 追記だけ。ほかの表と外部キーで結ばない。実行を消しても監査は残る |

## 保存の期間と削除

| 記録 | 期間 | 消し方 |
| :--- | :--- | :--- |
| 実行にかかわるすべて（経過、入力、結果、操作、照合、測定） | 終わってから 13 か月 | 実行ごとにまとめて消す。`run` の行は、番号・依頼した相手・状態・消した日だけを残す |
| 消した後の `run` の行 | さらに 3 年まで | 監査の記録と同じ期限で消す |
| 定義の版 | 使った実行が残る間 | 使われていない版も自動では消さない。量が少ないため |
| 監査の記録 | 3 年 | 期限を過ぎた行を消す |

- 期限は設定で変えられます（NFR-10）。`purge_after` は、実行が終わったときに決めて書きます。
- 停止中の実行は消しません。終わっていないためです。
- 消したことも、監査の記録に残します（EV-07）。

## データの量の見込み

| 項目 | 計算 | 量 |
| :--- | :--- | :--- |
| 大きい計算実行 1 回（NFR-05） | 1,000 対象 × 3 シナリオ × 変数 30 個 × 53 時点 × 8 バイト | 3,000 行、圧縮前で約 38 MB |
| サプライチェーン 1 回（NFR-20） | 100 品目 × 4 シナリオ × 10 拠点 × 変数 30 個 × 157 時点 × 8 バイト | 400 行、圧縮前で約 151 MB |
| 在庫補充の連動実行 1 回（1 品目 8 週） | 登録 21 件と、週ごとの照会 | 数十行 |

大きい計算実行を毎日 10 回動かして 13 か月残すと、圧縮前で約 150 GB になります。**保存する変数を依頼で選べるようにし**、選ばなければ、ストックと、モデルが結果と定めた変数だけを残します。すべての変数を見たいときは、再現（UC-08）で計算し直せます。1 日の回数は仮の値で、連携先の件数が分かったら見直します。

## 権限

データベースの利用者を、役割ごとに分けます。

| 役割 | できること |
| :--- | :--- |
| `api` | 依頼、定義、許可、監査の追加。停止や取り消しの依頼を、実行の経過に追加。実行の結果の読み取り。操作の表には書けない |
| `worker`・`bench` | 実行の経過、結果、操作、照合の追加。定義と許可は読むだけ |
| `retention` | 期限を過ぎた記録の削除 |
| `migrate` | 表の作成と変更 |

追記だけの表（`definition_version`、`run_event`、`operation`、`operation_attempt`、`operation_outcome`、`audit_record`）には、`retention` のほかの役割に、書き換えと削除の権限を与えません。

## 手元の構成

手元では、同じ表を H2 に作ります（[ADR-011](../../adr/simulation-engine/011-single-binary-and-embedding.md)）。

| 違い | 手元での扱い |
| :--- | :--- |
| JSON の型 | どちらも `JSON` 型にし、Exposed の JSON の列で読み書きする。中を検索する処理は作らない |
| データベースの利用者ごとの権限 | 分けない。使う人が 1 人のため |
| `run_queue`、`environment_lease` | プロセスの中の仕組みで同じ約束を守る。表は使わない |
| `principal`、`permission` | 起動した人を表す 1 行だけを作り、手元で許す操作をすべて許可する |
| 条件つきの一意の制約 | 使わない形にするか、プログラムで確かめる |

表は Exposed の定義からも作れますが、**本番の表は、必ず Flyway の移行ファイルで作ります**。2 つが食い違っていないことを、自動テストで確かめます（[ADR-012](../../adr/simulation-engine/012-exposed-for-data-access.md)）。

すべての表と項目に、移行ファイルの `COMMENT ON` で日本語の説明を付けます。表の一覧と ER 図は、移行ファイルを当てた PostgreSQL から SchemaSpy で作り、公開します。実装が終わった表は、この文書の一覧をリンクに替え、理由と決まりだけを残します（[ADR-017](../../adr/simulation-engine/017-living-documentation-with-jig-and-schemaspy.md)）。

表の作成の手順は、共通の部分と、PostgreSQL 用・H2 用の差に分けます。どちらにも同じテストを動かします。

デモ環境（[ADR-016](../../adr/simulation-engine/016-demo-environment-on-heroku.md)）も、同じ H2 の表をメモリの上に作ります。`principal`、`principal_role`、`permission` には、役割ごとのデモ用の利用者を入れます。パスワードは表に入れません。

## 正規化を崩した所

| 所 | 理由 |
| :--- | :--- |
| `run` の状態と進み具合 | 一覧を 3 秒以内に出すため（NFR-22）。`run_event` と同じトランザクションで更新し、作り直して一致することをテストする |
| `series` を 1 つの塊にする | 行の数を減らすため。変数や時点を横断する検索はできない |
| `metrics`、`compared_count`、`measurement` | 毎回数え直さずに済むように。元の記録から求め直せる |
| `audit_record` の表示名 | 利用者の名前が後で変わっても、当時の名前を示すため |

## 要件との対応

| 要件 | 満たす所 |
| :--- | :--- |
| FR-05、BR-19 | `definition_version` |
| FR-12、BR-25 | `run` の依頼番号の一意の制約 |
| FR-14、15 | `run`、`run_event`、`operation_outcome`、`digest` |
| FR-27、BR-36 | `connection_target` の区分 |
| FR-35、37、BR-37 | `operation` と、送った記録・結果の表 |
| FR-36、61 | `run_event` の期の予定と確定、`operation` |
| FR-60、62 | `transaction_link`、`reconciliation` |
| FR-54〜57 | `measurement`、`environment_record` |
| FR-70、BR-26、27、64 | `permission`、`principal_role`、`audit_record` |
| FR-76 | 接続の定義に、接続先の名前だけを書くこと |
| FR-77、BR-69、70 | デモの構成で、起動のたびに例と利用者をメモリの上に入れること。パスワードは表に入れない |
| NFR-10 | 保存の期間と削除 |
| NFR-19 | `secret_name` だけを持つこと、伏せる項目 |
| BR-32 | `environment_lease` の主キー |

## 残る不確かさ

| 項目 | 影響 | 確かめ方 |
| :--- | :--- | :--- |
| 時系列を圧縮した後の大きさ | 保存の費用 | U-02 で、在庫補充とサプライチェーンの結果を実際に保存して測る |
| 応答に、氏名などの個人の情報が含まれるか | 消す項目の指定が漏れると、13 か月残る | U-03 で、検証用の連携先の応答を調べ、伏せる項目を決める |
