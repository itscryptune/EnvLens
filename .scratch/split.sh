#!/usr/bin/env bash
sample='URL=https://example.test/?a=1&b=2'
printf 'key=%s\n' "${sample%%=*}"
printf 'rhs=%s\n' "${sample#*=}"