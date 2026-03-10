module mux(
    input [3:0] A, [3:0] B, [3:0] C,
    input [3:0] D, [1:0] Sel,
    input Enable,
    output [3:0] Y
);

    wire is_zero;
    wire is_one;
    wire is_two;
    wire is_three;

    assign is_zero  = Sel == 0;
    assign is_one   = Sel == 1;
    assign is_two   = Sel == 2;
    assign is_three = Sel == 3;
    
    assign Y = (Enable ? (is_zero ? A : is_one ? B : is_two ? C : D) : 0);

endmodule