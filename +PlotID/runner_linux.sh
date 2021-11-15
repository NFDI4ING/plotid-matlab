#!/bin/bash

matlab -nodisplay -nodesktop -r "CI_files/failrunner;exit(ans)"

exitstatus=$?
if [[$exitstatus -eq '0']]
then 
    echo "matlab succeed. Exitstatus: $exitstatus"
    exit $exitstatus
else
    echo "matlab failed. Exitstatus: $exitstatus"
    exit $exitstatus

fi