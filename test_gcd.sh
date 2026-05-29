#!/bin/bash

# gcd.sh の動作確認を行うテスト用シェルスクリプト

out_file="./.test_gcd_out"
err_file="./.test_gcd_err"

fail() {
  echo "Test failed: $1" 1>&2
  rm -f "$out_file" "$err_file"
  exit 1
}

run_success_test() {
  description="$1"
  a="$2"
  b="$3"
  expected="$4"

  output=$(./gcd.sh "$a" "$b" 2>"$err_file")
  status=$?

  if [ "$status" -ne 0 ]; then
    echo "標準エラー出力:" 1>&2
    cat "$err_file" 1>&2
    fail "$description: 正常系なのにエラー終了しました。"
  fi

  if [ "$output" != "$expected" ]; then
    fail "$description: 期待値は $expected ですが、実際は $output でした。"
  fi

  echo "OK: $description"
}

run_error_test() {
  description="$1"
  shift

  ./gcd.sh "$@" >"$out_file" 2>"$err_file"
  status=$?

  if [ "$status" -eq 0 ]; then
    fail "$description: 異常系なのに正常終了しました。"
  fi

  if [ ! -s "$err_file" ]; then
    fail "$description: エラーメッセージが標準エラー出力に出ていません。"
  fi

  echo "OK: $description"
}

run_success_test "2と4の最大公約数" 2 4 2
run_success_test "12と18の最大公約数" 12 18 6
run_success_test "17と13の最大公約数" 17 13 1
run_success_test "100と10の最大公約数" 100 10 10
run_success_test "81と27の最大公約数" 81 27 27

run_error_test "引数が1つの場合" 3
run_error_test "引数が3つの場合" 2 4 6
run_error_test "文字が含まれる場合" a 4
run_error_test "0が含まれる場合" 0 4
run_error_test "負の数が含まれる場合" -2 4
run_error_test "小数が含まれる場合" 1.5 3

rm -f "$out_file" "$err_file"

echo "すべてのテストに成功しました。"
