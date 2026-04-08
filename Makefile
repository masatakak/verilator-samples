##############################################################################
# Verilator Study Makefile
#
# Targets:
#   make adder    - compile and run the adder testbench
#   make counter  - compile and run the counter testbench (generates counter.vcd)
#   make wave     - open counter.vcd in gtkwave
#   make all      - run both testbenches
#   make clean    - remove generated files
##############################################################################

VERILATOR       = verilator
VERILATOR_FLAGS = --cc --exe --build --trace -Wall -sv

.PHONY: all adder counter wave clean

all: adder counter

# -----------------------------------------------------------------------
# Adder (combinational, no waveform needed)
# -----------------------------------------------------------------------
adder: adder.sv tb_adder.cpp
	$(VERILATOR) $(VERILATOR_FLAGS) \
	    --top-module adder \
	    adder.sv tb_adder.cpp \
	    -o sim_adder
	@echo ""
	@echo "--- Running adder simulation ---"
	./obj_dir/sim_adder

# -----------------------------------------------------------------------
# Counter (sequential, generates VCD waveform)
# -----------------------------------------------------------------------
counter: counter.sv tb_counter.cpp
	$(VERILATOR) $(VERILATOR_FLAGS) \
	    --top-module counter \
	    counter.sv tb_counter.cpp \
	    -o sim_counter
	@echo ""
	@echo "--- Running counter simulation ---"
	./obj_dir/sim_counter

# -----------------------------------------------------------------------
# Open waveform viewer
# -----------------------------------------------------------------------
wave: counter.vcd
	gtkwave counter.vcd &

# -----------------------------------------------------------------------
# Clean
# -----------------------------------------------------------------------
clean:
	rm -rf obj_dir counter.vcd
