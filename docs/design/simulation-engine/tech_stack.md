---
type: Design
title: "技術スタック - シミュレーションエンジン"
description: "使う技術と版、選んだ理由、GraalVM の先行き、実行ファイルでの動作の確認、版の上げ方を整理。"
tags: [design]
status: stable
generated: { by: claude-code/claude-opus-5-6, at: 2026-12-26T08:57:58Z }
stale_after: 2027-06-24T00:00:00Z
verified:
  - { by: human:k2works, at: 2026-12-26T09:15:49Z }
---

# 技術スタック - シミュレーションエンジン

## 文書の目的

使う技術と版、選んだ理由、サポートの期限を決めます。構成は [バックエンド](architecture_backend.md)・[フロントエンド](architecture_frontend.md)・[インフラ](architecture_infrastructure.md) の設計に従います。

版は、2026-12-26 に Maven Central（ミラー）、npm、各製品の公式の情報で確かめた、安定版の最新です。最新を選ばなかったものは、理由を書いています。開発を始めるときに、もう一度確かめて固定します。

## 選び方

1. ベースのコードで使っているものを優先する（DEC-05）。
2. 実行ファイルにしたときに動くものを選ぶ（DEC-13）。
3. 部品の数を増やさない。標準の機能で足りるなら、加えない。

## 先に知っておきたいこと

### 実行ファイルを作る道具（GraalVM）の先行き

