# --- Setup Paths ---
set DESIGN_NAME $env(DESIGN_NAME)
set BASE_DIR    "/home/c2user29/labs_vld25030/runner"

set_app_var search_path "$BASE_DIR/lib"
set_app_var target_library "saed90nm_max_htm_hvt_ccs.db"
set_app_var link_library   "saed90nm_max_htm_hvt_ccs.db"

# --- Read & Compile ---
read_verilog "$BASE_DIR/rtl/${DESIGN_NAME}.v"
current_design $DESIGN_NAME
link
compile

# --- Outputs ---
report_area  > "$BASE_DIR/reports/${DESIGN_NAME}_area.rpt"
report_power > "$BASE_DIR/reports/${DESIGN_NAME}_power.rpt"
write -format verilog -hierarchy -output "$BASE_DIR/dc/${DESIGN_NAME}_netlist.v"

exit


