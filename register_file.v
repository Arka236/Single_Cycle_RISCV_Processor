module RegisterFile (
   input wire clk,
   input wire we,
   input wire [4:0] rs1,rs2,rd,
   input wire [31:0] wd,
   output wire [31:0] rd1,rd2
);
integer i;

reg [31:0] registers [0:31];

initial begin
   
    for (i =0 ;i<32 ;i=i+1 ) begin
        registers[i]=0;
        
    end

end
assign rd1=(rs1==5'b0)?32'b0:registers[rs1];
assign rd2=(rs2==5'b0)?32'b0:registers[rs2];

always @(posedge clk ) begin
    if(we==1'b1) begin
        registers[rd]<=wd;
    end
    
end


    
endmodule