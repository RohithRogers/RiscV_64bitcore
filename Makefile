# ============================
# RISC-V Core Makefile
# ============================

# Simulator
IVERILOG = iverilog
VVP      = vvp

# Output executable
OUT = cpu_sim

# Top module (testbench)
TOP = testbench

# All Verilog source files (explicit list, verilog.txt ignored)
SRCS = \
	testbench.v \
	alu_cntl.v \
	alu.v \
	branch.v \
	control_unit.v \
	data_mem.v \
	EX_MB.v \
	ex_stage.v \
	forwarding_unit.v \
	ID_EX.v \
	id_stage.v \
	IF_ID.v \
	if_stage.v \
	imm_gen.v \
	instr_decode.v \
	instr_mem.v \
	mem_stage.v \
	MEM_WB.v \
	PCplus4.v \
	PC.v \
	regfile.v \
	stall_unit.v \
	top_core.v \
	wb_stage.v 

# Default target
all: run

# Compile
compile:
	$(IVERILOG) -Wall -o $(OUT) $(SRCS)

# Run simulation
run: compile
	$(VVP) $(OUT)

# Clean generated files
clean:
	rm -f $(OUT) *.vcd

.PHONY: all compile run clean
