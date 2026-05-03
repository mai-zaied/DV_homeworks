class Transaction;
	rand logic [15:0] address;
	rand logic [7:0]  data_in;
	logic      [8:0]  data_out;
	logic      [8:0]  expected_data;

	static int error = 0;


	function new();
		if (!this.randomize()) 
			$fatal(1, "[Transaction] Randomization failed");
	endfunction


	function void print_data_out();
		$display("[%0t] data_out = %0h (parity=%0b, data=%0h)",
			$time, data_out, data_out[8], data_out[7:0]);
	endfunction


	static function void print_error();
		$display("[%0t] Total Errors = %0d", $time, error);
	endfunction


	function void check();
		logic exp_parity;
		exp_parity    = ^data_in;
		expected_data = {exp_parity, data_in}; 

		if (data_out !== expected_data) begin
			$display("[%0t] MISMATCH: addr=0x%0h | expected=0x%0h | got=0x%03h",
				$time, address, expected_data, data_out);
			error++;
      		end else begin
			$display("[%0t] PASS:     addr=0x%0h | data_out=0x%0h",
				$time, address, data_out);
		end
	endfunction


	function Transaction copy();
		Transaction copy_obj = new();
		copy_obj.address       = this.address;
		copy_obj.data_in       = this.data_in;
		copy_obj.data_out      = this.data_out;
		copy_obj.expected_data = this.expected_data;
		return copy_obj;
	endfunction

endclass
