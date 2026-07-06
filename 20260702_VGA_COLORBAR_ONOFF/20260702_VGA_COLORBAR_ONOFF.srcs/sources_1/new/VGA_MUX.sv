`timescale 1ns / 1ps

module mux_2x1 (
    input logic sel,
    input logic [11:0] x0,
    input logic [11:0] x1,
    output logic [11:0] out
);

assign out = sel ? x0 : x1;

endmodule
