#!/bin/bash

time=$(date +'%Y%m%d_%H%M%S')
log_file="/Users/sathishramesh/devops-learning/log_summary_$time.log"
file_dir="/Users/sathishramesh/devops-learning"

total_file=0
total_error=0
total_info=0
total_critical=0

check_server(){
	local file=$1

	if [ -f $file ]; then
		error_count=$(grep -c "ERROR" $file 2>/dev/null)
		info_count=$(grep -c "INFO" $file 2>/dev/null)
		critical_count=$(grep -c "CRITICAL" $file 2>/dev/null)

		echo "File:$file | ERROR=$error_count | INFO=$info_count | CRITICAL=$critical_count" | tee -a $log_file
	fi
		
	total_error=$((total_error+error_count))
	total_info=$((total_info+info_count))
	total_critical=$((total_critical+critical_count))
}

for file in $file_dir/server*.log; do
	check_server $file
	total_file=$((total_file+1))

done

echo "Total files analyzed: $total_file"
echo "Total Error : $total_error"
echo "Total Info : $total_info"
echo "Total Critical : $total_critical"
