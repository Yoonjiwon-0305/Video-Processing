`timescale 1ns / 1ps

module VGA_top (
    input  logic [1:0] sw_mode,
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

    logic                       de;
    logic [                9:0] x_pixel;
    logic [                9:0] y_pixel;
    logic [               11:0] w_color_bar;
    logic [               11:0] w_sw_color;
    logic [               11:0] w_qvga_img;
    logic [               11:0] w_upscale_img;

    logic [$clog2(320*240)-1:0] upscale_addr;
    logic [               15:0] upscale_imgPxlData;
    logic [$clog2(320*240)-1:0] qvga_addr;
    logic [               15:0] qvga_imgPxlData;

    logic [$clog2(320*240)-1:0] addr;
    logic [               15:0] imgPxlData;
    VGA_Decoder U_VGA_DEC (
        .clk    (clk),
        .reset  (reset),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .de     (de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel)
    );

    IMG_ROM_READER U_IMG_READER (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .addr      (qvga_addr),
        .imgPxlData(qvga_imgPxlData),
        .port_red  (w_qvga_img[11:8]),
        .port_green(w_qvga_img[7:4]),
        .port_blue (w_qvga_img[3:0])
    );

    VGA_UPSCALIMG U_UPSCALE (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .addr      (upscale_addr),
        .imgPxlData(upscale_imgPxlData),
        .port_red  (w_upscale_img[11:8]),
        .port_green(w_upscale_img[7:4]),
        .port_blue (w_upscale_img[3:0])
    );

    mux_2x1 #(
        .PORT_WIDHT($clog2(320 * 240))
    ) U_MUX_IMGDATA (
        .sel(sw_mode[0]),
        .x0 (qvga_addr),
        .x1 (upscale_addr),
        .y  (addr)
    );


    IMG_ROM U_IMG_ROM (
        .addr(addr),
        .data(imgPxlData)
    );

    demux_2x1#(
        .PORT_WIDHT(16)
    ) U_DEUX_IMGDATA(
        .sel(sw_mode[0]),
        .y(imgPxlData),
        .x0(qvga_imgPxlData),
        .x1(upscale_imgPxlData)

    );

    VGA_ColorBar U_RGB_COLORBAR (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .port_red  (w_color_bar[11:8]),
        .port_green(w_color_bar[7:4]),
        .port_blue (w_color_bar[3:0])
    );

    VGA_RGB_SWITCH U_RGB_SW (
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

    mux_4x1 U_MUX_4X1 (
        .sel(sw_mode),
        .x0 (w_sw_color),
        .x1 (w_color_bar),
        .x2 (w_qvga_img),
        .x3 (w_upscale_img),
        .y  ({port_red, port_green, port_blue})
    );

endmodule

module mux_4x1 (
    input  logic [ 1:0] sel,
    input  logic [11:0] x0,
    input  logic [11:0] x1,
    input  logic [11:0] x2,
    input  logic [11:0] x3,
    output logic [11:0] y
);
    always_comb begin
        case (sel)
            2'b00:   y = x0;
            2'b01:   y = x1;
            2'b10:   y = x2;
            2'b11:   y = x3;
            default: y = x0;
        endcase
    end
endmodule

module mux_2x1 #(
    parameter PORT_WIDHT = 12
) (
    input  logic                  sel,
    input  logic [PORT_WIDHT-1:0] x0,
    input  logic [PORT_WIDHT-1:0] x1,
    output logic [PORT_WIDHT-1:0] y
);
    assign y = sel ? x1 : x0;
endmodule

module demux_2x1 #(
    parameter PORT_WIDHT = 12
) (
    input  logic                  sel,
    input  logic [PORT_WIDHT-1:0] y,
    output logic [PORT_WIDHT-1:0] x0,
    output logic [PORT_WIDHT-1:0] x1

);
    always_comb begin
        case (sel)
            1'b0: begin
                x0 = y;
                x1 = 0;
            end
            1'b1: begin
                x0 = 0;
                x1 = y;
            end
            default: begin
                x0 = 0;
                x1 = 0;
            end
        endcase
    end
endmodule


