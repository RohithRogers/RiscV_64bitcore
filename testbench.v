`timescale 1ns/1ps

module tb_core_debug;

    reg clk;
    reg reset;

    core dut (
        .clk   (clk),
        .reset (reset)
    );

    // Clock: 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset
    initial begin
        reset = 1;
        #20;
        reset = 0;
    end

    initial begin
        $dumpfile("forward_debug.vcd");

        // Dump everything (safe for now)
        $dumpvars(0, tb_core_debug);

        // Run ~20 cycles
        #300;

        $display("FINAL REG VALUES:");
        $display("x1 = %0d", dut.u_id.regfile.regfile[1]);
        $display("x2 = %0d", dut.u_id.regfile.regfile[2]);
        $display("x3 = %0d", dut.u_id.regfile.regfile[3]);
        $display("x4 = %0d", dut.u_id.regfile.regfile[4]);
        $display("x5 = %0d", dut.u_id.regfile.regfile[5]);
        $display("x6 = %0d", dut.u_id.regfile.regfile[6]);
        $display("x7 = %0d", dut.u_id.regfile.regfile[7]);
        $display("x8 = %0d", dut.u_id.regfile.regfile[8]);
	$display("x9 = %0d", dut.u_id.regfile.regfile[9]);
	$display("x10 = %0d", dut.u_id.regfile.regfile[10]);
	$display("x11 = %0d", dut.u_id.regfile.regfile[11]);
	$display("x12 = %0d", dut.u_id.regfile.regfile[12]);
	$display("x13 = %0d", dut.u_id.regfile.regfile[13]);
	$display("x14 = %0d", dut.u_id.regfile.regfile[14]);
	
        $finish;
    end

endmodule

