`timescale 1ns/1ps
module addr_decode (
    input  wire        clk,
    input  wire        rst_n,        // active-low reset (optional but recommended)

    // Address per phase
    input  wire [13:0] address_P0,
    input  wire [13:0] address_P1,
    input  wire [13:0] address_P2,
    input  wire [13:0] address_P3,

    // CS per phase
    input  wire        cs_P0,
    input  wire        cs_P1,
    input  wire        cs_P2,
    input  wire        cs_P3,

    // Registered outputs (1-cycle delayed)
    output reg  [55:0] addr_out,
    output reg  [3:0]  cs_out
);

    // TODO: Implement multi-phase address decode logic
    // See docs/Specification.md for details
    
    // Internal signal declarations needed:
    // - Processed addresses for each phase
    // - CS phase tracking
    // - Inversion logic based on CS conditions
    
    // Register outputs → available next clock cycle
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            addr_out <= 56'b0;
            cs_out   <= 4'b0;
        end else begin
            // TODO: Implement address processing and concatenation
            // TODO: Implement CS phase tracking and inversion logic
            addr_out <= 56'b0;
            cs_out   <= 4'b0;
        end
    end

endmodule
