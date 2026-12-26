---
type: ADR
title: "ADR-012: データアクセスに Exposed を使う"
description: "データベースの読み書きに Exposed の DSL を使い、adapter-persistence の中だけに閉じ込めます。"
tags: [adr]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2026-12-26T07:33:16Z }
verified:
  - { by: human:k2works, at: 2026-12-26T09:15:49Z }
---

# ADR-012: データアクセスに Exposed を使う

データベースの読み書きに Exposed の DSL を使い、`adapter-persistence` の中だけに閉じ込めます。

日付: 2026-12-26

## ステータス

承認済み（2026-12-26、k2works）。Exposed の採用は k2works の決定です。

## コンテキスト

- ベースは、JDBC を直接使っています。SQL を文字で書くため、列の名前や型の間違いは、動かすまで分かりません。
- 常設の構成は PostgreSQL、手元の構成は H2 で、同じ処理を両方で動かします（[ADR-011](./011-single-binary-and-embedding.md)）。
- 記録は追記が中心で、待ち行列には `FOR UPDATE SKIP LOCKED` を使います（[ADR-003](./003-postgresql-run-queue.md)）。

## 決定

- **DSL だけを使い、DAO は使いません。** DAO は、読んだ物を書き換えると保存される作りで、変わらない値だけを使う決まり（[ADR-014](./014-functional-kotlin-style.md)）に合わないためです。
- Exposed の型は、`adapter-persistence` の外に出しません。外へは、`domain` の値と `Either` で返します。
- **自動のやり直しを止めます**（`defaultMaxAttempts = 1`）。やり直してよいかは、`application` が競合の種類を見て決めます。
- 表は Flyway の移行ファイルで作ります。Exposed の表の定義と食い違っていないかを、自動テストで確かめます。
- Exposed で書きにくい処理だけ、SQL を文字で書けます。値は必ず引数で渡します。

### 試作で確かめたこと

Exposed 1.6.2 を、PostgreSQL 16 と H2 2.6.260 で、Java と実行ファイル（Linux）の両方で動かしました。

| 確かめたこと | 結果 |
| :--- | :--- |
| 追記の重なり（一意の制約の違反）を見分ける | `23505` で見分けられた |
| JSON、日時、十進数、バイト列の読み書き | 両方で同じ値になった |
| 版を条件にした更新 | 1 回目だけが成功した |
| `SKIP LOCKED` で、2 つの処理が別の行を取る | PostgreSQL で、1 と 2 に分かれた |

### 代替案

| 案 | 採らない理由 |
| :--- | :--- |
| JDBC を直接使う（ベースのまま） | 間違いに気づくのが遅い。PostgreSQL と H2 の違いを、自分で吸収することになる |
| Exposed の DAO | 書き換えられる物が、規則の側に入り込む |
| jOOQ | 表からプログラムを作る手順が増える。Exposed の採用が決まっている |
| MyBatis | 連携先と同じだが、SQL を XML で書く。Kotlin の型を生かせない |

## 影響

### ポジティブ

- 列の名前や型の間違いを、コンパイルで見つけられる
- PostgreSQL と H2 の差の多くを、Exposed が吸収する

### ネガティブ

- ベースの保存の部品を、書き直す必要がある（約束とテストは使う）
- トランザクションが、見えない所で受け渡される。どこで始めるかを 1 か所に決めて守る
- Exposed の更新に合わせる作業が増える

## コンプライアンス

- Exposed の型を `adapter-persistence` の外で使うと、コンパイルか静的解析で失敗する
- 同じ約束のテストを、PostgreSQL と H2 の両方で動かす
- 移行ファイルで作った表と、Exposed の定義の差が 0 であることをテストする

## 備考

- 著者: 採用は k2works が決定。使い方の決まりは AI が提案し、k2works が承認
- 関連: [技術スタック](../../design/simulation-engine/tech_stack.md)、[データモデル設計](../../design/simulation-engine/data-model.md)
