#!/usr/bin/env bash

ss_root_directory="${XDG_CONFIG_HOME}/quickshell/ss"
ss_internals_directory="${ss_root_directory}/.internals"
ss_log_directory="/tmp/ss"

ss_hashes_file="${ss_internals_directory}/hashes"
ss_version_file="${ss_internals_directory}/versions"
ss_start_mode_file="/tmp/ss_start_mode"

ss_instance_ID=""
ss_instance_filepath=""
ss_config_name="ss"
ss_start_mode=$(cat $ss_start_mode_file 2>/dev/null)

check_internals_exists()
{
    if [[ -d "$ss_internals_directory" ]] &>/dev/null; then
        true
    else
        false
    fi
}

fix_internals_directory()
{
    if ! check_internals_exists; then
        mkdir $ss_internals_directory
    fi
}

ss_get_instance()
{
    declare -i number_of_instances=$(qs list --all | awk 'NR % 7 == 1 { count++ } END { print count }')

    for ((i = 0; i < number_of_instances; i++)); do
        ((instance_stride += i > 1 ? 7 : 0))

        ss_instance_ID=$(qs list --all | awk "NR == 1 + $instance_stride { print \$2 }" | sed 's/://')
        ss_instance_filepath=$(qs list --all | awk "NR == 4 + $instance_stride { print \$3 }")

        if ss_check_running_instance; then
            break
        fi
    done
}

ss_check_running_instance()
{
    if [[ "$ss_instance_filepath" =~ "$ss_root_directory" ]]; then
        true
    else
        false
    fi
}

ss_start()
{
    case $1 in
        -n|--no-duplicate)
            echo $1 > $ss_start_mode_file

            qs -c $ss_config_name -n
            ;;
        -d|--daemonized)
            echo $1 > $ss_start_mode_file

            qs -c $ss_config_name -d
            ;;
        -a|--no-duplicate-daemonized)
            echo $1 > $ss_start_mode_file

            qs -c $ss_config_name -n -d
            ;;
        "")
            echo $1 > $ss_start_mode_file

            qs -c $ss_config_name
            ;;
        *)
            echo "unknown argument \"$1\"!"
            exit 1
            ;;
    esac
}

ss_help()
{
    echo "sscli - wrapper over Quickshell CLI for easier interaction with ss"
    echo "Usage: sscli [h | help] [v | version] [s | start] [l | log] [k | kill]"
    echo
    echo "Options:"
    echo "    h, help                     Show this message and exit"
    echo "    v, version                  Show versions for both ss and sscli and exit"
    echo "    s, start   <Mode>           Start ss in an optional mode"
    echo "    l, log     [-f | --follow]  Print/Follow ss log from quickshell"
    echo "    k, kill    [-r | --restart] Kill/Restart an ss instance"
    echo
    echo "Modes:"
    echo "    -n, --no-duplicate            Exit immediately if another instance of ss is running"
    echo "    -d, --daemonized              Detach ss instance from the terminal"
    echo "    -a, --no-duplicate-daemonized Start ss in both \"no-duplicate\" and \"daemonized\" modes"

    exit 0
}

ss_version()
{
    ss_version=$(cat ${ss_version_file} | awk 'NR == 1')
    ss_hash=$(cat ${ss_hashes_file} | awk 'NR == 1')

    sscli_version=$(cat ${ss_version_file} | awk 'NR == 2')
    sscli_hash=$(cat ${ss_hashes_file} | awk 'NR == 2')

    echo "ss ${ss_version} rev ${ss_hash}"
    echo "sscli ${sscli_version} rev ${sscli_hash}"

    exit 0
}

ss_main()
{
    if ! [[ -d "$ss_log_directory" ]]; then
        mkdir $ss_log_directory
    fi

    case $1 in
        h|help|"")
            ss_help
            ;;
        v|version)
            ss_version
            ;;
        s|start)
            ss_start $2
            ;;
        l|log)
            ss_get_instance

            if [[ "$2" == "-f" ]] || [[ "$2" == "--follow" ]]; then
                qs log -f -i $ss_instance_ID
            else
                qs log -i $ss_instance_ID
            fi
            ;;
        k|kill)
            ss_get_instance

            qs kill -i $ss_instance_ID

            if [[ "$2" == "-r" ]] || [[ "$2" == "--restart" ]]; then
                ss_start $ss_start_mode
            fi
            ;;
        *)
            echo "unknown option \"$1\"!"
            exit 1
            ;;
    esac
}

if ! (return 0 2>/dev/null); then
    ss_main "$@" 2>&1 | tee >(sed -r "s/\x1b\[[0-9;]*[JKmsu]//g" >> ${ss_log_directory}/$(date +%F).txt)
fi
