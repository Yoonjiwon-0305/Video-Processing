`timescale 1ns / 1ps

module VGA_SW_TOP (
    input  logic       sw,
    input  logic [3:0] sw_red,
    input  logic [3:0] sw_green,
    input  logic [3:0] sw_blue,
    input  logic       clk,
    input  logic       reset,
    output logic       h_sync,
    output logic       v_sync,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    logic        de;
    logic [ 9:0] x_pixel;
    logic [ 9:0] y_pixel;
    logic [11:0] w_color_bar;
    logic [11:0] w_sw_color;

    VGA_Decoder U_VGA_DEC (
        .clk    (clk),
        .reset  (reset),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .de     (de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel)
    );

    VGA_RGB_SW U_RGB (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .port_red  (w_color_bar[11:8]),
        .port_green(w_color_bar[7:4]),
        .port_blue (w_color_bar[3:0])
    );

    VGA_RGB_SW_1 U_RGB_SW_1 (
        .sw_red    (sw_red),
        .sw_green  (sw_green),
        .sw_blue   (sw_blue),
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .port_red  (w_sw_color[11:8]),
        .port_green(w_sw_color[7:4]),
        .port_blue (w_sw_color[3:0])
    );


    mux_2x1 U_MUX (
        .sel(sw),
        .x0 (w_color_bar),
        .x1 (w_sw_color),
        .out({port_red, port_green, port_blue})
    );

endmodule
