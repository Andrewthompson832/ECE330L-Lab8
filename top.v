module top(
    input [15:0] sw,
    input btnL, btnU, btnD, btnR, btnC,
    output [15:0] led
);

    wire [1:0] sel1;
    assign sel1 = {btnU, btnL};
    
    wire [1:0] sel2;
    assign sel2 = {btnR, btnD};
    
    wire [3:0] data;
    
    mux intvalve(
    .A(sw[3:0]),
    .B(sw[7:4]),
    .C(sw[11:8]),
    .D(sw[15:12]),
    .Sel(sel1),
    .Enable(btnC),
    .Y(data)
    );
    
    demux outvalve(
    .In(data),
    .Sel(sel2),
    .Enable(btnC),
    .Y1(led[3:0]),
    .Y2(led[7:4]),
    .Y3(led[11:8]),
    .Y4(led[15:12])
    );
    

endmodule