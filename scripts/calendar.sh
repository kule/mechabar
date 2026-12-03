#!/usr/bin/env bash
#
# Interactive TUI calendar
#
# Requirements:
# - cal (util-linux)
#
# Keys: h/l month, j/k year, t today, ? help, q quit
#

month=$(date +%-m)
year=$(date +%Y)
help=0

tput civis
trap 'tput cnorm' EXIT

while true; do
	clear
	printf "\n"
	today=0
	[[ $month == "$(date +%-m)" && $year == "$(date +%Y)" ]] && today=$(date +%-d)
	cal --color=never -m "$month" "$year" | awk -v today="$today" '
		NR == 1 { print "  " $0; print ""; next }
		{
			out = "  "
			for (i = 0; i < 7; i++) {
				cell = substr($0, i * 3 + 1, 2)
				if (NR > 2 && cell + 0 == today && today > 0) cell = "\033[7m" cell "\033[27m"
				if (i >= 5) cell = "\033[90m" cell "\033[39m"
				out = out cell (i < 6 ? " " : "")
			}
			print out
		}'
	if ((help)); then
		printf "\n  \e[2mh/l month  j/k year  t today  q quit\e[0m\n"
	fi

	IFS= read -rsn1 key
	if [[ $key == $'\e' ]]; then
		read -rsn2 -t 0.01 rest
		case $rest in
			'[D') key=h ;;
			'[C') key=l ;;
			'[A') key=k ;;
			'[B') key=j ;;
			*) key=q ;;
		esac
	fi

	case $key in
		h) ((month--)) ;;
		l) ((month++)) ;;
		k) ((year--)) ;;
		j) ((year++)) ;;
		t)
			month=$(date +%-m)
			year=$(date +%Y)
			;;
		\?) help=$((1 - help)) ;;
		q) exit 0 ;;
	esac

	if ((month < 1)); then
		month=12
		((year--))
	elif ((month > 12)); then
		month=1
		((year++))
	fi
done
