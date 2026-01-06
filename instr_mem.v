module instruction_mem(
                input [63:0] pc,
                output reg [31:0] instr
);
    reg [31:0] memory [0:16383];
    initial begin
        $readmemh("program.hex", memory);
    end
    always @(*) begin
        instr = memory[pc[63:2]];
    end
endmodule