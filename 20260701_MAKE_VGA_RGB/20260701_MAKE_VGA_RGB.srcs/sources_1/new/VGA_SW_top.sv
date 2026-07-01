`timescale 1ns / 1ps

module VGA_SW_top (
    input  logic       clk,
    input  logic       reset,
    output logic       h_sync,
    output logic       v_sync,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    logic       w_de;
    logic [9:0] w_x_pixel;
    logic [9:0] w_y_pixel;

    VGA_Decoder U_VGA_DEC (
        .clk    (clk),
        .reset  (reset),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .de     (w_de),
        .x_pixel(w_x_pixel),
        .y_pixel(w_y_pixel)
    );

    VGA_RGB_SW U_RGB_SW (
        .de        (w_de),
        .x_pixel   (w_x_pixel),
        .y_pixel   (w_y_pixel),
        .port_red  (port_red),
        .port_green(port_green),
        .port_blue (port_blue)
    );

endmodule
