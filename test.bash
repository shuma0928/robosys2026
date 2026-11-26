#!/bin/bash
# SPDX-FileCopyrightText: 2026 稲垣秀磨
# SPDX-License-Identifier: BSD-3-Clause

set -e

# 正常系テスト
result=$(echo "90" | ./motorcalc 555 7.5)
expected="15.20 14.985 1.59 23.85"

if [ "$result" != "$expected" ]; then
    echo "Test failed: 555 motor" >&2
    exit 1
fi

# 385モーターのテスト
result=$(echo "100" | ./motorcalc 385 2)

if [ -z "$result" ]; then
    echo "Test failed: 385 motor" >&2
    exit 1
fi

# 735モーターのテスト
result=$(echo "90" | ./motorcalc 735 10)

if [ -z "$result" ]; then
    echo "Test failed: 735 motor" >&2
    exit 1
fi

# 異常系テスト
if echo "90" | ./motorcalc 999 2 >/dev/null 2>&1; then
    echo "Test failed: invalid motor" >&2
    exit 1
fi

if echo "90" | ./motorcalc 555 -1 >/dev/null 2>&1; then
    echo "Test failed: invalid gear ratio" >&2
    exit 1
fi

echo "All tests passed"