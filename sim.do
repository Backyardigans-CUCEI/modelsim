quit -sim
vdel -all -lib work
vlib work

# 1. Módulos comunes y etapas del pipeline
vlog rtl/01_fetch/*.v
vlog rtl/02_decode/*.v
vlog rtl/03_execute/*.v
vlog rtl/04_memory/*.v
vlog rtl/05_writeback/*.v
vlog rtl/comun/*v

vlog rtl/MIPS_Monociclo.v

# 3. Testbenches de módulos y testbench principal
vlog tb/modulos/*.v
vlog tb/MIPS_Monociclo_tb.v
