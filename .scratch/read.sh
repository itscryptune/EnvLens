#!/usr/bin/env bash
printf 'PORT=8080\r\nDEBUG=true' > .scratch/lines.env
while IFS= read -r line; do
    printf '%s\n' 'read one line'
done < .scratch/lines.env
