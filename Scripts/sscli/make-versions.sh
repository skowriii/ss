#!/usr/bin/env bash

source "$(dirname "$0")/sscli"

main()
{
    ss_version="v0.7.0"
    sscli_version="v1.1.0"

    fix_internals_directory

    echo $ss_version > ${ss_version_file}
    echo $sscli_version >> ${ss_version_file}
}

main
