#!/usr/bin/env bash
# 説明 (*.tabledoc.yml) の無いテーブルは Queria に掲載しない
export FDL_UNDESCRIBED="${FDL_UNDESCRIBED:-hidden}"
exec "$(dirname "$0")/../shared/scripts/build-fdl.sh" "$@"
