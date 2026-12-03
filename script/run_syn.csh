#!/bin/csh -f

source script/setup.csh

set LOGFILE = $BUILD/synthesis.log

yosys -p "read_verilog -sv $SRC/*.sv; synth_gowin -top $TOP -json $BUILD/$TOP.json" >& $LOGFILE

if ($status != 0) then
    echo "SYN FAIL" | tee -a $LOGFILE
    exit 1
endif

echo "SYN OK" | tee -a $LOGFILE
