`timescale 1ns / 1ps

module top_VGA (
    input  logic       clk,
    input  logic       reset,
    input  logic       sw_mode,
    // input  logic [3:0] sw_red,
    // input  logic [3:0] sw_green,
    // input  logic [3:0] sw_blue,
    input  logic       sw_gray,
    //OV7670 side
    input  logic       xclk,
    input  logic       pclk,
    input  logic       href,
    input  logic       vsync,
    input  logic [7:0] pdata,
    // VGA side
    output logic       h_sync,
    output logic       v_sync,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    logic [9:0] x_pixel;
    logic [9:0] y_pixel;
    logic       de;
    logic [11:0] w_sw_color, w_color_bar;

    logic [$clog2(320*240)-1:0] addr;
    logic [               15:0] imgPxlData;

    logic [$clog2(320*240)-1:0] qvga_addr;
    logic [               15:0] qvga_imgPxlData;
    logic [               11:0] qvga_port_rgb;

    logic [$clog2(320*240)-1:0] upscale_addr;
    logic [               15:0] upscale_imgPxlData;
    logic [               11:0] upscale_port_rgb;

    logic [               11:0] sel_imgdata;
    logic [               11:0] gray_imgdata;

    logic clk_100M, clk_25M;
    assign xclk = clk_25M;

    clk_wiz_0 instance_name (
        // Clock out ports
        .clk_out1(clk_100M),  // output clk_100M
        .clk_out2(clk_25M),   // output clk_25M
        // Status and control signals
        .reset   (reset),     // input reset
        // Clock in ports
        .clk_in1 (clk)
    );

    VGA_Decoder U_VGA_Decoder (
        .clk    (clk_25M),
        .reset  (reset),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .de     (de)
    );

    ImgRomReader U_ImgRomReader (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .addr      (qvga_addr),
        .imgPxlData(qvga_imgPxlData),
        .port_red  (qvga_port_rgb[11:8]),
        .port_green(qvga_port_rgb[7:4]),
        .port_blue (qvga_port_rgb[3:0])
    );

    frameBuffer U_FRAMEBUFFER (
        // write side
        .wclk (pclk),
        .we   (we),
        .wAddr(wAddr),
        .wData(wData),
        // read side
        .rAddr(qvga_addr),
        .rData(qvga_imgPxlData)
    );

    OV7670_MemController U_OV7670 (
        .pclk (pclk),
        .reset(reset),
        .href (href),
        .vsync(vsync),
        .pdata(pdata),
        .we   (we),
        .wAddr(wAddr),
        .wData(wData)
    );


    // UpScaleImges U_UPSCALEIMAGE (
    //     .de        (de),
    //     .x_pixel   (x_pixel),
    //     .y_pixel   (y_pixel),
    //     .addr      (upscale_addr),
    //     .imgPxlData(upscale_imgPxlData),
    //     .port_red  (upscale_port_rgb[11:8]),
    //     .port_green(upscale_port_rgb[7:4]),
    //     .port_blue (upscale_port_rgb[3:0])
    // );

    // mux_2x1 #(
    //     .PORT_WIDHT($clog2(320 * 240))
    // ) U_MUX_2X (
    //     .sel(sw_mode),
    //     .x0 (qvga_addr),
    //     .x1 (upscale_addr),
    //     .y  (addr)
    // );

    // demux_2x1 #(
    //     .PORT_WIDHT(16)
    // ) U_DEMUX_2X1 (
    //     .sel(sw_mode),
    //     .y  (imgPxlData),
    //     .x0 (qvga_imgPxlData),
    //     .x1 (upscale_imgPxlData)

    // );

    // ImgROM U_ImgROM (
    //     .addr(addr),
    //     .data(imgPxlData)
    // );

    // ColorBar U_ColorBar (
    //     .x_pixel   (x_pixel),
    //     .y_pixel   (y_pixel),
    //     .de        (de),
    //     .port_red  (w_color_bar[11:8]),
    //     .port_green(w_color_bar[7:4]),
    //     .port_blue (w_color_bar[3:0])
    // );

    // VGA_RGB_SW U_VGA_RGB_SW (
    //     .sw_red    (sw_red),
    //     .sw_green  (sw_green),
    //     .sw_blue   (sw_blue),
    //     .de        (de),
    //     .x_pixel   (x_pixel),
    //     .y_pixel   (y_pixel),
    //     .port_red  (w_sw_color[11:8]),
    //     .port_green(w_sw_color[7:4]),
    //     .port_blue (w_sw_color[3:0])
    // );

    // mux_2x1 #(
    //     .PORT_WIDHT(12)
    // ) U_MUX_RGB (
    //     .sel(sw_mode),
    //     .x0 (qvga_port_rgb),
    //     .x1 (upscale_port_rgb),
    //     .y  (sel_imgdata)
    // );

    // RGB_Filter U_RGB_FILTER (
    //     .r         (sw_r),
    //     .g         (sw_g),
    //     .b         (sw_b),
    //     .imgdata   (sel_imgdata),
    //     .filter_img({port_red, port_green, port_blue})
    // );

    // GrayScale_Filter U_GRAY (
    //     .i_rgb(sel_imgdata),
    //     .o_rgb(gray_imgdata)
    // );

    // mux_2x1 #(
    //     .PORT_WIDHT(12)
    // ) U_MUX_GRAY_RGB (
    //     .sel(sw_gray),
    //     .x0 (sel_imgdata),
    //     .x1 (gray_imgdata),
    //     .y  ({port_red, port_green, port_blue})
    // );

endmodule

