`timescale 1ns / 1ps

module top_VGA (
    input logic clk,
    input logic reset,
    output logic h_sync,
    output logic v_sync,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    logic       de;
    logic [9:0] x_pixel;
    logic [9:0] y_pixel;

    VGA_Decoder U_VGA_DEC (
        .clk    (clk),
        .reset  (reset),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .de     (de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel)
    );

    ColorBar U_COLORBAR (
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .de        (de),
        .port_red  (port_red),
        .port_green(port_green),
        .port_blue (port_blue)
    );
endmodule
