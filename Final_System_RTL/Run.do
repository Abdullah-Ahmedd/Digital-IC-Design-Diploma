vlib work

vlog ../ALU/*.v
vlog ../Asyncrhonous_FIFO/*.v
vlog ../Clock_divider/*.v
vlog ../Clock_gating/*.v
vlog ../Data_syncrhonizer/*.v
vlog ../MUX/*.v
vlog ../Pulse_generator/*.v
vlog ../Register_file/*.v
vlog ../Reset_syncrhonizer/*.v
vlog ../SYS_TOP/*.v
vlog ../System_control/*.v
vlog ../UART_RX/*.v
vlog ../UART_TX/*.v

vsim -voptargs=+acc work.SYS_TOP_tb
do wave.do
run -all