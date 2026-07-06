`timescale 1ns / 1ps

module GrayScale_Filter (
    input  logic [11:0] i_rgb,
    output logic [11:0] o_rgb
);

    logic [11:0] gray;

    assign gray = ((i_rgb[11:8] << 6) + (i_rgb[11:8] << 3) + (i_rgb[11:8] << 2))+
                        ((i_rgb[7:4] << 7) + (i_rgb[7:4] << 4) + (i_rgb[7:4] << 3) + (i_rgb[7:4] << 1))+
                        ((i_rgb[3:0] << 4) + (i_rgb[3:0] << 3) + (i_rgb[3:0]<< 1));
 
    assign o_rgb = {gray[11:8], gray[11:8], gray[11:8]};
endmodule
