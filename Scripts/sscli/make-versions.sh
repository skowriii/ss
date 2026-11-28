#!/usr/bin/env bash

source "$(dirname "$0")/sscli.sh"

main()
{
    ss_version="v2026.11.28.2"
    sscli_version="v1.1.0"

    fix_internals_directory

    echo "$ss_version" > "$ss_version_file"
    echo "$sscli_version" >> "$ss_version_file"
}

main
