#!/bin/bash
# SPDX-FileCopyrightText: 2026 稲垣秀磨
# SPDX-License-Identifier: BSD-3-Clause

set -e

# 555モーターのテスト
result=$(echo "90" | ./motorcalc 555 7.5)
expected="15.20 14.985 1.59 23.85"

if [ "$result" != "$expected" ]; then
    echo "Test failed: 555 motor" >&2
    exit 1
fi

# 385モーターのテスト
result=$(echo "100" | ./motorcalc 385 2)
expected="32.80 1.356 3.43 4.66"

if [ "$result" != "$expected" ]; then
    echo "Test failed: 385 motor" >&2
    exit 1
fi

# 735モーターのテスト
result=$(echo "90" | ./motorcalc 735 10)
expected="1567.00 1.278 164.10 209.71"

if [ "$result" != "$expected" ]; then
    echo "Test failed: 735 motor" >&2
    exit 1
fi

# ギヤ比1のテスト
result=$(echo "100" | ./motorcalc 555 1)
expected="114.00 2.220 11.94 26.50"

if [ "$result" != "$expected" ]; then
    echo "Test failed: gear ratio 1" >&2
    exit 1
fi

# 不正なモーター名
if echo "90" | ./motorcalc 999 2 >/dev/null 2>&1; then
    echo "Test failed: invalid motor" >&2
    exit 1
fi

# ギヤ比0
if echo "90" | ./motorcalc 555 0 >/dev/null 2>&1; then
    echo "Test failed: zero gear ratio" >&2
    exit 1
fi

# 負のギヤ比
if echo "90" | ./motorcalc 555 -1 >/dev/null 2>&1; then
    echo "Test failed: negative gear ratio" >&2
    exit 1
fi

echo "All tests passed"
