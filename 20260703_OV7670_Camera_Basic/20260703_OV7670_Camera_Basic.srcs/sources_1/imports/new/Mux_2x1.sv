`timescale 1ns / 1ps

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