Oracle は、GraalVM の重点を Java 以外の言語に移し、有償の Java 製品での Native Image の提供を終えました（[Oracle の告知](https://blogs.oracle.com/java/post/detaching-graalvm-from-th)）。GraalVM そのものは続いていて、2026-11-24 に JDK 25 用の 25.6.5.1 が出ており、2027 年 2 月までの予定も公開されています（[公開の予定](https://www.graalvm.org/release-calendar/)）。一方で、JDK 26 以降に対応する予定は、この予定表に書かれていません。

- **今は GraalVM を使います。** JDK 25 用の版が続いて出ていて、Java を入れずに動くという要件（FR-71）を、1 つのファイルで満たせるためです。
- **やめることになっても困らないようにします。** エンジンのコードに、GraalVM だけの機能を使いません。Java でも同じものが動くことを、毎回の検査で確かめます。
- 代わりの方法は、必要な Java を一緒に入れた配布物（`jlink` と `jpackage`）です。Java を別に入れなくても動きますが、1 つのファイルではなく、フォルダかインストーラーになります。
- 6 か月ごとに、公開の予定を見直します。

### 実行ファイルでの動作の確認

ADR-011 で不確かだった部品を、小さなプログラムで確かめました（Linux、GraalVM 25.0.2、2026-12-26）。

| 部品 | 結果 |
| :--- | :--- |
| Ktor（CIO）、H2、JSON、Java 標準の HTTP クライアント | 動いた |
| PostgreSQL の接続（JDBC、HikariCP）と、`FOR UPDATE SKIP LOCKED` | 動いた。PostgreSQL 16 で確認。18 は未確認 |
| Exposed 1.6.2（DSL、JSON、日時、十進数、まとめて追加、`SKIP LOCKED`） | 動いた。PostgreSQL 16 と H2 で、Java の場合と同じ結果 |
| Flyway | 動いた。ただし、**移行のファイルを自動で探す機能は、実行ファイルでは対応していない**（[対応の提案は未採用](https://www.github.com/flyway/flyway/pull/3846)）。ファイルの一覧を渡す部品を自作して動かした |
| AWS の SDK（Secrets Manager） | 動いた。AWS の代わりに、手元の模した相手で確認 |

Windows と macOS、Ktor Client、Arrow は確かめていません。

## バックエンド

| 用途 | 技術 | 版 | 選んだ理由と注意 |
| :--- | :--- | :--- | :--- |
| 言語 | Kotlin | 2.4.21 | ベースと同じ。最新は 2.5.0（2026-12-02 公開）。静的解析の道具が 2.5 に正式に対応してから上げる |
| 実行環境 | Java（Eclipse Temurin） | 25 | 長期サポート版。ベースの調査では 2031-09-30 まで |
| 実行ファイル | GraalVM Community（Native Image） | 25 系の最新 | 上の「先行き」を参照 |
| 組み立て | Gradle | 9.9.4 | ベースと同じ系統 |
| 同上 | native-gradle-plugin | 1.1.21 | 実行ファイルを作る |
| API の受付 | Ktor Server（CIO） | 3.6.3 | 実行ファイルに対応するのは CIO だけ |
| 業務システムの呼び出し | Java 標準の HTTP クライアント | 25 に含まれる | 部品を増やさずに済み、実行ファイルでも動いた。測定の誤差（NFR-21）が基準を超えたら、Ktor Client と比べる |
| 誤りの型 | Arrow Core | 2.4.0 | ベースと同じ |
| 並行の処理 | kotlinx.coroutines | 1.11.0 | ベースと同じ |
| JSON | kotlinx.serialization | 1.13.0 | ベースと同じ。実行時に型を調べないので、実行ファイルに向く |
| データベース | PostgreSQL | 18 | RDS の標準サポートは [2031-02-28 まで](https://docs.aws.amazon.com/AmazonRDS/latest/PostgreSQLReleaseNotes/postgresql-release-calendar.html)。19 は RDS の一覧に無い |
| データアクセス | Exposed（core、jdbc、json、java-time） | 1.6.2 | k2works の決定。DSL だけを使う（[ADR-012](../../adr/simulation-engine/012-exposed-for-data-access.md)） |
| 接続 | PostgreSQL JDBC、HikariCP | 42.7.15、7.1.0 | ベースと同じ |
| 手元のデータベース | H2 | 2.6.260 | ベースは 2.5.252。組み込む相手の版（検証用の連携先は 2.4.240）とぶつからないかを、U-09 で確かめる |
| 表の移行 | Flyway | 13.15.0 | ベースと同じ。上の注意を参照 |
| 秘密の保管 | AWS SDK for Java（Secrets Manager） | 2.61.7 | 必要な部品だけを入れる |
| ログ | Logback | 1.6.10 | ベースと同じ |

Exposed の機能のうち、表とオブジェクトを自動で対応づける DAO は使いません。値を書き換える作りで、関数型の決まり（[ADR-014](../../adr/simulation-engine/014-functional-kotlin-style.md)）に合わないためです。

## 画面

| 用途 | 技術 | 版 | 選んだ理由と注意 |
| :--- | :--- | :--- | :--- |
| 画面 | React | 19.3.1 | ベースと同じ |
| 言語 | TypeScript | 6.0.3 | 最新は 7.1.2。**静的解析の typescript-eslint 8.77.0 が 6.1 未満にしか対応していない** ため、対応してから上げる |
| 組み立て | Vite | 8.4.6 | ベースと同じ系統 |
| 画面の切り替え | React Router | 8.5.5 | ベースと同じ系統 |
| API の値の取得 | TanStack Query | 5.108.10 | 5 秒ごとの更新と、取り直しを任せる |
| グラフ | Apache ECharts | 6.1.0 | 読み上げの説明文と、色以外の模様に対応 |
| API の型 | openapi-typescript | 7.13.0 | 求める TypeScript は 5 系。ベースと同じく、6 系で使う指定をする |
| 実行環境（開発だけ） | Node.js | 26 系（26.15.1） | 長期サポート版。画面を配るときには使わない |
| 見た目 | 普通の CSS | — | 部品集は加えない。7 つの画面で、共通の部品が少ないため |

## テストと品質

| 用途 | 技術 | 版 | 補足 |
| :--- | :--- | :--- | :--- |
| 単体・性質のテスト | Kotest | 6.3.0 | ベースと同じ |
| 判断の証明 | bmc4j | 0.7.0 | 新しく加える。1.0 の前なので、別のモジュールに分け、外しても製品に影響しないようにする。日本語の名前を使うには `LC_ALL=C.UTF-8` が要る（[ADR-015](../../adr/simulation-engine/015-formal-methods-by-risk.md)） |
| 同時実行の検査 | Lincheck | 4.0 | 新しく加える。JDK 25 では、起動時に内部の部品を開く指定が要る |
| 設計のモデル検査 | TLA+（TLC） | 1.7.4 | 新しく加える。Java だけで動く。ファイルはレポジトリに入れず、取得時に中身の一致を確かめる |
| データベースを使うテスト | Testcontainers | 2.0.5 | ベースと同じ |
| 受け入れ（BDD） | Cucumber-JVM | 8.1.0 | ベースと同じ。日本語の Gherkin（[ADR-013](../../adr/simulation-engine/013-bdd-with-japanese-gherkin.md)） |
| 画面の受け入れ（BDD） | Cucumber-JS | 13.3.0 | ベースと同じ。Playwright と組み合わせる |
| 仕様書との突き合わせ | json-schema-validator | 3.0.9 | ベースと同じ |
| 網羅率 | Kover | 0.9.11 | ベースと同じ |
| 静的解析 | detekt | 1.23.8 | 最後の安定版が 2025-02 で古い。JDK 25 の上では動かないので、ベースと同じく JDK 21 で動かす。2.0 は[まだ試験版](https://detekt.dev/changelog-2.0.0/)。安定版が出たら替える |
| 同上 | PMD（関数型の規則） | 7.30.0 | [関数型プログラミングガイド](../../reference/関数型プログラミングガイド_Kotlin編.md) 9.6 の 14 個の規則。ガイドは 7.29.0 で確認しているので、7.30.0 でも例で確かめてから使う |
| 書き方の統一 | ktlint | 1.8.0 | ベースと同じ |
| コードの構造の文書 | JIG | 2026.11.1 | 新しく加える。Kotlin 2.4.21・JDK 25 の試作で動いた。クラスの日本語名は KDoc から写す（[ADR-017](../../adr/simulation-engine/017-living-documentation-with-jig-and-schemaspy.md)） |
| 表の文書 | SchemaSpy | 7.0.2 | 新しく加える。PostgreSQL 16 と JDK 25 の試作で動いた |
| 画面の単体 | Vitest、Testing Library | 5.1.2、16.3.3 | ベースと同じ |
| 画面の通し | Playwright、axe | 1.66.1、4.14.1 | axe は使いやすさの自動検査。新しく加える |
| 画面の静的解析 | ESLint、Prettier | 10.17.0、3.10.3 | ベースと同じ |

## 動作環境

| 用途 | 技術 | 補足 |
| :--- | :--- | :--- |
| クラウド | AWS（東京） | ADR-008 |
| コンテナ | ECS Fargate、ECR | — |
| データベース | RDS for PostgreSQL 18 | — |
| 認証 | Amazon Cognito | ADR-006 |
| 秘密の保管 | AWS Secrets Manager | — |
| 配信 | CloudFront、S3、ALB | — |
| 見張り | CloudWatch、SNS | 専用の監視の製品は加えない |
| 環境の定義 | Terraform | ベースと同じ。版は環境を作るときに決める |
| 自動化 | GitHub Actions | — |
| デモ環境 | Heroku（Eco dyno、Container Registry） | [ADR-016](../../adr/simulation-engine/016-demo-environment-on-heroku.md)。Java のイメージで動かす |
| 手元の模した認証 | 未定 | エンジンの開発者だけが使う、Docker で動く OIDC のサーバー。最初のログインの部品を作るときに選ぶ |

## ベースから変えるもの

| 変えるもの | ベース | この製品 | 理由 |
| :--- | :--- | :--- | :--- |
| API の受付の土台 | Netty | CIO | 実行ファイルに対応するため |
| 接続を待ち受ける資格 | 独自の資格 | Cognito と、手元の合い鍵 | 会社での利用のため |
| 画面への更新 | サーバーからの通知（SSE） | 5 秒ごとの問い合わせ | 10 秒以内で足りる |
| データアクセス | JDBC を直接 | Exposed | k2works の決定 |
| 加えるもの | — | GraalVM、AWS SDK、TanStack Query、ECharts、axe、bmc4j、Lincheck、TLA+ | 上の表のとおり |

## 版の上げ方

| 種類 | いつ | 決まり |
| :--- | :--- | :--- |
| 弱点の直し | すぐに | 重大なものは 7 日以内（[非機能要件](non_functional.md)） |
| 小さい更新 | 毎月 | まとめて上げ、すべてのテストを通す |
| 大きい更新 | 3 か月ごとに検討 | 実行ファイルで動くことを確かめてから |

- 版は、バックエンドは 1 つのファイル（バージョンカタログ）、画面は `package-lock.json` で固定します。
- 計算の結果が変わりうる更新（Kotlin、Java、GraalVM）では、例の結果が 1 ビットも変わらないことを確かめます。変わるときは、エンジンの版を上げて記録します。
- 新しい部品を加えるときは、必要な理由、使用条件、実行ファイルで動くかを書き、確認を受けます。

## 残る不確かさ

| 項目 | 影響 | 確かめ方 |
| :--- | :--- | :--- |
| 部品どうしの組み合わせ | 組み立てられない | 最初の開発で、すべてを入れて組み立てる |
| Windows と macOS の実行ファイル | NFR-26 を満たせない | 最初の開発で、GitHub Actions の両方の環境で作って動かす |
| JIG が、Kotlin の新しい版の後も読み取れるか | 構造の文書が欠ける | 版を上げるたびに、見本のコードで出方を確かめる |
| detekt を Kotlin 2.4 で使い続けられるか | 静的解析が止まる | ベースでは動いている。止まったら、PMD と ktlint に規則を移す |
