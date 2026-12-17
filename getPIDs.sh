#!/bin/bash

#this file gets proc data every 60 seconds
#c file calculates times and displays usage data

my_apps=("discord" "" "" "firefox" "" "" "Proton Mail Bet" "" "") #2i is elapsed time, 3i is start
running_apps=()

get_info(){
	local -n run=$1
	local -n all=$2
	for ((i=0; i<${#run[@]}/2; i++)); do
		local a=$((i * 3)) 
		local r=$(( i * 2))
		echo "${run[r]}" >> appInfo
		ps -h -o lstart,etime -p ${run[r+1]} | cut -b 12-20,27- >> appInfo
	done
}

clear_files(){
	>$@
}

is_running(){
	running_apps=()
	local -n arg=$1
	for ((i=0; i<${#arg[@]}; i+=3)); do
		local out="$(pgrep -o "${arg[i]}")"
		if [[ $out == "" ]]; then
			echo "${arg[i]} not found"
		else
			running_apps+=("${arg[i]}")
			running_apps+=($out)
		fi
	done
}

main(){
	clear_files appInfo
	is_running my_apps
	get_info running_apps my_apps
}

while [ true ]; do
	main
	ps -f -p $$
	sleep 5
done
