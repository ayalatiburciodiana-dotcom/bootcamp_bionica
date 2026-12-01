/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_mux(

    input a,
    input b,
    input c,
    input [1:0] sel,

    output reg out
);
    always @(*)
        begin
                case (sel)
                            2'b00:out=a;
                            2'b01:out=b;
                            2'b10:out=c;
                            default:out=1'bx;
                endcase
        end 

endmodule
