#!/bin/bash

LOGFILE=log.txt

"C:\Program Files\MATLAB\R2021b\bin\matlab.exe" -nodesktop -nosplash -minimize -wait -logfile "$LOGFILE" -r 'runner_test';
CODE=$?

cat "$LOGFILE"

exit $CODE
