# 要件

RDRA 2.0 に基づく要件定義ドキュメントです。

## プロジェクト一覧

| プロジェクト | 概要 | 状況 |
| :--- | :--- | :--- |
| [simulation-engine](./simulation-engine/index.md) | 基幹業務システムの API を操作し、業務の実行をシミュレーションするコアエンジン | 要件定義・ユースケース・ユーザーストーリーは確認済み（単一の実行ファイルと組み込み DEC-13 の追加分は確認待ち） |

## 補足

- プロジェクトの追加は `apply-docs-structure` スキル（add-project）で行い、この一覧と `docs/index.md` を更新します。
- 実ドキュメントは `requirements/<project>/` に置き、プロジェクトの `index.md` で一覧を管理します。
- テンプレートは次を利用できます。
  - [template/要件定義.md](../template/要件定義.md)
  - [template/完全形式のユースケース.md](../template/完全形式のユースケース.md)
