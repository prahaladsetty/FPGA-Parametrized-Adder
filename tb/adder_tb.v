`timescale 1ns / 1ps

module adder_tb;

    localparam WIDTH = 8;

    reg  [WIDTH-1:0] a;
    reg  [WIDTH-1:0] b;
    reg              cin;
    wire [WIDTH-1:0] sum;
    wire             cout;

    adder #(
        .WIDTH(WIDTH)
    ) dut (
        .a   (a),
        .b   (b),
        .cin (cin),
        .sum (sum),
        .cout(cout)
    );

    integer i;
    reg [WIDTH:0] expected;

    initial begin
        $dumpfile("adder_tb.vcd");
        $dumpvars(0, adder_tb);

        a = 8'd0;   b = 8'd0;   cin = 1'b0; #10; check();
        a = 8'd255; b = 8'd1;   cin = 1'b0; #10; check(); 
        a = 8'd255; b = 8'd255; cin = 1'b1; #10; check(); 

        for (i = 0; i < 50; i = i + 1) begin
            a   = $random;
            b   = $random;
            cin = $random % 2;
            #10;
            check();
        end

        $display("ALL TESTS PASSED!");
        $finish;
    end

    task check;
        begin
            expected = a + b + cin;
            if ({cout, sum} !== expected) begin
                $display("FAIL: a=%0d b=%0d cin=%b | got={%b,%0d} expected={%b,%0d}",
                         a, b, cin, cout, sum, expected[WIDTH], expected[WIDTH-1:0]);
                $fatal(1);
            end
        end
    endtask

endmodule
