`timescale 1ns / 1ps

module project1#(
    parameter w = 4
    )(
    input [w-1:0]a,
    input [w-1:0]b,
    input [2:0]sel,
    
    output reg [w-1:0]out_alu,
    output reg zero,
    output reg carry,
    output reg negative,
    output reg overflow
    );
    
    always @ (*) begin
    out_alu = 0;
    carry = 0;
    overflow = 0;
    
    case(sel)
       3'b000 : out_alu =  a & b;
       3'b001 : out_alu =  a | b;
       3'b010 : out_alu =  a ^ b;
       3'b011 : begin
         {carry,out_alu} = a+b;
         overflow = ((a[w-1]^b[w-1]))&(out_alu[w-1]^a[w-1]);
       end  
       3'b100 : begin
            {carry,out_alu} = a-b;
            overflow = ((a[w-1]^b[w-1]))&(out_alu[w-1]^a[w-1]);
       end  
       3'b101 : out_alu =  a << b;
       3'b110 : out_alu = a >> b;
       3'b111 : out_alu = (a < b)?1:0;
       default : out_alu = 0; 
     endcase
      zero = (out_alu == 0);
      negative = out_alu[w-1];
     end   
endmodule
