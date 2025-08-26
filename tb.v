`include "demux.v"
module tb;
reg i,s0,s1,s2;
wire y0,y1,y2,y3,y4,y5,y6,y7;
demux18 dut(.*);
initial begin
$monitor("time=%0t,i=%0b,s0=%0b,s1=%0b,s2=%0b,y0=%0b,y1=%0b,y2=%0b,y3=%0b,y4=%0b,y5=%0b,y6=%0b,y7=%0b",$time,i,s0,s1,s2,y0,y1,y2,y3,y4,y5,y6,y7);
i=1;
s0=0;s1=0;s2=0;#10;
s0=0;s1=0;s2=1;#10;
s0=0;s1=1;s2=0;#10;
s0=0;s1=1;s2=1;#10;
s0=1;s1=0;s2=0;#10;
s0=1;s1=0;s2=1;#10;
s0=1;s1=1;s2=0;#10;
s0=1;s1=1;s2=1;#10;
end
endmodule
