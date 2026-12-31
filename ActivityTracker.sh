#!/bin/bash
#this parent program lets me poll user and 
#quit without waiting for tracker or getPIDs to finish

cleanup(){
	kill $getPIDs_pid &>/dev/null
}
trap cleanup EXIT

session_report(){
	>UsageReport
}
./getPIDs.sh &
getPIDs_pid=$!

echo "enter 'q' to quit"
while true; do
	read -n 1 -t 10 key
	if [[ $key == 'q' ]]; then
		echo ''
		echo 'exiting'
		session_report
		exit
	fi
done
