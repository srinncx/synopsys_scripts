#!/bin/bash

export DESIGN_NAME="half_adder"

csh << EOF
source /home/synopsys/setup_18.csh
dc_shell -f /home/c2user29/labs_vld25030/runner/dc/run_dc.tcl
exit
EOF

csh << EOF
source /home/synopsys/setup_18.csh
tmax -tcl /home/c2user29/labs_vld25030/runner/tmax/run_tmax.tcl
exit
EOF

