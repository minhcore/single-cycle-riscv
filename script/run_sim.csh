#!/bin/csh -f
# script/run_sim.csh

source script/setup.csh

set LOGFILE = $BUILD/sim.log

iverilog -g2012 -s $TB_TOP -o $BUILD/sim.vvp $SRC/*.sv $SIM/*.sv >& $LOGFILE

if ($status != 0) then
    echo "COMPILE FAIL" | tee -a $LOGFILE
    exit 1
endif

vvp $BUILD/sim.vvp >>& $LOGFILE

if ($status != 0) then
    echo "SIM FAIL" | tee -a $LOGFILE
    exit 1
endif

echo "SIM OK" | tee -a $LOGFILE
