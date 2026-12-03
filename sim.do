quit -sim
#para que borre lo que tenia work de otras compilaciones antes
if {[file exists work]} {
    vdel -all -lib work
}
vlib work

# 1. Modulo base y las 5 etapas
vlog rtl/mux2.v
vlog rtl/fetch/*.v
vlog rtl/decode/*.v
vlog rtl/execute/*.v
vlog rtl/memory/*.v
vlog rtl/writeback/*.v

# 2. Modulo principal (Top-Level)
vlog rtl/mips_monociclo.v

# 3. Testbenches unitarios y testbench completo
vlog tb/modulos/*.v
vlog tb/tb_mips_monociclo.v
