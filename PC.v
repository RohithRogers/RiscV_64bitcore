module pc (
    input        clk,
    input        rst,
    input        pc_write_en,
    input  [63:0] pc_next,
    output reg [63:0] pc
); 
    always @(posedge clk) begin
        if(rst) begin
            pc <= 64'b0;
        end
        else begin
            if(pc_write_en) begin
                pc <= pc_next;
            end
            else begin
                pc <= pc;
            end
        end
    end
    
endmodule