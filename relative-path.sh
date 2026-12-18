#!/bin/sh
# Copyright (C) 2026 Joseph Maloney
# SPDX-License-Identifier: BSD-2-Clause
#
# relative-path.sh FROM TO: the path from folder FROM to folder TO, both
# absolute, as ../../x/y ("." when they are the same). For RUNPATHs relative
# to $ORIGIN (GNUmakefile). Repeated slashes count as one.
from=$(printf '%s\n' "$1" | tr -s /)
to=$(printf '%s\n' "$2" | tr -s /)
from=${from%/}
to=${to%/}
up=
while [ -n "$from" ]; do
    case "$to/" in
        "$from"/*) break ;;
    esac
    from=${from%/*}
    up="../$up"
done
rest=${to#"$from"}
rest=${rest#/}
path="$up$rest"
path=${path%/}
echo "${path:-.}"
