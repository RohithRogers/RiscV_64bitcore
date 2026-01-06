
module registers (
    input        clk,
    input        rst,
    input        we,
    input [4:0]  rs1,
    input [4:0]  rs2,
    input [4:0]  rd,
    input [63:0] rd_data,
    output [63:0] rs1_data,
    output [63:0] rs2_data
);
    reg [63:0] regfile [0:31];

    // Combinational read
    assign rs1_data = (rs1 == 5'd0) ? 64'd0 : regfile[rs1];
    assign rs2_data = (rs2 == 5'd0) ? 64'd0 : regfile[rs2];
    
    integer j;
    // Synchronous write (x0 protected)
    always @(posedge clk) begin
    if (rst) begin
        for (j = 0; j < 32; j = j + 1)
            regfile[j] <= 64'd0;
        end
        else if (we && rd != 5'd0) begin
            regfile[rd] <= rd_data;
        end
    end


    // Simulation init
    integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1)
            regfile[i] = 64'd0;
    end
endmodule
