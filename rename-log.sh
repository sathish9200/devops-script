#!/bin/bash

log_dir="/Users/sathishramesh/devops-learning/backup/backup_2026-03-30"

for file in $log_dir/*.log; do
	if [ -f $file ]; then
		filename=$(basename $file)
		timestamp=$(date +'%Y-%m-%d')
		newfilename="$log_dir/PROD_$timestamp_$filename"
		mv $file $newfilename
		echo "Renamed : $file ==> $newfilename"
	fi
	echo "File name has been updated."
done
