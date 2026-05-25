module program_counter (
    input clk,
    input reset,
    input wire [31:0]pcnext,
    output reg [31:0]pc

);
always @(posedge clk or posedge reset) begin
    if(reset==1'b1) begin
        pc<=32'b0;
    end
    else begin
    pc<=pcnext;   
    end
    
    
end
    
endmodule