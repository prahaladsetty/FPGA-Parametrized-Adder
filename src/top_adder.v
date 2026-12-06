`timescale 1ns / 1ps

module top_adder (
    input  wire [3:0] sw,      
    input  wire [3:0] btn,     
    input  wire       cin_sw,  
    output wire [3:0] led,     
    output wire       cout_led 
);

    adder #(
        .WIDTH(4)
    ) u_adder_4bit (
        .a    (sw),
        .b    (btn),
        .cin  (cin_sw),
        .sum  (led),
        .cout (cout_led)
    );

endmodule
