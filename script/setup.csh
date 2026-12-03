#!/bin/csh -f

setenv PRJ_ROOT `pwd`
setenv SRC      $PRJ_ROOT/src
setenv SIM      $PRJ_ROOT/sim
setenv CST_DIR  $PRJ_ROOT/cst
setenv SCRIPT   $PRJ_ROOT/script
setenv BUILD    $PRJ_ROOT/build

setenv TOOLS    $HOME/tools/oss-cad-suite
set path = ($TOOLS/bin $path)

setenv BOARD    tangnano9k
setenv FAMILY   GW1N-9C
setenv DEVICE   GW1NR-LV9QN88PC6/I5
setenv CST_FILE $CST_DIR/tangnano9k.cst

setenv TOP      single_cycle_riscv
setenv TB_TOP   tb_$TOP

mkdir -p $BUILD
