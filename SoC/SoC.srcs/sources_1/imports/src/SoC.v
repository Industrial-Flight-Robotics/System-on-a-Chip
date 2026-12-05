`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/29/2026 06:10:37 PM
// Design Name: 
// Module Name: SoC
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module SoC (
    input wire CLK100MHZ,
    input wire CPU_RESETN
);

    // Clock enable generator
    reg [4:0] clk_counter;
    wire cpu_ce;

    always @(posedge CLK100MHZ) begin
        if (!CPU_RESETN)
            clk_counter <= 5'd0;
        else if (clk_counter == 5'd24)
            clk_counter <= 5'd0;
        else
            clk_counter <= clk_counter + 5'd1;
    end

    assign cpu_ce = (clk_counter == 5'd24);

    // Z80 address and data buses
    wire [15:0] cpu_addr;
    wire [7:0] cpu_data_in;
    wire [7:0] cpu_data_out;

    // Z80 control signals
    wire cpu_m1_n;
    wire cpu_mreq_n;
    wire cpu_iorq_n;
    wire cpu_rd_n;
    wire cpu_wr_n;
    wire cpu_rfsh_n;
    wire cpu_halt_n;
    wire cpu_busak_n;

    // Temporarily supply NOP instructions
    assign cpu_data_in = 8'h00;

    // Instantiate the VHDL Z80 core
    T80se #(
        .Mode(0),
        .T2Write(1),
        .IOWait(1)
    ) u_cpu (
        .CLK_n   (CLK100MHZ),
        .CLKEN   (cpu_ce),
        .RESET_n (CPU_RESETN),

        .WAIT_n  (1'b1),    
        .INT_n   (1'b1),
        .NMI_n   (1'b1),
        .BUSRQ_n (1'b1),

        .M1_n    (cpu_m1_n),
        .MREQ_n  (cpu_mreq_n),
        .IORQ_n  (cpu_iorq_n),
        .RD_n    (cpu_rd_n),
        .WR_n    (cpu_wr_n),
        .RFSH_n  (cpu_rfsh_n),
        .HALT_n  (cpu_halt_n),
        .BUSAK_n (cpu_busak_n),

        .A       (cpu_addr),
        .DI      (cpu_data_in),
        .DO      (cpu_data_out)
    );

endmodule
