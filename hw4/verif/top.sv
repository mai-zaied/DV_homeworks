
`include "mem_if.sv"
`include "my_mem.sv"
`include "test.sv"

module top;


  logic clk;

  initial clk = 1'b0;
  always #50 clk = ~clk;  


  mem_if dut_if (.clk(clk));


  my_mem dut (
    .mem_port (dut_if.dut_mp)
  );


  test tb (
    .tb (dut_if.tb_mp)
  );
  
  initial begin 
    	$fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, top);
  end
endmodule 
