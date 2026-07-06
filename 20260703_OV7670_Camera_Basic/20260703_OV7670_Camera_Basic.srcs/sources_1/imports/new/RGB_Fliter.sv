`timescale 1ns / 1ps

module RGB_Filter (
    input  logic        r,
    input  logic        g,
    input  logic        b,
    input  logic [11:0] imgdata,
    output logic [11:0] filter_img
);
    logic [3:0] sel_r, sel_g, sel_b;

    assign sel_r = r ? imgdata[11:8] : 0;

    assign sel_g = g ? imgdata[7:4] : 0;

    assign sel_b = b ? imgdata[3:0] : 0;

    assign filter_img = {sel_r, sel_g, sel_b};

endmodule
