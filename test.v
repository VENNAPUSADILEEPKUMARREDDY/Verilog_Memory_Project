`include "mem.v"
module tb;
parameter WIDTH=8;
parameter DEPTH=32;
parameter ADDR_WIDTH=$clog2(DEPTH);
reg clk,rst,wr_rd,valid;
reg [ADDR_WIDTH-1:0]addr;
reg [WIDTH-1:0]wdata;
wire[WIDTH-1:0]rdata;
wire ready;
integer i;
reg[20*8-1:0]test_name;
mem dut(.clk(clk),.rst(rst),.wr_rd(wr_rd),.addr(addr),.wdata(wdata),.rdata(rdata),.valid(valid),.ready(ready));
always #5 clk=~clk;
initial begin
clk=0;
rst=1;
wdata=0;
addr=0;
wr_rd=0;
valid=0;
#20
rst=0;
case(test_name)
"1wr_1rd":begin
writes(5,1);
reads(5,1);
end
"5wr_5rd":begin
writes(21,5);
reads(21,5);
end
"fd_wr_fd_rd":begin
writes(0,DEPTH);
reads(0,DEPTH);
end
"bd_wr_bd_rd":begin
bd_writes();
bd_reads();
end
"fd_wr_bd_rd":begin
writes(0,DEPTH);
bd_reads();
end
"bd_wr_fd_rd":begin
bd_writes();
reads(0,DEPTH);
end
"1st_quator":begin
writes(0,DEPTH/4);
reads(0,DEPTH/4);
end
"2nd_quator":begin
writes(DEPTH/4,DEPTH/4);
reads(DEPTH/4,DEPTH/4);
end
"3rd_quator":begin
writes(DEPTH/2,DEPTH/4);
reads(DEPTH/2,DEPTH/4);
end
"4th_quator":begin
writes((3*DEPTH)/4,DEPTH/4);
reads((3*DEPTH)/4,DEPTH/4);
end
"consective":begin
for(i=0;i<DEPTH;i=i+1)conc(i);
@(posedge clk);
wr_rd=0;
wdata=0;
addr=0;
valid=0;
end
endcase
#100;
$finish;
end
initial begin
$value$plusargs("test_name=%s",test_name);
end
task writes(input reg[ADDR_WIDTH-1:0]start_loc,input reg[ADDR_WIDTH:0]num_loc);begin
for(i=start_loc;i<start_loc+num_loc;i=i+1)begin
@(posedge clk);
wr_rd=1;
addr=i;
wdata=$random;
valid=1;
wait(ready==1);
end
@(posedge clk);
wdata=0;
addr=0;
wr_rd=0;
valid=0;
end
endtask
task reads(input reg[ADDR_WIDTH-1:0]start_loc,input reg[ADDR_WIDTH:0]num_loc);begin
for(i=start_loc;i<start_loc+num_loc;i=i+1)begin
@(posedge clk);
wr_rd=0;
addr=i;
valid=1;
wait(ready==1);
end
@(posedge clk);
wr_rd=0;
addr=0;
valid=0;
end
//end
endtask
task bd_writes();begin
$readmemh("input.hex",dut.mem);
end
endtask
task bd_reads();begin
$writememh("output.hxt",dut.mem);
end
endtask
task conc(input reg[ADDR_WIDTH-1:0]loc);begin
@(posedge clk);
wr_rd=1;
addr=loc;
wdata=$random;
valid=1;
wait(ready==1);
@(posedge clk);
wr_rd=0;
addr=loc;
valid=1;
wait(ready==1);
end
endtask
endmodule


