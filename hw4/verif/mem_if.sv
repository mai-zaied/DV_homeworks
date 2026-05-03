interface mem_if (input logic clk);

	logic        write;
	logic        read;
	logic [7:0]  data_in;
	logic [15:0] address;
	logic [8:0]  data_out;

  
	clocking cb @(posedge clk);
		default input #1step output #1;
		output write;
		output read;
		output data_in;
		output address;
		input  data_out;
	endclocking

	modport dut_mp (
		input  clk,
		input  write,
		input  read,
		input  data_in,
		input  address,
		output data_out
	);

	modport tb_mp (
		clocking cb,
		input clk      
	);

	property no_simultaneous_rw;
		@(posedge clk) not (read && write);
	endproperty

  	chk_no_sim_rw: assert property (no_simultaneous_rw)
    		else $error("[%0t] CHECKER: read and write asserted simultaneously", $time);

endinterface 
