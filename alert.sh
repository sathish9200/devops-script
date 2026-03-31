#!/bin/bash

log_file="app.log"

echo "---Error log starts---"
CRITICAL_COUNT=$(grep -c "CRITICAL" $log_file)
ERROR_COUNT=$(grep -c "ERROR" $log_file)

#if grep -q "CRITICAL" $log_file; then
#	echo "Critical alert found. Please check immediately"
#elif grep -q "ERROR" $log_file; then
#	echo "Error Alert detected. Please check."
#else
#	echo "All good. No critical alert found."
#fi

echo "Found $CRITICAL_COUNT critical, $ERROR_COUNT error."

if [ $CRITICAL_COUNT -gt 0 ]; then
	echo "Critical alert: $CRITICAL_COUNT found."
elif [ $ERROR_COUNT -gt 0 ]; then
	echo "Error alert: $ERROR_COUNT found."
else
	echo "All good."
fi
