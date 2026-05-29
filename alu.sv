module alu (
    input  logic [31:0] A,
    input  logic [31:0] B,
    input  logic [2:0]  alu_sel,
    output logic [31:0] result
);

always_comb begin
    case (alu_sel)

        3'b000: result = A << B[4:0]; // Shift Left Logical

        3'b001: result = A + B;

        3'b010: result = A - B;

        default: result = 32'b0;

    endcase
end

endmodule