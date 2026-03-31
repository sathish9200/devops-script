#!/bin/bash
echo "Start multi server monitoring..."

for log in server*.log; do
	echo "checking $log..."
	CRITICAL_COUNT=$(grep -c "CRITICAL" $log)
	ERROR_COUNT=$(grep -c "ERROR" $log)

	if [ $CRITICAL_COUNT -gt 0 ]; then
		echo "Crisis in $log: $CRITICAL_COUNT critical!"
	elif [ $ERROR_COUNT -gt 0 ]; then
		echo "Warning in $log: $ERROR_COUNT error!"
	else
		echo "$log looks GOOD!"
	fi
done
echo "--Monitoring completed---"
