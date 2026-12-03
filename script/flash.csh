#!/bin/csh -f
# script/run_flash.csh

source script/setup.csh

set LOGFILE = $BUILD/pack.log

gowin_pack -d $FAMILY -o $BUILD/$TOP.fs $BUILD/pnr.json >& $LOGFILE

if ($status != 0) then
    echo "PACK FAIL" | tee -a $LOGFILE
    exit 1
endif

echo "PACK OK" | tee -a $LOGFILE

sudo $TOOLS/bin/openFPGALoader -b $BOARD $BUILD/$TOP.fs

if ($status != 0) then
    echo "FLASH FAIL"
    exit 1
endif

echo "FLASH OK"
