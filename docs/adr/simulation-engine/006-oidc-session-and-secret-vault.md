---
type: ADR
title: "ADR-006: 認証は Amazon Cognito に任せ、トークンと接続先の秘密を画面に渡さない"
description: "担当者は OIDC で入り、ブラウザーにはセッションの Cookie だけを渡します。"
tags: [adr]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2026-12-26T08:43:26Z }
verified:
  - { by: human:k2works, at: 2026-12-26T05:50:48Z }
  - { by: human:k2works, at: 2026-12-26T08:46:41Z }
---

# ADR-006: 認証は Amazon Cognito に任せ、トークンと接続先の秘密を画面に渡さない

担当者は OIDC で入り、ブラウザーにはセッションの Cookie だけを渡します。接続先の認証の情報は、保管庫に置きます。

日付: 2026-12-26

## ステータス

承認済み（2026-12-26、k2works）

## コンテキスト

- 認証の無い利用を、API と画面の両方で拒む必要があります（NFR-08）。
- 許可の取り消しは、次の操作から効く必要があります（FR-70）。
- 接続先の認証の情報は、登録の後に取り出せてはいけません（NFR-19）。
- 認証の仕組みは、Amazon Cognito を新しく用意することに決まりました（2026-12-26、k2works）。

## 決定

- この決定は常設の環境のものです。手元の構成では Cognito の代わりに、起動のたびに作る合い鍵で確かめます（[ADR-011](./011-single-binary-and-embedding.md)）。デモ環境では、デモ用の利用者で確かめます（[ADR-016](./016-demo-environment-on-heroku.md)）。
- 担当者のログインは、エンジンの `api` が OIDC で行います。ブラウザーには、画面のプログラムから読めない Cookie だけを渡します。ブラウザーで動くアプリの認証の指針（[RFC 10017](https://www.rfc-editor.org/rfc/rfc10017.html) の 6.1 節）は、サーバー側でトークンを持つこの形を、業務用のアプリに強く勧めています。
- 業務システムは、クライアントクレデンシャルのトークンを付けて呼びます。
- 何をしてよいかは、エンジンの許可の表で、依頼のたびに確かめます。
- 接続先の認証の情報は AWS Secrets Manager に置きます。`api` は書くだけ、`worker` と `bench` は読むだけにします。
- 認証の仕組みには Amazon Cognito を使います。

### 代替案

| 案 | 採らない理由 |
| :--- | :--- |
| 画面がトークンを持つ（SPA と PKCE） | 画面に悪意のあるプログラムが入ると、トークンを盗まれる |
| エンジンが利用者名とパスワードを管理する | 漏えいの危険と、管理の手間が増える |
| 許可をトークンの中に入れる | 取り消しても、トークンの期限まで効いてしまう |

## 影響

### ポジティブ

- トークンも接続先の秘密も、ブラウザーに届かない
- 認証の仕組みを替えても、許可の表は変わらない

### ネガティブ

- ログインの状態を、データベースに持つ
- Cookie を使うので、別のサイトから操作させる攻撃への対策が要る
- Cognito では、業務システム用のトークンに[宛先を結び付けられない](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html)。代わりに、利用者の番号と許可の範囲で確かめる

## コンプライアンス

- 認証の無い依頼が、稼働の確認を除くすべての API で拒まれることをテストする
- 保管庫の値を返す API が無いことを、API 仕様書で確かめる
- 別のサイトからの操作が拒まれることをテストする

## 備考

- 著者: AI の提案を、k2works が承認
- 関連: [バックエンドアーキテクチャ](../../design/simulation-engine/architecture_backend.md)、[フロントエンドアーキテクチャ](../../design/simulation-engine/architecture_frontend.md)
