#!/usr/bin/env bash
source bin/envlens
for rhs in '#ff0000' ' # note' 'hello world #note' 'https://example.test/?a=1&b=2' 'one\two' \
    'red#blue #comment'; do
    parse_value "$rhs"
    rc=$?
    printf 'status=%s value=%q reason=%s\n' "$rc" "$value" "$reason"
done

parse_value '"say \"hi\""'
[[ $value == 'say "hi"' ]] || exit 1
parse_value '"one\two"'
[[ $value == 'one\two' ]] || exit 1