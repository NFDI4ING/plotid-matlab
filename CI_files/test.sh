#!/bin/bash

LOGFILE=log.txt

matlab -nodesktop -nosplash -minimize -wait -logfile "$LOGFILE" -r 'runner_test';
CODE=$?

cat "$LOGFILE"

exit $CODE
