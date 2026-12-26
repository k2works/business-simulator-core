# simulation-engine — ADR

simulation-engine プロジェクトの ADR ドキュメントです。

## ドキュメント一覧

| ADR | 決定内容 | ステータス |
| :--- | :--- | :--- |
| [ADR-001](./001-modular-monolith-hexagonal.md) | 1 つのプログラムにまとめ、計算を中心に部品を分ける | 承認済み |
| [ADR-002](./002-event-log-and-immutable-records.md) | 実行の経過だけをイベント履歴にし、結果と定義は変わらない記録にする | 承認済み |
| [ADR-003](./003-postgresql-run-queue.md) | 実行の待ち行列に PostgreSQL の表を使う | 承認済み |
| [ADR-004](./004-single-gateway-write-ahead.md) | 業務システムの呼び出しを 1 つの関門に集め、送る前に記録する | 承認済み |
| [ADR-005](./005-expression-evaluator-and-numbers.md) | 式の計算を自前で行い、倍精度で計算する | 承認済み |
| [ADR-006](./006-oidc-session-and-secret-vault.md) | 認証は Amazon Cognito に任せ、トークンと接続先の秘密を画面に渡さない | 承認済み |
| [ADR-007](./007-react-spa-console.md) | 統合管理画面を React の SPA で作り、公開の API だけを使う | 承認済み |
| [ADR-008](./008-aws-fargate-single-az-database.md) | AWS のコンテナと、1 台のデータベースで始める | 承認済み |
| [ADR-009](./009-reuse-beer-game-kotlin.md) | beer-game-kotlin から必要な部品とテストだけを写す | 承認済み |
| [ADR-010](./010-reset-api-for-test-systems.md) | 検証用の連携先に「開始の状態に戻す」API を足す | 承認済み |
| [ADR-011](./011-single-binary-and-embedding.md) | エンジンを単一の実行ファイルにし、開発中の業務システムに組み込めるようにする | 承認済み |
| [ADR-012](./012-exposed-for-data-access.md) | データアクセスに Exposed を使う | 承認済み |
| [ADR-013](./013-bdd-with-japanese-gherkin.md) | 日本語のシナリオによる BDD で進める | 承認済み |
| [ADR-014](./014-functional-kotlin-style.md) | 関数型の書き方で開発する | 承認済み |
| [ADR-015](./015-formal-methods-by-risk.md) | 危険の大きい所に、道具を使い分けて形式手法を使う | 承認済み |
| [ADR-016](./016-demo-environment-on-heroku.md) | デモ環境は Heroku に置き、デモ用の利用者でログインする | 承認済み |
| [ADR-017](./017-living-documentation-with-jig-and-schemaspy.md) | 生きた文書を採用し、JIG と SchemaSpy で作ったページを GitHub Pages からリンクする | 承認済み |

## 補足

- 実ドキュメントを追加したら、この一覧を更新します。
