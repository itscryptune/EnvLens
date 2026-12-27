#!/usr/bin/env bash
source bin/envlens
parse_file examples/demo.env
parse_file examples/broken.env

printf 'second result: %s keys, %s assignments\n' "${#keys[@]}" "$assignments"