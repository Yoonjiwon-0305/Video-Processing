`timescale 1ns / 1ps

module ColorBar (
    input  logic [9:0] x_pixel,
    input  logic [9:0] y_pixel,
    input  logic       de,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    // localparam WHITE_R = 4'hf, WHITE_G = 4'hf, WHITE_B = 4'hf;
    localparam WHITE = 12'hfff;
    localparam YELLOW = 12'hff0;
    localparam CYAN = 12'h0ff;
    localparam GREEN = 12'h0f0;
    localparam MAGENTA = 12'hf0f;
    localparam RED = 12'hf00;
    localparam BLUE = 12'h00f;
    localparam GRAY = 12'h777;
    localparam LGRAY = 12'haaa;
    localparam DGRAY = 12'h333;
    localparam NAVY = 12'h258;
    localparam PURPLE = 12'h52a;
    localparam BLACK = 12'h000;

    always_comb begin
        if (de) begin
            if (y_pixel >= 0 && y_pixel < 320) begin
                if (x_pixel >= 0 && x_pixel < 91) begin
                    {port_red, port_green, port_blue} = WHITE;
                end else if (x_pixel >= 91 && x_pixel < 182) begin
                    {port_red, port_green, port_blue} = YELLOW;
                end else if (x_pixel >= 182 && x_pixel < 273) begin
                    {port_red, port_green, port_blue} = CYAN;
                end else if (x_pixel >= 273 && x_pixel < 364) begin
                    {port_red, port_green, port_blue} = GREEN;
                end else if (x_pixel >= 364 && x_pixel < 455) begin
                    {port_red, port_green, port_blue} = MAGENTA;
                end else if (x_pixel >= 455 && x_pixel < 546) begin
                    {port_red, port_green, port_blue} = RED;
                end else if (x_pixel >= 546 && x_pixel < 640) begin
                    {port_red, port_green, port_blue} = BLUE;
                end
            end else if (y_pixel >= 320 && y_pixel < 360) begin
                if (x_pixel >= 0 && x_pixel < 91) begin
                    {port_red, port_green, port_blue} = BLUE;
                end else if (x_pixel >= 91 && x_pixel < 182) begin
                    {port_red, port_green, port_blue} = BLACK;
                end else if (x_pixel >= 182 && x_pixel < 273) begin
                    {port_red, port_green, port_blue} = MAGENTA;
                end else if (x_pixel >= 273 && x_pixel < 364) begin
                    {port_red, port_green, port_blue} = BLACK;
                end else if (x_pixel >= 364 && x_pixel < 455) begin
                    {port_red, port_green, port_blue} = CYAN;
                end else if (x_pixel >= 455 && x_pixel < 546) begin
                    {port_red, port_green, port_blue} = BLACK;
                end else if (x_pixel >= 546 && x_pixel < 640) begin
                    {port_red, port_green, port_blue} = LGRAY;
                end
            end else if (y_pixel >= 360 && y_pixel < 480) begin
                if (x_pixel >= 0 && x_pixel < 115) begin
                    {port_red, port_green, port_blue} = NAVY;
                end else if (x_pixel >= 115 && x_pixel < 230) begin
                    {port_red, port_green, port_blue} = WHITE;
                end else if (x_pixel >= 230 && x_pixel < 345) begin
                    {port_red, port_green, port_blue} = PURPLE;
                end else if (x_pixel >= 345 && x_pixel < 455) begin
                    {port_red, port_green, port_blue} = DGRAY;
                end else if (x_pixel >= 455 && x_pixel < 491) begin
                    {port_red, port_green, port_blue} = BLACK;
                end else if (x_pixel >= 491 && x_pixel < 522) begin
                    {port_red, port_green, port_blue} = DGRAY;
                end else if (x_pixel >= 522 && x_pixel < 546) begin
                    {port_red, port_green, port_blue} = LGRAY;
                end else if (x_pixel >= 540 && x_pixel < 640) begin
                    {port_red, port_green, port_blue} = DGRAY;
                end
            end
        end else begin
            {port_red, port_green, port_blue} = BLACK;
        end
    end

endmodule


// `timescale 1ns / 1ps

// module VGA_ColorBar (
//     input  logic       de,
//     input  logic [9:0] x_pixel,
//     input  logic [9:0] y_pixel,
//     output logic [3:0] port_red,
//     output logic [3:0] port_green,
//     output logic [3:0] port_blue
// );

//     // =================================================
//     // * My Code * 
//     // =================================================
//     // 필요한 X,Y  경계값 
//     localparam X0 = 91;
//     localparam X1 = 183;
//     localparam X2 = 274;
//     localparam X3 = 366;
//     localparam X4 = 457;
//     localparam X5 = 549;
//     localparam X6 = 639;

//     localparam X7 = 114;
//     localparam X8 = 228;
//     localparam X9 = 341;
//     localparam X10 = 485;
//     localparam X11 = 515;
//     localparam X12 = 549;

//     localparam Y0 = 320;
//     localparam Y1 = 360;
//     localparam Y2 = 479;

