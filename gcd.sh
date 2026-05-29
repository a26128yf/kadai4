#!/bin/bash

# 最大公約数を計算するシェルスクリプト
# 2つの自然数を引数として受け取り、最大公約数を表示する。

error_exit() {
  echo "Error: $1" 1>&2
  exit 1
}

if [ "$#" -ne 2 ]; then
  error_exit "自然数を2つ指定してください。"
fi

for n in "$1" "$2"
do
  if ! [[ "$n" =~ ^[1-9][0-9]*$ ]]; then
    error_exit "引数は1以上の整数にしてください。"
  fi
done

a=$1
b=$2

while [ "$b" -ne 0 ]
do
  r=$((a % b))
  a=$b
  b=$r
done

echo "$a"
