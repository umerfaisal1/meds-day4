module program_counter (

    input  logic  clk,
    input  logic  reset,
    input  logic  pc_enable,   // New feature: enable signal
    output logic [31:0] pc
);

always_ff @(posedge clk) begin
    if (reset)
        pc <= 32'b0;

    else if (pc_enable)
        pc <= pc+4;
    else
        pc <= pc; // Hold current value


end

endmodule