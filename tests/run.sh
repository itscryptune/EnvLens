#!/usr/bin/env bash

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd) || exit 2
tool=$root/bin/envlens
tmp=$(mktemp -d) || exit 2
trap 'rm -rf -- "$tmp"' EXIT
pass=0
fail=0

run_case() {
    local name=$1 expected=$2 rc
    shift 2
    "$@" > "$tmp/out" 2> "$tmp/err"
    rc=$?
    if [[ $rc == "$expected" ]]; then
        printf 'ok: %s\n' "$name"
        ((pass += 1))
    else
        printf 'fail: %s (expected %s, got %s)\n' "$name" "$expected" "$rc"
        ((fail += 1))
    fi
}

assert_contains() {
    local name=$1 file=$2 fragment=$3
    if grep -Fq -- "$fragment" "$file"; then
        printf 'ok: %s\n' "$name"
        ((pass += 1))
    else
        printf 'fail: %s\n' "$name"
        ((fail += 1))
    fi
}

assert_absent() {
    local name=$1 file=$2 fragment=$3 rc
    grep -Fq -- "$fragment" "$file"
    rc=$?
    if ((rc == 1)); then
        printf 'ok: %s\n' "$name"
        ((pass += 1))
    else
        printf 'fail: %s\n' "$name"
        ((fail += 1))
    fi
}

assert_same() {
    local name=$1 left=$2 right=$3
    if cmp -s -- "$left" "$right"; then
        printf 'ok: %s\n' "$name"
        ((pass += 1))
    else
        printf 'fail: %s\n' "$name"
        ((fail += 1))
    fi
}


run_case help 0 "$tool" --help
run_case unknown 2 "$tool" dummy
run_case demo 0 "$tool" check "$root/examples/demo.env"
assert_contains demo-summary "$tmp/out" '1 issues: 0 errors, 1 warnings'
assert_contains demo-warning "$tmp/err" W01
run_case broken 1 "$tool" check "$root/examples/broken.env"
assert_contains broken-summary "$tmp/out" '4 issues: 3 errors, 1 warnings'
assert_contains duplicate "$tmp/err" E06


printf '%d passed, %d failed\n' "$pass" "$fail"
if ((fail)); then
    exit 1
fi
exit 0