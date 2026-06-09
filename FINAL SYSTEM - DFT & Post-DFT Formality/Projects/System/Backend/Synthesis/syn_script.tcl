
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

##################### Define Working Library Directory ######################
                                                   
define_design_lib work -path ./work

############################# Formality Setup File ##########################
                                                   
set_svf $top_module.svf

################## Design Compiler Library Files #setup ######################

puts "###########################################"
puts "#      #setting Design Libraries          #"
puts "###########################################"

##library path
lappend search_path /home/IC/tsmc_fb_cl013g_sc/aci/sc-m/synopsys
##RTL files paths 
lappend search_path /home/IC/Projects/System/RTL/ALU
lappend search_path /home/IC/Projects/System/RTL/Asyncrhonous_FIFO
lappend search_path /home/IC/Projects/System/RTL/Clock_divider
lappend search_path /home/IC/Projects/System/RTL/Clock_gating
lappend search_path /home/IC/Projects/System/RTL/Data_syncrhonizer
lappend search_path /home/IC/Projects/System/RTL/MUX
lappend search_path /home/IC/Projects/System/RTL/Pulse_generator
lappend search_path /home/IC/Projects/System/RTL/Register_file
lappend search_path /home/IC/Projects/System/RTL/Reset_syncrhonizer
lappend search_path /home/IC/Projects/System/RTL/SYS_TOP
lappend search_path /home/IC/Projects/System/RTL/System_control
lappend search_path /home/IC/Projects/System/RTL/UART_RX
lappend search_path /home/IC/Projects/System/RTL/UART_TX

set SSLIB "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

## Standard Cell libraries 
set target_library [list $SSLIB $TTLIB $FFLIB]

## Standard Cell & Hard Macros libraries 
set link_library [list * $SSLIB $TTLIB $FFLIB]  

######################## Reading RTL Files #################################

puts "###########################################"
puts "#             Reading RTL Files           #"
puts "###########################################"

set file_format verilog
#ALU
analyze -format $file_format ALU.v
analyze -format $file_format ALU_MUX.v
analyze -format $file_format ARITHMATIC_UNIT.V
analyze -format $file_format CMP_UNIT.v
analyze -format $file_format Decoder.v
analyze -format $file_format LOGIC_UNIT.v
analyze -format $file_format SHIFT_UNIT.v
#Asyncrhonous fifo
analyze -format $file_format ASYNC_FIFO.v
analyze -format $file_format BIT_SYNC.v
analyze -format $file_format Comb_logic.v
analyze -format $file_format FIFO_MEMORY.v
analyze -format $file_format FIFO_rptr_rempty.v
analyze -format $file_format FIFO_wprt_wfull.v
#Clock divider mux 
analyze -format $file_format MUX_prescale.v
#clock divider
analyze -format $file_format ClkDiv.v
#Clock gating
analyze -format $file_format CLK_gate.v
#Data syncrhonizer 
analyze -format $file_format DATA_SYNC.v
#Register file
analyze -format $file_format Register_file.v
#Pulse generator
analyze -format $file_format PULSE_GEN.v
#Reset synchronizer 
analyze -format $file_format RST_SYNC.v
#Sytem control 
analyze -format $file_format SYS_CTRL.v
#UART_RX
analyze -format $file_format data_sampling.v
analyze -format $file_format deserializer.v
analyze -format $file_format edge_bit_counter.v
analyze -format $file_format parity_checker.v
analyze -format $file_format start_checker.v
analyze -format $file_format stop_checker.v
analyze -format $file_format UART_RX_FSM.v
analyze -format $file_format UART_RX.v
#UART_TX
analyze -format $file_format mux.v
analyze -format $file_format parity_calc.v
analyze -format $file_format Serializer.v
analyze -format $file_format UART_TX.v
analyze -format $file_format uart_tx_fsm.v
#SYS_TOP
analyze -format $file_format SYS_TOP.v

elaborate -lib WORK SYS_TOP

###################### Defining toplevel ###################################

current_design $top_module

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## Liniking All The Design Parts ########"
puts "###############################################"

link 

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## checking design consistency ##########"
puts "###############################################"

check_design >> reports/check_design.rpt

#################### Define Design Constraints #########################
puts "###############################################"
puts "############ Design Constraints #### ##########"
puts "###############################################"

source -echo ./cons.tcl

###################### Mapping and optimization ########################
puts "###############################################"
puts "########## Mapping & Optimization #############"
puts "###############################################"

compile 

##################### Close Formality Setup file ###########################

set_svf -off

#############################################################################
# Write out files
#############################################################################

write_file -format verilog -hierarchy -output netlists/$top_module.ddc
write_file -format verilog -hierarchy -output netlists/$top_module.v
write_sdf  sdf/$top_module.sdf
write_sdc  -nosplit sdc/$top_module.sdc

####################### reporting ##########################################

report_area -hierarchy > reports/area.rpt
report_power -hierarchy > reports/power.rpt
report_timing -delay_type min -max_paths 100 > reports/hold.rpt
report_timing -delay_type max -max_paths 100 > reports/setup.rpt
report_clock -attributes > reports/clocks.rpt
report_constraint -all_violators -nosplit > reports/constraints.rpt

#gui_start

exit
