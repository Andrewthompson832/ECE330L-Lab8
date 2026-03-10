module demux(
    input [3:0] In,
    input [1:0] Sel, 
    input Enable,
    output [3:0] Y1,
    output [3:0] Y2,
    output [3:0] Y3,
    output [3:0] Y4
    );
    
    wire is_zero;
    wire is_one;
    wire is_two;
    wire is_three;

    assign is_zero  = Sel == 0;
    assign is_one   = Sel == 1;
    assign is_two   = Sel == 2;
    assign is_three = Sel == 3;
    
    assign Y1 = (Enable ? (is_zero ? In : 0) : 0);
    assign Y2 = (Enable ? (is_one ? In : 0) : 0);
    assign Y3 = (Enable ? (is_two ? In : 0) : 0);
    assign Y4 = (Enable ? (is_three ? In : 0) : 0);
    
    
endmodule
