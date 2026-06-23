#!/bin/bash

COUNT=1

while [ $COUNT -le 10 ]
 do
   DATE=$(date +"%H:%M:%S")
   PROC=$(ps -ef | wc -l)
   echo "$DATE $PROC"
   ((COUNT ++))
   #sleep 5
 done

cat /proc/cpuinfo > cpu_info.txt
cat /etc/os-release | grep '^NAME=' | awk -F= '{print $2}' > os_name.txt

COUNT_1=50

while [ $COUNT_1 -le 100 ]
 do
   touch "${COUNT_1}.txt"
   ((COUNT_1 ++))
 done
