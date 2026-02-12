module tb_VSCPU;
  parameter SIZE = 14, DEPTH = 2**SIZE;
  reg clk, rst;
  wire wrEn;
  wire [SIZE-1:0] addr_toRAM;
  wire [31:0] data_toRAM, data_fromRAM;

  VSCPU_ISR uut (clk, rst, data_fromRAM, wrEn,  addr_toRAM, data_toRAM);

  blram #(SIZE, DEPTH) inst_bram (
clk, rst, wrEn, addr_toRAM, data_toRAM, data_fromRAM);

  initial begin
    clk = 1;
    forever
      #5 clk = ~clk;
  end

  initial begin
    rst = 1;
    repeat (10) @(posedge clk);
    rst <= #1 0;
    repeat (1000) @(posedge clk);
    $finish;
  end
  
  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
  end
  
  initial begin
    inst_bram.mem[0] = {4'b1001, 14'd110, 14'd3}; // CPi 110 3
	inst_bram.mem[1] = {4'b0000, 14'd100, 14'd101}; // ADD 100 101
	inst_bram.mem[2] = {4'b1110, 14'd100, 14'd102}; // MUL 100 102
	inst_bram.mem[3] = {4'b0101, 14'd102, 14'd1}; // SRLi 102 1
	inst_bram.mem[4] = {4'b1000, 14'd104, 14'd100}; // CP 104 100
	inst_bram.mem[5] = {4'b0001, 14'd104, 14'd5}; // ADDi 104 5
	inst_bram.mem[6] = {4'b0010, 14'd104, 14'd108}; // NAND 104 108
	inst_bram.mem[7] = {4'b0011, 14'd104, 14'd5}; // NANDi 104 5
	inst_bram.mem[8] = {4'b0100, 14'd108, 14'd102}; // SRL 108 102
	inst_bram.mem[9] = {4'b1111, 14'd108, 14'd3}; // MULi 108 3
	inst_bram.mem[10] = {4'b0000, 14'd110, 14'd103}; // ADD 110 103
	inst_bram.mem[11] = {4'b1000, 14'd112, 14'd110}; // CP 112 110
	inst_bram.mem[12] = {4'b0110, 14'd112, 14'd111}; // LT 112 111
	inst_bram.mem[13] = {4'b1100, 14'd111, 14'd112}; // BZJ 111 112
	inst_bram.mem[14] = {4'b1101, 14'd101, 14'd11}; // BZJi 101 11
	inst_bram.mem[19] = {4'b1111, 14'd101, 14'd3}; // MULi 101 3
	inst_bram.mem[20] = {4'b1000, 14'd105, 14'd102}; // CP 105 102
	inst_bram.mem[21] = {4'b0111, 14'd105, 14'd2}; // LTi 105 2
	inst_bram.mem[22] = {4'b1100, 14'd113, 14'd105}; // BZJ 113 105
	inst_bram.mem[35] = {4'b1101, 14'd111, 14'd53}; // BZJi 111 53
	inst_bram.mem[54] = {4'b1011, 14'd114, 14'd111}; // CPIi 114 111
	inst_bram.mem[55] = {4'b1010, 14'd121, 14'd102}; // CPI 121 102
	inst_bram.mem[100] = 32'd5; // 5
	inst_bram.mem[101] = 32'd8; // 8
	inst_bram.mem[102] = 32'd16; // 16
	inst_bram.mem[103] = 32'hFFFFFFFF; // 4294967295
	inst_bram.mem[108] = 32'd65543; // 65543
	inst_bram.mem[111] = 32'd1; // 1
	inst_bram.mem[113] = 32'd35; // 35
	inst_bram.mem[114] = 32'd120; // 120
  end
endmodule
