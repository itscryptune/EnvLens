#!/usr/bin/env bash
source bin/envlens
trim $' \tDemo App \t'
printf '%q\n' "$trimmed"
trim $' \t'
printf '%q\n' "$trimmed"