//     // Color Bar
//     localparam [11:0] WHITE = 12'hFFF;
//     localparam [11:0] YELLOW = 12'hFF0;
//     localparam [11:0] CYAN = 12'h0FF;
//     localparam [11:0] GREEN = 12'h0F0;
//     localparam [11:0] MAGENTA = 12'hF0F;
//     localparam [11:0] RED = 12'hF00;
//     localparam [11:0] BLUE = 12'h00F;
//     localparam [11:0] BLACK = 12'h000;
//     localparam [11:0] NAVY = 12'h002;
//     localparam [11:0] PURPLE = 12'h306;
//     localparam [11:0] DARK_0 = 12'h111;
//     localparam [11:0] DARK_1 = 12'h222;
//     localparam [11:0] DARK_2 = 12'h333;

//     logic [11:0] rgb;

//     // 영역 지정 후 색깔 할당 
//     logic A, B, C, D, E, F, G;  // Top
//     logic H, I, J, K, L, M, N;  // Middle
//     logic O, P, Q, R_a, S, T, U, V_a;  // Bottom (R/V 예약어 충돌 방지)
//     // top 
//     assign A = (x_pixel < X0) && (y_pixel < Y0);
//     assign B = (x_pixel >= X0) && (x_pixel <= X1) && (y_pixel < Y0);
//     assign C = (x_pixel >= X1) && (x_pixel <= X2) && (y_pixel < Y0);
//     assign D = (x_pixel >= X2) && (x_pixel <= X3) && (y_pixel < Y0);
//     assign E = (x_pixel >= X3) && (x_pixel <= X4) && (y_pixel < Y0);
//     assign F = (x_pixel >= X4) && (x_pixel <= X5) && (y_pixel < Y0);
//     assign G = (x_pixel >= X5) && (x_pixel <= X6) && (y_pixel < Y0);

//     // middle 
//     assign H = (x_pixel < X0) && (y_pixel > Y0) && (y_pixel < Y1);
//     assign I = (x_pixel >= X0) && (x_pixel <= X1) && (y_pixel >= Y0) && (y_pixel <= Y1);
//     assign J = (x_pixel >= X1) && (x_pixel <= X2) && (y_pixel >= Y0) && (y_pixel <= Y1);
//     assign K = (x_pixel >= X2) && (x_pixel <= X3) && (y_pixel >= Y0) && (y_pixel <= Y1);
//     assign L = (x_pixel >= X3) && (x_pixel <= X4) && (y_pixel >= Y0) && (y_pixel <= Y1);
//     assign M = (x_pixel >= X4) && (x_pixel <= X5) && (y_pixel >= Y0) && (y_pixel <= Y1);
//     assign N = (x_pixel >= X5) && (x_pixel <= X6) && (y_pixel >= Y0) && (y_pixel <= Y1);

//     // bottom
//     assign O = (x_pixel < X7) && (y_pixel > Y1) && (y_pixel < Y2);
//     assign P = (x_pixel < X8)  && (x_pixel >= X7)  && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign Q = (x_pixel < X9)  && (x_pixel >= X8)  && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign R_a = (x_pixel < X4)&& (x_pixel >= X9)  && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign S = (x_pixel < X10) && (x_pixel >= X4)  && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign T = (x_pixel < X11) && (x_pixel >= X10) && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign U = (x_pixel < X12) && (x_pixel >= X11) && (y_pixel >= Y1) && (y_pixel < Y2);
//     assign V_a = (x_pixel < X6)&& (x_pixel >= X12) && (y_pixel >= Y1) && (y_pixel < Y2);


//     always_comb begin

//         if (!de) begin
//             rgb = BLACK;
//         end else if (A) begin
//             rgb = WHITE;
//         end else if (B) begin
//             rgb = YELLOW;
//         end else if (C) begin
//             rgb = CYAN;
//         end else if (D) begin
//             rgb = GREEN;
//         end else if (E) begin
//             rgb = MAGENTA;
//         end else if (F) begin
//             rgb = RED;
//         end else if (G) begin
//             rgb = BLUE;
//         end else if (H) begin
//             rgb = BLUE;
//         end else if (I) begin
//             rgb = BLACK;
//         end else if (J) begin
//             rgb = MAGENTA;
//         end else if (K) begin
//             rgb = BLACK;
//         end else if (L) begin
//             rgb = CYAN;
//         end else if (M) begin
//             rgb = BLACK;
//         end else if (N) begin
//             rgb = WHITE;
//         end else if (O) begin
//             rgb = NAVY;
//         end else if (P) begin
//             rgb = WHITE;
//         end else if (Q) begin
//             rgb = PURPLE;
//         end else if (R_a) begin
//             rgb = BLACK;
//         end else if (S) begin
//             rgb = DARK_0;
//         end else if (T) begin
//             rgb = DARK_1;
//         end else if (U) begin
//             rgb = DARK_2;
//         end else if (V_a) begin
//             rgb = BLACK;
//         end else begin
//             rgb = BLACK;
//         end
//     end



//     assign port_red   = rgb[11:8];
//     assign port_green = rgb[7:4];
//     assign port_blue  = rgb[3:0];


// endmodule

