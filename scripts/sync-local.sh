#!/usr/bin/env bash
# 日本国内から回す Sync。データを新しくするときに使う。
#
# josei.py の取得元（女性の活躍推進企業データベース）は日本国外からのアクセスを
# 403 で弾くため、GitHub Actions の Sync では前回の値を引き継ぐ（MAINTAINING.md）。
#
# 公開には `queria login` 済みであること（fdl がそこからトークンを取る）。
# ログインしていない環境では FDL_TOKEN に書き込めるトークンを渡す。
#
# uv.lock は fdl を最新に上げてから同期する。差分が出たらコミットする。
set -euo pipefail

cd "$(dirname "$0")/.."

# scripts/build.sh は shared/ を呼ぶ。無ければ取得する
[ -d shared ] || git clone --depth=1 https://github.com/queria-io/dataset-shared.git shared

uv lock --upgrade-package fdl-cli
uv sync
bash scripts/build.sh

echo "published. uv.lock に差分があればコミットすること"
