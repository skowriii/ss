#!/usr/bin/env bash

source "$(dirname "$0")/sscli.sh"

main()
{
    ss_version="v2026.12.10.1"
    sscli_version="v2026.12.10.1"

    fix_internals_directory

    echo "$ss_version" > "$ss_version_file"
    echo "$sscli_version" >> "$ss_version_file"
}

main
