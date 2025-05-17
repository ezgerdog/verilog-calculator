`timescale 1ns / 1ps

module calculator(
    input clk,
    input rst,
    input validIn,
    input [7:0] dataIn,
    output reg [7:0] ledOut = 0
);

    reg validInReg;
    reg [1:0] state, stateNext;
    reg [7:0] ledOutNext;
    reg [7:0] num1, num1Next;
    reg [2:0] op, opNext;
    
    initial begin
        state = 0;
        stateNext = 0;
        ledOut = 0;
        ledOutNext = 0;
        num1 = 0;
        num1Next = 0;
        op = 0;
        opNext = 0;
    end
    
    always@(posedge clk) begin
        state <= #1 stateNext;
        ledOut <= #1 ledOutNext;
        num1 <= #1 num1Next;
        op <= #1 opNext;
        validInReg <= #1 validIn;
    end
    
    always@(*) begin
        stateNext = state;
        ledOutNext = ledOut;
        num1Next = num1;
        opNext = op;
        
        case(state)
            0: begin
                if(validIn) begin
                    num1Next = dataIn;
                    stateNext = 1;
                end
            end
            1: begin
                if(validIn) begin
                    if(dataIn == 0 || dataIn == 1 || dataIn == 2) begin
                        stateNext = 2;
                        opNext = dataIn;
                    end else if(dataIn == 3) begin
                        ledOutNext = num1 + 1;
                        stateNext = 0;
                    end else if(dataIn == 4) begin
                        ledOutNext = num1 - 1;
                        stateNext = 0;
                    end else if(dataIn == 5) begin
                        ledOutNext = num1 * num1;
                        stateNext = 0;
                    end
                end
            end
            2: begin
                if(validIn) begin
                    if(op == 0) begin
                        ledOutNext = num1 + dataIn;
                    end else if(op == 1) begin
                        ledOutNext = num1 - dataIn;
                    end else if(op == 2) begin
                        ledOutNext = num1 * dataIn;
                    end
                    stateNext = 0;
                end
            end
        endcase
    end


endmodule
