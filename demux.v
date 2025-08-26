module demux1x2(input i,s0,output reg y0,y1);
always@(*)
begin
case(s0)
1'b0:begin y0=i;y1=0; end
1'b1:begin y1=i;y0=0; end

endcase
end
endmodule

module demux14(input i,s1,s2,output reg y0,y1,y2,y3);
always@ *
begin
case({s1,s2})
 2'b00:begin y0=i;y1=0;y2=0;y3=0;end
 2'b01:begin y1=i;y0=0;y2=0;y3=0;end
 2'b10:begin y2=i;y1=0;y0=0;y3=0;end
 2'b11:begin y3=i;y1=0;y2=0;y0=0;end
endcase
end
endmodule
module demux18(input i,s0,s1,s2,output  y0,y1,y2,y3,y4,y5,y6,y7);
wire w1,w2;
demux1x2 dut3(i,s0,w1,w2);
demux14 dut1(w1,s1,s2,y0,y1,y2,y3);
demux14 dut2(w2,s1,s2,y4,y5,y6,y7);
endmodule


