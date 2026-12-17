#!/bin/bash

cleanup(){
	kill $getPIDs_pid &>/dev/null
	kill $tracker_pid &>/dev/null
}
trap cleanup EXIT

./getPIDs.sh &
getPIDs_pid=$!

./tracker &
tracker_pid=$!

echo 'enter q to quit'
while true; do
	read -n 1 -t 10 key
	echo $key
	if [[ $key == 'q' ]]; then
		echo 'exiting'
		exit
	fi
done
