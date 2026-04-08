// Simple combinational adder
// Good first example: purely combinational, no clock needed
module adder #(
    parameter WIDTH = 8
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic [WIDTH:0]   sum,   // WIDTH+1 bits to hold carry
    output logic             carry
);
    assign {carry, sum[WIDTH-1:0]} = a + b;
    assign sum[WIDTH] = carry;

endmodule
