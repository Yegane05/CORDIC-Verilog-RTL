`timescale 1ns / 1ps

module CORDIC (
    input wire Clk,
    input wire Rst,
    input wire Start,
    input wire signed [15:0] Xbus, 
    output reg Done,
    output wire signed [15:0] Cos,
    output wire signed [15:0] Sin
);


    localparam signed [15:0] K_GAIN = 16'h26DD; 
    
    reg signed [15:0] x_reg, y_reg, z_reg;
    reg signed [15:0] x_next, y_next, z_next;
    reg [3:0] i;
    
    
    localparam IDLE = 2'b00;
    localparam RUN  = 2'b01;
    localparam FINISH = 2'b10;
    reg [1:0] state, next_state;

    
    reg signed [15:0] atan_table [0:15];
    
    initial begin
        atan_table[0]  = 16'h3243; // 45 deg
        atan_table[1]  = 16'h1DAC; // 26.565 deg
        atan_table[2]  = 16'h0FAD; // 14.036 deg
        atan_table[3]  = 16'h07F5; // 7.125 deg
        atan_table[4]  = 16'h03FE; // 3.576 deg
        atan_table[5]  = 16'h01FF; // 1.790 deg
        atan_table[6]  = 16'h0100; // 0.895 deg
        atan_table[7]  = 16'h0080; // 0.448 deg
        atan_table[8]  = 16'h0040; // 0.224 deg
        atan_table[9]  = 16'h0020; // 0.112 deg
        atan_table[10] = 16'h0010; // 0.056 deg
        atan_table[11] = 16'h0008; // 0.028 deg
        atan_table[12] = 16'h0004; // 0.014 deg
        atan_table[13] = 16'h0002; // 0.007 deg
        atan_table[14] = 16'h0001; // 0.003 deg
        atan_table[15] = 16'h0000; // Very small
    end

    
    always @(posedge Clk or posedge Rst) begin
        if (Rst) begin
            state <= IDLE;
            x_reg <= 0;
            y_reg <= 0;
            z_reg <= 0;
            i <= 0;
            Done <= 0;
        end else begin
            state <= next_state;
            if (state == IDLE && Start) begin
                x_reg <= K_GAIN;
                y_reg <= 0;
                z_reg <= Xbus;
                i <= 0;
                Done <= 0;
            end else if (state == IDLE) begin
                Done <= 0;
            end else if (state == RUN) begin
                x_reg <= x_next;
                y_reg <= y_next;
                z_reg <= z_next;
                i <= i + 1;
            end else if (state == FINISH) begin
                Done <= 1;
            end
        end
    end

    
    always @(*) begin
        next_state = state;
        x_next = x_reg;
        y_next = y_reg;
        z_next = z_reg;

        case (state)
            IDLE: begin
                if (Start) next_state = RUN;
            end

            RUN: begin

                if (z_reg >= 0) begin
                    x_next = x_reg - (y_reg >>> i);
                    y_next = y_reg + (x_reg >>> i);
                    z_next = z_reg - atan_table[i];
                end else begin
                    x_next = x_reg + (y_reg >>> i);
                    y_next = y_reg - (x_reg >>> i);
                    z_next = z_reg + atan_table[i];
                end


                if (i == 15) next_state = FINISH;
            end

            FINISH: begin

                next_state = IDLE; 
            end
        endcase
    end


    assign Cos = x_reg;
    assign Sin = y_reg;

endmodule