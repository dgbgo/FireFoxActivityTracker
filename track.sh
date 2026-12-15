#!/bin/bash

#program is currently VERY CPU intensive
#$ ctrl c ; $ reset ctrl j not stopping program?
#doesn't appear with $ jobs

my_apps=("discord" "firefox" "Proton Mail Bet")
prohibited_apps=()
limited_apps=()

prohibited_webs=()
limited_webs=()

get_dumps(){
	local -n arg=$1
	for ((i=1; i<$(expr ${#arg[@]}); i++)); do
		local currPID="$(pgrep -o "${arg[i]}")"
		gcore -o "${arg[i]}" $currPID &>/dev/null #may be too slow, replace with /proc ?
		strings "${arg[i]}.$currPID" >> $2
		echo "------${arg[i]} proc EOF------" >> $2
	done
}

calc_times(){
	#should use some kind of tuple to pair times and apps
	#websites will be similar
	#every time calc_times runs, check if open webs/apps are same, add +5s to runtime
	expr 1+5
}

clear_files(){
	>$1
}

main(){
	get_dumps my_apps websitesPre
	sleep 5
	get_dumps my_apps websitesPost
	calc_times
	clear_files websitesPe
	clear_files websitesPost
}

main &
