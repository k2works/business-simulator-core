# ADR (Architecture Decision Records)

技術的意思決定を記録した ADR です。

## プロジェクト一覧

| プロジェクト | 概要 | 状況 |
| :--- | :--- | :--- |
| [simulation-engine](./simulation-engine/index.md) | 業務システムの API を操作して業務の実行をシミュレーションするコアエンジンと統合管理画面 | 11 件を承認済み、4 件を提案中 |

## 補足

- プロジェクトの追加は `apply-docs-structure` スキル（add-project）で行い、この一覧と `docs/index.md` を更新します。
- 実ドキュメントは `adr/<project>/` に置き、プロジェクトの `index.md` で一覧を管理します。
- ADR の作成には `creating-adr` スキルを使用してください。
- テンプレートは [template/ADR.md](../template/ADR.md) です。
