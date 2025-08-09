`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/09/2025 04:33:02 PM
// Design Name: 
// Module Name: tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb
#(
parameter WIDTH = 16
)
();
reg rst_n ; 
reg clk; 
wire [WIDTH-1:0] sineWave ; 
    
initial begin 
rst_n = 1'b1 ; 
#30
rst_n = 1'b0; 
end  


initial begin 
clk = 1'b0 ; 
forever #5
clk = ~clk ;  
end  
    
    
    
SineLUTBase DUT (
.Clk(clk), 
.Rst(rst_n), 
.Sine(sineWave)
);
endmodule
