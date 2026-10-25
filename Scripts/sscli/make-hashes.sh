#!/usr/bin/env bash

source "$(dirname "$0")/sscli.sh"

ss_find_hash()
{
    git log --format='format:%H %s' | grep $2 "${1}.*:" | awk 'NR == 1 { print $1 }'
}

main()
{
    fix_internals_directory

    ss_hash=$(ss_find_hash 'sscli' -v)
    sscli_hash=$(ss_find_hash 'sscli')

    echo $ss_hash > $ss_hashes_file
    echo $sscli_hash >> $ss_hashes_file
}

main
