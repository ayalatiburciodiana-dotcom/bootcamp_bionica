/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_mux#(
    parameter width=8)
    (
    input [width-1:0] op,
    input [width-1:0] inputA,
    input [width-1:0] inputB,

    output reg[2*width-1:0] result
);

always @(*)
begin
    case (op)

        0: result = inputA + inputB; 
        1: result = inputA - inputB; 
        2: result = inputA * inputB; 

        3: begin

            if(inputB == 0)
            begin
                result = 0;
                $display("ERROR");
            end
            else
                result = inputA / inputB;

        end

        4: result = inputA & inputB;
        5: result = inputA | inputB;
        6: result = inputA ^ inputB;
        7: result = ~inputA;
        default:
            result=0;

    endcase  
end
endmodule
