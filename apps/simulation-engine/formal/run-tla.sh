#!/usr/bin/env bash
# 設計のモデル（TLA+）をすべて検査し、期待どおりの結果かを確かめる。
# 使い方: ./run-tla.sh    必要なもの: Java 17 以上、curl、sha256sum
set -euo pipefail
cd "$(dirname "$0")/tla"

TLA_VERSION=1.7.4
TLA_SHA256=936a262061c914694dfd669a543be24573c45d5aa0ff20a8b96b23d01e050e88
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/simulation-engine"
JAR="$CACHE/tla2tools-$TLA_VERSION.jar"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

if [ ! -f "$JAR" ]; then
  mkdir -p "$CACHE"
  curl -fsSL --retry 3 -o "$work/tla2tools.jar" \
    "https://github.com/tlaplus/tlaplus/releases/download/v$TLA_VERSION/tla2tools.jar"
  mv "$work/tla2tools.jar" "$JAR"
fi
echo "$TLA_SHA256  $JAR" | sha256sum --check --quiet

PASS='Model checking completed. No error has been found.'
failed=0
checked=0

# 引数: モデル、設定、出力に必ず現れる文（通るはずなら PASS、破れるはずなら破れ方）
check() {
  local model="$1" config="$2" expected="$3" log="$work/$2.log"
  java -XX:+UseParallelGC -cp "$JAR" tlc2.TLC -workers auto \
    -metadir "$work/$config" -config "$config.cfg" "$model.tla" >"$log" 2>&1 || true
  checked=$((checked + 1))
  if grep -qF "$expected" "$log"; then
    echo "OK    $config: $expected"
  else
    failed=$((failed + 1))
    echo "NG    $config: 期待は「$expected」"
    tail -n 40 "$log"
  fi
}

# 今の設計。反例が無いこと
check Registration Registration "$PASS"
check Registration Registration_Dedup "$PASS"
check EnvironmentLease EnvironmentLease "$PASS"

# 決まりを 1 つ外した設計。反例が見つかること（検査が働いている証拠）
check Registration Registration_Bad_NoSettle 'Invariant AtMostOnce is violated.'
check Registration Registration_Bad_NoSendBy 'Invariant AtMostOnce is violated.'
check Registration Registration_Bad_NoDrain 'Invariant NoProductionWrite is violated.'
check EnvironmentLease EnvironmentLease_Bad_Each 'Deadlock reached.'
check EnvironmentLease EnvironmentLease_Bad_All 'Temporal properties were violated.'

# 調べたい状態に、実際に届いていること
check Registration Registration_Reach_Resent 'Invariant NeverResent is violated.'
check Registration Registration_Reach_Halted 'Invariant NeverHalted is violated.'
check Registration Registration_Reach_Changed 'Invariant NeverChanged is violated.'

configs=$(find . -name '*.cfg' | wc -l)
if [ "$checked" -ne "$configs" ]; then
  echo "NG    設定ファイルは $configs 個、検査したのは $checked 個"
  failed=$((failed + 1))
fi
echo "検査 $checked 件、期待と違うもの $failed 件"
[ "$failed" -eq 0 ]
