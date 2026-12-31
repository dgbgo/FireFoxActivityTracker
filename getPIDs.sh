#!/bin/bash

#this file gets proc data every 60 seconds
#c program calculates times and displays usage data

my_apps=("discord" "firefox" "Proton Mail Bet")
running_apps=()
export getPIDsRun=1

cleanup(){
	kill $tracker_pid &>/dev/null
}
trap cleanup EXIT

get_info(){
	local -n run=$1
	local -n all=$2
	for ((i=0; i<${#run[@]}/2; i++)); do
		local r=$(( i * 2))
		echo "${run[r]}" >> appInfo
		ps -h -o lstart,etimes -p ${run[r+1]} | cut -b 12-20,27- >> appInfo #record info
	done
}

clear_files(){
	>$@
}

is_running(){
	local -n arg=$1
	for ((i=0; i<${#arg[@]}; i++)); do
		local out="$(pgrep -o "${arg[i]}")"
		if [[ $out == "" ]]; then
			`#echo "${arg[i]} not found"`
		else
			local name=${arg[i]:0:10}
			echo $name
			running_apps+=("$name") #add appname to running list
			running_apps+=($out) #add PID to running list
		fi
	done
}

main(){
	clear_files appInfo #first execution of PID retrieval and tracker
	is_running my_apps #initial list of running procs
	get_info running_apps my_apps #initial times for procs
	export getPIDsRun=0
	./tracker /home/diego/Custom_Apps/FFtracker/FireFoxActivityTracker/appList /home/diego/Custom_Apps/FFtracker/FireFoxActivityTracker/appInfo &
	tracker_pid=$!
	while true; do
		if [[ $getPIDsRun == 1 ]]; then
			is_running my_apps #update running procs list
			get_info running_apps my_apps #update times
			export getPIDsRun=0 #change flag so tracker can run again
		fi
	done
}

main

