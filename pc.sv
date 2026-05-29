module program_counter (
    input  logic        clk,
    input  logic        reset,
    input  logic        pc_enable,   // New feature: enable signal
    input  logic [31:0] next_pc,
    output logic [31:0] pc
);

always_ff @(posedge clk) begin
    if (reset)
        pc <= 32'b0;
    else if (pc_enable)
        pc <= next_pc;
    else
        pc <= pc; // Hold current value
end

endmodule