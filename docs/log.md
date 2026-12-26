# Docs Update Log

## 2026-12-26
* **Update**: [インセプションデッキ](/strategy/inception-deck.md) の「確認が必要な点」を整理。設計に反映した 6 点を分け、残る確認を 3 点にした
* **Update**: 開発中の業務システムへの組み込み（DEC-13）とデモ環境（DEC-14）の期間を、[インセプションデッキ](/strategy/inception-deck.md) の見積もりに追加（23〜37 週から 26〜42 週）
* **Verification**: [016-demo-environment-on-heroku](/adr/simulation-engine/016-demo-environment-on-heroku.md) を human:k2works が検証
* **Verification**: [ui_design](/design/simulation-engine/ui_design.md) を human:k2works が検証
* **Verification**: [non_functional](/design/simulation-engine/non_functional.md) を human:k2works が検証
* **Verification**: [data-model](/design/simulation-engine/data-model.md) を human:k2works が検証
* **Verification**: [domain-model](/design/simulation-engine/domain-model.md) を human:k2works が検証
* **Verification**: [test_strategy](/design/simulation-engine/test_strategy.md) を human:k2works が検証
* **Verification**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を human:k2works が検証
* **Update**: デモ環境の要件（DEC-14、FR-77・78、BR-68〜70、ST-38、U-10）を、[バックエンドアーキテクチャ](/design/simulation-engine/architecture_backend.md) などの設計 6 文書と [ADR-016](/adr/simulation-engine/016-demo-environment-on-heroku.md) から参照
* **Verification**: [user_story](/requirements/simulation-engine/user_story.md) を human:k2works が検証
* **Verification**: [system_usecase](/requirements/simulation-engine/system_usecase.md) を human:k2works が検証
* **Verification**: [requirements_definition](/requirements/simulation-engine/requirements_definition.md) を human:k2works が検証
* **Update**: デモ環境を Heroku に置く決定（DEC-14）を、[要件定義](/requirements/simulation-engine/requirements_definition.md)・ユースケース・[ユーザーストーリー](/requirements/simulation-engine/user_story.md) と、戦略の 2 文書に反映
* **Verification**: [tech_stack](/design/simulation-engine/tech_stack.md) を human:k2works が検証
* **Verification**: [operation](/design/simulation-engine/operation.md) を human:k2works が検証
* **Verification**: [non_functional](/design/simulation-engine/non_functional.md) を human:k2works が検証
* **Verification**: [test_strategy](/design/simulation-engine/test_strategy.md) を human:k2works が検証
* **Verification**: [014-functional-kotlin-style](/adr/simulation-engine/014-functional-kotlin-style.md) を human:k2works が検証
* **Verification**: [013-bdd-with-japanese-gherkin](/adr/simulation-engine/013-bdd-with-japanese-gherkin.md) を human:k2works が検証
* **Verification**: [012-exposed-for-data-access](/adr/simulation-engine/012-exposed-for-data-access.md) を human:k2works が検証
* **Verification**: [data-model](/design/simulation-engine/data-model.md) を human:k2works が検証
* **Verification**: [domain-model](/design/simulation-engine/domain-model.md) を human:k2works が検証
* **Verification**: [architecture_infrastructure](/design/simulation-engine/architecture_infrastructure.md) を human:k2works が検証
* **Verification**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を human:k2works が検証
* **Verification**: [017-living-documentation-with-jig-and-schemaspy](/adr/simulation-engine/017-living-documentation-with-jig-and-schemaspy.md) を human:k2works が検証
* **Creation**: [ADR-017](/adr/simulation-engine/017-living-documentation-with-jig-and-schemaspy.md) を作成。k2works の決定（Living Documentation の採用、JIG と SchemaSpy、GitHub Pages からのリンク）を、アーキテクチャ・ドメインモデル・データモデル・テスト・技術スタックの設計に反映
* **Verification**: [data-model](/design/simulation-engine/data-model.md) を human:k2works が検証
* **Verification**: [ui_design](/design/simulation-engine/ui_design.md) を human:k2works が検証
* **Verification**: [architecture_frontend](/design/simulation-engine/architecture_frontend.md) を human:k2works が検証
* **Verification**: [architecture_infrastructure](/design/simulation-engine/architecture_infrastructure.md) を human:k2works が検証
* **Verification**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を human:k2works が検証
* **Verification**: [006-oidc-session-and-secret-vault](/adr/simulation-engine/006-oidc-session-and-secret-vault.md) を human:k2works が検証
* **Verification**: [016-demo-environment-on-heroku](/adr/simulation-engine/016-demo-environment-on-heroku.md) を human:k2works が検証
* **Creation**: [ADR-016](/adr/simulation-engine/016-demo-environment-on-heroku.md) を作成。k2works の決定（デモ環境は Heroku のガイドに沿う）を、アーキテクチャ・データモデル・UI・テスト・非機能・運用・技術スタックの設計と ADR-006 に反映（ログインと制限は確認待ち）
* **Verification**: [domain-model](/design/simulation-engine/domain-model.md) を human:k2works が検証
* **Verification**: [data-model](/design/simulation-engine/data-model.md) を human:k2works が検証
* **Verification**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を human:k2works が検証
* **Verification**: [015-formal-methods-by-risk](/adr/simulation-engine/015-formal-methods-by-risk.md) を human:k2works が検証
* **Update**: k2works の決定（形式手法の導入）を、[テスト戦略](/design/simulation-engine/test_strategy.md)・[技術スタック](/design/simulation-engine/tech_stack.md) に反映。設計のモデル検査で見つかった 4 つの抜けを、[バックエンドアーキテクチャ](/design/simulation-engine/architecture_backend.md)・[データモデル](/design/simulation-engine/data-model.md)・[ドメインモデル](/design/simulation-engine/domain-model.md) で直した（確認待ち）（claude-code/claude-opus-5-6）
* **Creation**: [015-formal-methods-by-risk](/adr/simulation-engine/015-formal-methods-by-risk.md) を作成（claude-code/claude-opus-5-6）
* **Update**: k2works の決定（データアクセスは Exposed、テストは BDD 導入ガイドに準拠、開発は関数型プログラミングガイド Kotlin 編に準拠）を、[テスト戦略](/design/simulation-engine/test_strategy.md)・[ドメインモデル](/design/simulation-engine/domain-model.md)・[バックエンド](/design/simulation-engine/architecture_backend.md)・[データモデル](/design/simulation-engine/data-model.md)・[技術スタック](/design/simulation-engine/tech_stack.md) に反映
* **Creation**: [014-functional-kotlin-style](/adr/simulation-engine/014-functional-kotlin-style.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [013-bdd-with-japanese-gherkin](/adr/simulation-engine/013-bdd-with-japanese-gherkin.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [012-exposed-for-data-access](/adr/simulation-engine/012-exposed-for-data-access.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [tech_stack](/design/simulation-engine/tech_stack.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [operation](/design/simulation-engine/operation.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [non_functional](/design/simulation-engine/non_functional.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [test_strategy](/design/simulation-engine/test_strategy.md) を作成（claude-code/claude-opus-5-6）
* **Verification**: [ui_design](/design/simulation-engine/ui_design.md) を human:k2works が検証
* **Creation**: [ui_design](/design/simulation-engine/ui_design.md) を作成（claude-code/claude-opus-5-6）
* **Verification**: [domain-model](/design/simulation-engine/domain-model.md) を human:k2works が検証
* **Verification**: [data-model](/design/simulation-engine/data-model.md) を human:k2works が検証
* **Creation**: [domain-model](/design/simulation-engine/domain-model.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [data-model](/design/simulation-engine/data-model.md) を作成（claude-code/claude-opus-5-6）
* **Verification**: [architecture_infrastructure](/design/simulation-engine/architecture_infrastructure.md) を human:k2works が検証
* **Verification**: [architecture_frontend](/design/simulation-engine/architecture_frontend.md) を human:k2works が検証
* **Verification**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を human:k2works が検証
* **Verification**: [011-single-binary-and-embedding](/adr/simulation-engine/011-single-binary-and-embedding.md) を human:k2works が検証
* **Verification**: [010-reset-api-for-test-systems](/adr/simulation-engine/010-reset-api-for-test-systems.md) を human:k2works が検証
* **Verification**: [009-reuse-beer-game-kotlin](/adr/simulation-engine/009-reuse-beer-game-kotlin.md) を human:k2works が検証
* **Verification**: [008-aws-fargate-single-az-database](/adr/simulation-engine/008-aws-fargate-single-az-database.md) を human:k2works が検証
* **Verification**: [007-react-spa-console](/adr/simulation-engine/007-react-spa-console.md) を human:k2works が検証
* **Verification**: [006-oidc-session-and-secret-vault](/adr/simulation-engine/006-oidc-session-and-secret-vault.md) を human:k2works が検証
* **Verification**: [005-expression-evaluator-and-numbers](/adr/simulation-engine/005-expression-evaluator-and-numbers.md) を human:k2works が検証
* **Verification**: [004-single-gateway-write-ahead](/adr/simulation-engine/004-single-gateway-write-ahead.md) を human:k2works が検証
* **Verification**: [003-postgresql-run-queue](/adr/simulation-engine/003-postgresql-run-queue.md) を human:k2works が検証
* **Verification**: [002-event-log-and-immutable-records](/adr/simulation-engine/002-event-log-and-immutable-records.md) を human:k2works が検証
* **Verification**: [001-modular-monolith-hexagonal](/adr/simulation-engine/001-modular-monolith-hexagonal.md) を human:k2works が検証
* **Update**: 確認済みの要件（BR-65〜67、FR-71〜76、U-09）に合わせ、手元の構成の合い鍵、本番の区分での起動の拒否、模した業務システムの同梱、Unit の順番を [バックエンド](/design/simulation-engine/architecture_backend.md)・[フロントエンド](/design/simulation-engine/architecture_frontend.md) の設計と ADR-006・011 に反映
* **Creation**: [ADR-011](/adr/simulation-engine/011-single-binary-and-embedding.md) を作成し、単一の実行ファイルと、開発中の業務システムへの組み込みを、設計 3 文書と ADR-001・003・006 に反映
* **Update**: 動作環境（AWS 東京）と認証（Amazon Cognito）の決定、組み立てと起動の部品の名前（`lib`）、「開始の状態に戻す」API の条件を、[バックエンド](/design/simulation-engine/architecture_backend.md)・[インフラ](/design/simulation-engine/architecture_infrastructure.md) の設計と ADR-001・006・008・010 に反映
* **Creation**: [010-reset-api-for-test-systems](/adr/simulation-engine/010-reset-api-for-test-systems.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [009-reuse-beer-game-kotlin](/adr/simulation-engine/009-reuse-beer-game-kotlin.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [008-aws-fargate-single-az-database](/adr/simulation-engine/008-aws-fargate-single-az-database.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [007-react-spa-console](/adr/simulation-engine/007-react-spa-console.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [006-oidc-session-and-secret-vault](/adr/simulation-engine/006-oidc-session-and-secret-vault.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [005-expression-evaluator-and-numbers](/adr/simulation-engine/005-expression-evaluator-and-numbers.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [004-single-gateway-write-ahead](/adr/simulation-engine/004-single-gateway-write-ahead.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [003-postgresql-run-queue](/adr/simulation-engine/003-postgresql-run-queue.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [002-event-log-and-immutable-records](/adr/simulation-engine/002-event-log-and-immutable-records.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [001-modular-monolith-hexagonal](/adr/simulation-engine/001-modular-monolith-hexagonal.md) を作成（claude-code/claude-opus-5-6）
* **Update**: [architecture_backend](/design/simulation-engine/architecture_backend.md) を更新（claude-code/claude-opus-5-6）
* **Creation**: [architecture_infrastructure](/design/simulation-engine/architecture_infrastructure.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [architecture_frontend](/design/simulation-engine/architecture_frontend.md) を作成（claude-code/claude-opus-5-6）
* **Verification**: [user_story](/requirements/simulation-engine/user_story.md) を human:k2works が検証
* **Verification**: [system_usecase](/requirements/simulation-engine/system_usecase.md) を human:k2works が検証
* **Verification**: [business_usecase](/requirements/simulation-engine/business_usecase.md) を human:k2works が検証
* **Verification**: [requirements_definition](/requirements/simulation-engine/requirements_definition.md) を human:k2works が検証
* **Update**: 単一の実行ファイルと、開発中の基幹業務システムへの組み込み（DEC-13）を、[要件定義](/requirements/simulation-engine/requirements_definition.md)・ユースケース・ユーザーストーリーと、戦略の 2 文書に反映
* **Verification**: [user_story](/requirements/simulation-engine/user_story.md) を human:k2works が検証
* **Verification**: [system_usecase](/requirements/simulation-engine/system_usecase.md) を human:k2works が検証
* **Verification**: [business_usecase](/requirements/simulation-engine/business_usecase.md) を human:k2works が検証
* **Creation**: ユーザーストーリーと受入条件の初稿を作成
* **Creation**: システムユースケースの初稿を作成
* **Creation**: ビジネスユースケースの初稿を作成
* **Verification**: [requirements_definition](/requirements/simulation-engine/requirements_definition.md) を human:k2works が検証
* **Update**: practical-database-design PR 6 が main に入ったことを、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に反映
* **Update**: 販売管理の番号の重なりと、仕訳が残高に反映されない問題を practical-database-design PR 6 で直したこと（マージ待ち）を、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に反映
* **Update**: 複数の業務システムをまたぐ実行（DEC-11）と統合管理画面（DEC-12）を初回リリースの範囲に加え、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に反映。販売管理と財務会計を起動して確かめた結果も追記
* **Update**: 連携先への API 追加（practical-database-design PR 5）が main に入ったことを、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に反映
* **Update**: 最初の版で業務システムを動かすのは自社の段だけと決まり（DEC-10）、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に反映
* **Update**: [business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に、決定 DEC-07（生産管理への API の追加）、DEC-08（マクロ経済に基づく市場とサプライチェーンのシミュレーション）、DEC-09（接続の切り替えによる業務システムのテストとベンチマーク）を反映
* **Update**: 検証用の連携先が practical-database-design の製品に決まり、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に決定 DEC-06 と、連携先に足りない API の一覧を反映
* **Update**: コアエンジンを beer-game-kotlin をベースに作ることが決まり、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) に決定 DEC-05 を追加し、仮定 ASM-01 を欠番に変更
* **Update**: [business_architecture](/strategy/business_architecture.md) の製品名を「X ビジネスシミュレータ」に変更
* **Update**: 登録の操作を検証用の環境に限ることが決まり、[business_architecture](/strategy/business_architecture.md)・[inception-deck](/strategy/inception-deck.md)・[要件定義](/requirements/simulation-engine/requirements_definition.md) の仮定 ASM-04 を決定 DEC-04 に変更
* **Update**: [シミュレーションエンジンの要件定義](/requirements/simulation-engine/requirements_definition.md)・[inception-deck](/strategy/inception-deck.md)・[business_architecture](/strategy/business_architecture.md) に、決定（エンジンが基幹業務システムの API の入出力操作を実行し、業務システムの実行をシミュレーションする）を反映
* **Update**: [inception-deck](/strategy/inception-deck.md) を、決定（基幹業務システムと API で連携する、実用のコアエンジン）に合わせて書き直し
* **Update**: [business_architecture](/strategy/business_architecture.md) を、決定（基幹業務システムと API で連携する、実用のコアエンジン）に合わせて書き直し
* **Creation**: [シミュレーションエンジンの要件定義](/requirements/simulation-engine/requirements_definition.md) を作成し、[要件の索引](/requirements/index.md) と MkDocs のナビゲーションに登録
* **Creation**: [inception-deck](/strategy/inception-deck.md) を作成（claude-code/claude-opus-5-6）
* **Creation**: [business_architecture](/strategy/business_architecture.md) を作成（claude-code/claude-opus-5-6）

## 2026-12-17
* **Update**: AI-DLC 版の各ガイド（[用語集](/reference/AI-DLC用語集.md)・[リリース・イテレーション計画ガイド](/reference/リリース・イテレーション計画ガイド_AI-DLC版.md)・[開発ガイド](/reference/開発ガイド_AI-DLC版.md)・[導入ガイド](/reference/AI-DLC導入ガイド.md)・[コーディングとテストガイド](/reference/コーディングとテストガイド_AI-DLC版.md)・[ユースケース作成ガイド](/reference/ユースケース作成ガイド_AI-DLC版.md)）を参照実装 aidlc-workflows の定義に合わせた。Bolt を「一緒に届ける 1 つ以上の Unit のまとまり」（Delivery Planning 2.9）とし、ステップ計画を Unit ごとの Plan Approval、Unit ごとの詳細設計を Construction 3.1〜3.4 に置いた（claude-code/claude-opus-5-5）

## 2026-12-14
* **Update**: [オブジェクト指向開発ガイド](/reference/オブジェクト指向開発ガイド.md) に、JIG（開発言語が JVM 言語の場合）と SchemaSpy の導入推奨を追記（claude-code/claude-sonnet-5-5）
* **Update**: [JIG 導入ガイド](/reference/JIG導入ガイド.md) と [SchemaSpy 導入ガイド](/reference/SchemaSpy導入ガイド.md) を [リファレンス索引](/reference/index.md) と MkDocs のナビゲーションに登録し、[ドキュメント索引](/index.md) のリファレンス件数を 52 件に更新（claude-code/claude-sonnet-5-5）

## 2026-12-08
* **Creation**: [オブジェクト指向開発ガイド](/reference/オブジェクト指向開発ガイド.md) を作成（claude-code/claude-opus-5-5）
* **Update**: オブジェクト指向開発ガイドの追加に合わせて、[リファレンス索引](/reference/index.md) と MkDocs のナビゲーションに登録し、[ドキュメント索引](/index.md) のリファレンス件数を 50 件に更新（claude-code/claude-fable-5-2）

## 2026-12-01
* **Update**: [テンプレートの README](/template/README.md) と [アプリケーション開発環境セットアップ手順書](/template/アプリケーション開発環境セットアップ手順書.md) の Node.js の前提バージョンを 26 に更新（claude-code/claude-sonnet-5-5）

## 2026-11-28
* **Creation**: [関数型プログラミングガイド（TypeScript 編）](/reference/関数型プログラミングガイド_TypeScript編.md) を作成（claude-code/claude-sonnet-5-5）
* **Update**: TypeScript 編の追加に合わせて、[リファレンス索引](/reference/index.md) と MkDocs のナビゲーションに登録し、[Kotlin 編](/reference/関数型プログラミングガイド_Kotlin編.md)・[Rust 編](/reference/関数型プログラミングガイド_Rust編.md)・[Scala 編](/reference/関数型プログラミングガイド_Scala編.md) の参考資料にリンクを追加。TypeScript 編の参考資料にあった、存在しないファイルへのリンクを削除（claude-code/claude-sonnet-5-5）

## 2026-10-03
* **Update**: プロジェクト別 7 カテゴリ（requirements/design/development/operation/adr/journal/review）のカテゴリ索引を「プロジェクト一覧」表の形式に変更し、ドキュメント一覧は `apply-docs-structure` のテンプレートから作る `<category>/<project>/index.md` に移動。[ジャーナル](/journal/index.md) の索引を新規作成し、[ドキュメント構成ガイド](/reference/ドキュメント構成ガイド.md) の追加手順を更新（claude-code/claude-opus-5-5）
* **Update**: MkDocs のナビゲーションをプロジェクト単位で折りたためるように変更（`navigation.sections` を外し、add-project が nav にプロジェクトのグループを追加）。[ドキュメント構成ガイド](/reference/ドキュメント構成ガイド.md) に nav の規約を追記（claude-code/claude-opus-5-5）

## 2026-09-26
* **Creation**: [BDD導入ガイド](/reference/BDD導入ガイド.md) を作成（claude-code/claude-opus-5）

## 2026-09-12
* **Verification**: [AI-DLC用語集](/reference/AI-DLC用語集.md) を human:kakimomokuri が検証
* **Verification**: [コーディングとテストガイド_AI-DLC版](/reference/コーディングとテストガイド_AI-DLC版.md) を human:kakimomokuri が検証
* **Verification**: [ユースケース作成ガイド_AI-DLC版](/reference/ユースケース作成ガイド_AI-DLC版.md) を human:kakimomokuri が検証
* **Verification**: [リリース・イテレーション計画ガイド_AI-DLC版](/reference/リリース・イテレーション計画ガイド_AI-DLC版.md) を human:kakimomokuri が検証
* **Verification**: [開発ガイド_AI-DLC版](/reference/開発ガイド_AI-DLC版.md) を human:kakimomokuri が検証
* **Verification**: [AI-DLC導入ガイド](/reference/AI-DLC導入ガイド.md) を human:kakimomokuri が検証
* **Creation**: [AI-DLC 用語集](/reference/AI-DLC用語集.md) を新規作成。論文・参照実装・本プロジェクトの AI-DLC 版ガイドの用語を 6 区分で定義し、XP・Scrum との対応表と参照先を追加。`CLAUDE.md` の参照表にも登録。
* **Creation**: [開発ガイド（AI-DLC 版）](/reference/開発ガイド_AI-DLC版.md) を新規作成。XP 版の開発ライフサイクル（分析・開発・運用・構築・配置）を AI-DLC の 3 フェーズで読み替え、各活動で AI が生成し人が検証するものを定義。AI-DLC 版ガイド 4 本と XP 版ガイドの対応表を追加。あわせて `CLAUDE.md` に AI-DLC を採用する旨と守るべき 6 原則を明記し、ペルソナの参照先を開発ガイド（AI-DLC 版）に変更。
* **Creation**: [コーディングとテストガイド（AI-DLC 版）](/reference/コーディングとテストガイド_AI-DLC版.md) を新規作成。XP 版の章構成を保ちながら、TDD の三原則を AI に守らせる Bolt 開発フロー、承認ゲートの密度選択、AI 向けのアプローチ指示、ステップ計画、Red/Green/Refactor 各フェーズの人の検証観点、AI 生成コード固有の品質観点、ソース束縛レビュー、テスト戦略の水準、ガードレール化、quick-cement としての技術的負債、開発スキルの読み替え表を定義。
* **Creation**: [ユースケース作成ガイド（AI-DLC 版）](/reference/ユースケース作成ガイド_AI-DLC版.md) を新規作成。XP 版の章構成を保ちながら、Mob Elaboration によるユースケース作成手順、12 ステップの AI と人の分担、トレーサビリティ項目を加えたテンプレート、セマンティクス密度、AI 生成ユースケースの検証観点、ブラウンフィールドのリバースエンジニアリング、プロンプトパターン、分析スキルの読み替え表を定義。
* **Creation**: [リリース・イテレーション計画ガイド（AI-DLC 版）](/reference/リリース・イテレーション計画ガイド_AI-DLC版.md) を新規作成。XP 版の章構成を保ちながら、Intent → Unit → Bolt の計画階層、承認駆動の Bolt 計画、エントロピー評価による見積もり、完了 Unit 数・ゲート通過数・リードタイムによる進捗管理、リスク台帳、Bolt 終了報告テンプレート、計画スキルの読み替え表を定義。
* **Update**: [AI-DLC 導入ガイド](/reference/AI-DLC導入ガイド.md) を一次情報（Method Definition Paper・aidlc-workflows ユーザーガイド）で精査し拡充。10 の基本原則、成果物定義（Intent・Unit・Bolt・Domain/Logical Design・Deployment Unit）、Inception の 6 成果物、グリーンフィールド／ブラウンフィールド実践例、付録 A のプロンプトパターン、参照実装の 5 フェーズ 33 ステージ・スコープ・エージェント・承認ゲート・監査ログ、33 ステージと Skills の対応表を追加。
* **Creation**: [AI-DLC 導入ガイド](/reference/AI-DLC導入ガイド.md) を新規作成。AI-DLC の概要・コア原則・3 フェーズ・ベストプラクティスを整理し、XP と Skills 体系への対応表と段階的な導入ステップを定義。

## 2026-08-26
* **Verification**: [ドキュメント構成ガイド](/reference/ドキュメント構成ガイド.md) を human:kakimomokuri が検証
* **Update**: ドキュメント構成ガイドを更新。docs/review を共通からプロジェクト別カテゴリに変更（プロジェクト別は 7 カテゴリに）。
* **Creation**: ドキュメント構成ガイドを新規作成。単一企業・統合戦略・複数プロジェクトのコンセプトと apps/ との対応規約を定義。

## 2026-08-25
* **Update**: リンク切れ 53 件を修正。`grokking-concurrency` のサンプルコード参照をインラインコード表記に統一、`functional-desgin-ppp/elixir` の目次 6〜10 章を実際の章構成に合わせて書き直し、[Codex CLI MCP アプリケーション開発フロー](/reference/CodexCLIMCPアプリケーション開発フロー.md) の関連ドキュメントを実在ガイドに付け替え、未執筆の付録は「未作成」と明記。`template/まずこれを読もうリスト.md` の 10 件はコピー先基準のパスのため据え置き。
* **Migration**: `docs/` を OKF v0.2 の知識バンドルに移行。601 件のコンセプト（Article 552 件・Reference 31 件・Template 18 件）に `type`・`title`・`description`・`tags`・`generated` を付与し、ルート `index.md` に `okf_version: "0.2"` を宣言。本文は変更していない。Wiki.js 由来のフロントマターは OKF 形式に併合した。
