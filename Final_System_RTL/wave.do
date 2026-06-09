onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /SYS_TOP_tb/Ref_clk_tb
add wave -noupdate /SYS_TOP_tb/UART_clk_tb
add wave -noupdate /SYS_TOP_tb/RST_tb
add wave -noupdate /SYS_TOP_tb/RX_IN_tb
add wave -noupdate /SYS_TOP_tb/TX_OUT_tb
add wave -noupdate -radix binary /SYS_TOP_tb/framing_error_tb
add wave -noupdate /SYS_TOP_tb/parity_error_tb
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/ALU_OUT
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/OUT_VALID
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/RX_p_data
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/RX_d_valid
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/Rd_data
add wave -noupdate -expand -group {system control} -radix binary /SYS_TOP_tb/system_top/System_control/RdData_valid
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/ALU_EN
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/ALU_FUN
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/CLK_EN
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/Address
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/WrEN
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/RdEN
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/WrData
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/TX_p_data
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/TX_d_valid
add wave -noupdate -expand -group {system control} -radix binary /SYS_TOP_tb/system_top/System_control/clk_div_en
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/Current_state
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/command
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/RF_Address
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/RF_Data
add wave -noupdate -expand -group {system control} /SYS_TOP_tb/system_top/System_control/TX_data
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5519650176 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 57
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {5882422525 ps}
