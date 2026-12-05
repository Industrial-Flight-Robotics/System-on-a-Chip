`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026 05:35:56 AM
// Design Name: 
// Module Name: SoC_tb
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

module SoC_tb;

    reg CLK100MHZ = 0;
    reg CPU_RESETN = 0;

    // Device Under Test
    SoC dut (
        .CLK100MHZ(CLK100MHZ),
        .CPU_RESETN(CPU_RESETN)
    );

    // Generate 100 MHz system clock
    always #5 CLK100MHZ = ~CLK100MHZ;

    // Test sequence
    initial begin

        CPU_RESETN = 0;

        #100;

        CPU_RESETN = 1;

        #2000;

        $finish;

    end

endmodule