
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

######################### Files search paths ###########################

##RTL files paths 
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/ALU
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Asyncrhonous_FIFO
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Clock_divider
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Clock_gating
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Data_syncrhonizer
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/MUX
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Pulse_generator
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Register_file
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/Reset_syncrhonizer
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/SYS_TOP
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/System_control
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/UART_RX
lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/UART_TX

lappend search_path /home/IC/Projects/System/Backend/DFT/RTL/DFT_MUX

######################### Formality Setup File ###########################

set synopsys_auto_setup true

set_svf "/home/IC/Projects/System/Backend/DFT/SYS_TOP.svf"


set SSLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "/home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

######################### Reference Container ############################

## Read Reference technology libraries

read_db -container Ref [list $SSLIB $TTLIB $FFLIB]

## Read Reference Design Files


##ALU 
read_verilog -container Ref "ALU.v"
read_verilog -container Ref "ALU_MUX.v"
read_verilog -container Ref "ARITHMATIC_UNIT.V"
read_verilog -container Ref "CMP_UNIT.v"
read_verilog -container Ref "Decoder.v"
read_verilog -container Ref "LOGIC_UNIT.v"
read_verilog -container Ref "SHIFT_UNIT.v"
##Asynchronous fifo 
read_verilog -container Ref "ASYNC_FIFO.v"
read_verilog -container Ref "BIT_SYNC.v"
read_verilog -container Ref "Comb_logic.v"
read_verilog -container Ref "FIFO_MEMORY.v"
read_verilog -container Ref "FIFO_rptr_rempty.v"
read_verilog -container Ref "FIFO_wprt_wfull.v"
##Clock divider
read_verilog -container Ref "ClkDiv.v"
##Clock gating
read_verilog -container Ref "CLK_gate.v"
##Data syncrhonizer
read_verilog -container Ref "DATA_SYNC.v"
##Clock divider mux
read_verilog -container Ref "MUX_prescale.v"
##Pulse generator
read_verilog -container Ref "PULSE_GEN.v"
##Register file 
read_verilog -container Ref "Register_file.v"
##Reset syncrhonizer
read_verilog -container Ref "RST_SYNC.v"
##System control 
read_verilog -container Ref "SYS_CTRL.v"
##System top
read_verilog -container Ref "SYS_TOP.v"
##UART RX
read_verilog -container Ref "data_sampling.v"
read_verilog -container Ref "deserializer.v"
read_verilog -container Ref "edge_bit_counter.v"
read_verilog -container Ref "parity_checker.v"
read_verilog -container Ref "start_checker.v"
read_verilog -container Ref "stop_checker.v"
read_verilog -container Ref "UART_RX.v"
read_verilog -container Ref "UART_RX_FSM.v"
read_verilog -container Ref "UART_RX_MUX.v"
##UART TX
read_verilog -container Ref "mux.v"
read_verilog -container Ref "parity_calc.v"
read_verilog -container Ref "Serializer.v"
read_verilog -container Ref "UART_TX.v"
read_verilog -container Ref "uart_tx_fsm.v"

##DFT MUX
read_verilog -container Ref "mux2X1.v"

## set the top Reference Design
set_reference_design SYS_TOP
set_top SYS_TOP
 
######################## Implementation Container #########################

## Read Implementation technology libraries

read_db -container Imp [list $SSLIB $TTLIB $FFLIB]

## Read Implementation Design Files

read_verilog -container Imp -netlist "/home/IC/Projects/System/Backend/DFT/netlists/SYS_TOP.v"
 
## set the top Implementation Design
set_implementation_design SYS_TOP
set_top SYS_TOP

############################### Don't verify #################################

# do not verify scan in & scan out ports as a compare point as it is existed only after synthesis and not existed in the RTL

#scan in
set_dont_verify_points -type port Ref:/WORK/*/SI*
set_dont_verify_points -type port Imp:/WORK/*/SI*
#scan_out
set_dont_verify_points -type port Ref:/WORK/*/SO*
set_dont_verify_points -type port Imp:/WORK/*/SO*

############################### constants #####################################

# all atpg enable(test_mode, scan_enable) are zero during formal compare

#test_mode
set_constant -type port Ref:/WORK/*/test_mode 0
set_constant -type port Imp:/WORK/*/test_mode 0
#scan_enable
set_constant -type port Ref:/WORK/*/SE 0
set_constant -type port Imp:/WORK/*/SE 0


########################### matching Compare points ##########################

match

################################# verify #####################################

set successful [verify]
if {!$successful} {
diagnose
analyze_points -failing
}

report_passing_points > "reports/passing_points.rpt"
report_failing_points > "reports/failing_points.rpt"
report_aborted_points > "reports/aborted_points.rpt"
report_unverified_points > "reports/unverified_points.rpt"


start_gui
