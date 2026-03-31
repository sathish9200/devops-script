#!/bin/bash

log="monitoring_$(date +%Y%m%d).log"
alert_threshold=1

check_server(){
	local server=$1
	local critical=0
	local error=0
	
	critical=$(grep -c "CRITICAL" $server 2>/dev/null)
	error=$(grep -c "ERROR" $server 2>/dev/null)

	echo "$(date '+%H:%M:%S') - $server: Critical=$critical, Error:$error" | tee -a $log
	
	return $((critical+error))
}

send_alert(){
	local server=$1
	local count=$2
	
	echo "!Alert: $server has $count issue. Check logs now!" | tee -a $log
}

echo "Production Monitoring starts - $date"

critical_server=0
for server in server*.log; do
	if [ -f $server ]; then
		check_server $server
		status=$?

		if [ $status -gt $alert_threshold ]; then
			critical_server=$((critical_server+1))
			send_alert $server $status
		fi
	fi
done

echo "$(date) - Monitoring completed. $critical_server servers need attention." | tee -a $log
echo "Log saved: $log"
