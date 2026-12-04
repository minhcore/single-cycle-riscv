#!/bin/csh -f
# script/run_pnr.csh

source script/setup.csh

set LOGFILE = $BUILD/pnr.log

nextpnr-himbaechel -q -l $LOGFILE --json $BUILD/$TOP.json --write $BUILD/pnr.json --device $DEVICE --vopt family=$FAMILY --vopt cst=$CST_FILE --freq 27

if ($status != 0) then
    echo "PNR FAIL" | tee -a $LOGFILE
    exit 1
endif

echo "PNR OK" | tee -a $LOGFILE
