`timescale 1ns / 1ps

module project1_tb;

parameter w = 4;

reg  [w-1:0] a, b;
reg  [2:0] sel;

wire [w-1:0] out_alu;
wire carry, zero, negative, overflow;

// DUT
project1 #(w) uut (
    .a(a),
    .b(b),
    .sel(sel),
    .out_alu(out_alu),
    .carry(carry),
    .zero(zero),
    .negative(negative),
    .overflow(overflow)
);

initial begin
    a=4'd5; b=4'd6; sel=3'b000; #20;
    sel=3'b001; #20;
    sel=3'b010; #20;
    a=4'd3; b=4'd2; sel=3'b011; #20;
    a=4'd6; b=4'd3; sel=3'b100; #20;
    a=4'd3; b=4'd1; sel=3'b101; #20;
    a=4'd6; b=4'd1; sel=3'b110; #20;
    a=4'd2; b=4'd6; sel=3'b111; #20;
    // Carry test
    a = 4'd15; b = 4'd1; sel = 3'b011; #20;
    
    // Zero test
    a = 4'd5; b = 4'd5; sel = 3'b100; #20;
    
    // Negative test
    a = 4'd2; b = 4'd5; sel = 3'b100; #20;
    
    // Overflow test
    a = 4'd7; b = 4'd2; sel = 3'b011; #20;

    $finish;

end

initial begin
$monitor("T=%0t  Sel=%b  A=%b B=%b  Out=%b  C=%b Z=%b N=%b V=%b",
          $time, sel, a, b, out_alu, carry, zero, negative, overflow);
end          

endmodule
      
      
          

