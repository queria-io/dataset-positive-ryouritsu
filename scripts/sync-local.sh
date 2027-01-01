#!/usr/bin/env bash
# 日本国内から回す Sync。データを新しくするときに使う。
#
# josei.py の取得元（女性の活躍推進企業データベース）は日本国外からのアクセスを
# 403 で弾くため、GitHub Actions の Sync では前回の値を引き継ぐ（MAINTAINING.md）。
#
# 公開には `queria login` 済みであること（fdl がそこからトークンを取る）。
# ログインしていない環境では FDL_TOKEN に書き込めるトークンを渡す。
#
set -euo pipefail
cd "$(dirname "$0")/.."

if [ ! -f shared/scripts/build-fdl.sh ]; then
  git clone --depth 1 --branch stable https://github.com/queria-io/dataset-shared.git shared
fi
: "${FDL_V2:?0.55.0 以降の仮想環境の FDL の絶対パスを指定してください}"
uv sync --locked
bash scripts/build.sh
