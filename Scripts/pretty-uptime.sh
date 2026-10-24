#!/usr/bin/env bash

if pretty=$(uptime --pretty 2>/dev/null) && [[ -n "$pretty" ]]; then
	printf '%s\n' "$pretty"
	exit 0
fi

read -r seconds _ < /proc/uptime
seconds=${seconds%.*}

days=$(( seconds / 86400 ))
hours=$(( seconds % 86400 / 3600 ))
minutes=$(( seconds % 3600 / 60 ))

unit() {
	(( $1 == 1 )) && printf '%d %s' "$1" "$2" || printf '%d %ss' "$1" "$2"
}

parts=()

(( days > 0 )) && parts+=("$(unit "$days" day)")
(( hours > 0 )) && parts+=("$(unit "$hours" hour)")
(( minutes > 0 || ${#parts[@]} == 0 )) && parts+=("$(unit "$minutes" minute)")

printf 'up %s\n' "$(IFS='|'; str="${parts[*]}"; printf '%s' "${str//|/, }")"
