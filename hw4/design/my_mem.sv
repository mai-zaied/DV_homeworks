module my_mem(mem_if.dut_mp mem_port);

	logic [8:0] mem_array[int];

	always @(posedge mem_port.clk) begin 
		if(mem_port.write) begin
			mem_array[mem_port.address] = {^mem_port.data_in,mem_port.data_in};
		end else if(mem_port.read) begin
			 mem_port.data_out = mem_array[mem_port.address];
		end
	end
endmodule
