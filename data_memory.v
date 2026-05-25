module data_memory (
    input wire we,
    input wire clk,
    input wire [31:0] addr,
    input wire [31:0] wd,
    output wire [31:0] rd
);
reg [31:0] memory [0:255];
integer i;
initial begin for(i=0;i<256;i=i+1) begin
    memory[i]=32'b0;
end
end
//synchronous write
always @(posedge clk ) begin
    if(we==1'b1) begin
        memory[addr[9:2]]<=wd;
    end
    
end
// read
assign rd=memory[addr[9:2]];
    
endmodule