set DESIGN_NAME $env(DESIGN_NAME)
set BASE_DIR    "/home/c2user29/labs_vld25030/runner"

read_netlist "$BASE_DIR/tmax_lib/my_lib.v"
read_netlist "$BASE_DIR/dc/${DESIGN_NAME}_netlist.v"

run_build_model $DESIGN_NAME
run_drc
set_faults -model stuck
add_faults -all
run_atpg -auto

report_summaries > "$BASE_DIR/reports/${DESIGN_NAME}_atpg_summary.rpt"
report_faults -all -collapsed > "$BASE_DIR/reports/${DESIGN_NAME}_faults.rpt"

exit

