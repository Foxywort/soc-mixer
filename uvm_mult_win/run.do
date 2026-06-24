# run.do - QuestaSim Windows 仿真脚本（含覆盖率报告）

quit -sim

if {[file exists work]} {
    vdel -all -lib work
}
file delete -force covhtmlreport cov.ucdb

vlib work
vmap work work

# 编译RTL（+cover 开启代码覆盖率：语句s 分支b 条件c 表达式e 翻转f）
vlog +cover=sbcef rtl/multiplier_16x16.v

# 编译TB
vlog -sv +incdir+tb tb/tb_top.sv

# 启动仿真（-coverage 开启覆盖率收集）
vsim -voptargs="+acc" -coverage tb_top +UVM_VERBOSITY=UVM_LOW

# 添加波形
add wave sim:/tb_top/u_dut/clk
add wave -radix hex sim:/tb_top/u_dut/op_a
add wave -radix hex sim:/tb_top/u_dut/op_b
add wave -radix hex sim:/tb_top/u_dut/multi_out

run -all

# 保存覆盖率数据库
coverage save cov.ucdb

# Transcript窗口打印文本报告
coverage report
coverage report -detail

# 生成HTML网页报告（打开 covhtmlreport/index.html 查看）
vcover report -html -output covhtmlreport cov.ucdb