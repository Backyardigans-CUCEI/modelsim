quit -sim
vdel -all -lib work
vlib work

# 1. Módulos comunes y etapas del pipeline
vlog rtl/01_fetch/*.v
vlog rtl/02_decode/*.v
vlog rtl/03_execute/*.v
vlog rtl/04_memory/*.v

# 3. Testbenches de módulos y testbench principal
vlog tb/modulos/*.v

add wave -r /*
run -all
