#!/usr/bin/env bash
set -e
iverilog -g2012 -o third.out controller_logic.v controller_logic_tb.v
vvp third.out | tee third.txt
gtkwave wave.vcd
