// Simple synchronous up-counter with active-low reset and enable
// Good second example: introduces clocked (sequential) logic
module counter #(
    parameter WIDTH = 8
) (
    input  logic             clk,
    input  logic             rst_n,  // active-low synchronous reset
    input  logic             en,     // count enable
    output logic [WIDTH-1:0] count
);

    always_ff @(posedge clk) begin
        if (!rst_n)
            count <= '0;
        else if (en)
            count <= count + 1'b1;
    end

endmodule
