#!/bin/bash

#LOGFILE=log.txt

#"C:\Program Files\MATLAB\R2021b\bin\matlab.exe" -nodesktop -nosplash -nodesktop -logfile "$LOGFILE" -r "runner_test;exit(ans);"
"C:\Program Files\MATLAB\R2021b\bin\matlab.exe" -nodesktop -nosplash -nodesktop -r "runner_test;exit(ans);"

exitstatus=$?

# cat $LOGFILE

if [[ $exitstatus -eq '0' ]]
then 
    echo "matlab succed. Exit status: $exitstatus"
    exit $exitstatus
else
    echo "matlab failed. Exit status: $exitstatus"
    exit $exitstatus
fi

