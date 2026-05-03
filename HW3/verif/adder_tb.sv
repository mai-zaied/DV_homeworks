module adder_tb;

    localparam WIDTH = 8;

    logic clk;
    logic reset;
    logic [WIDTH-1:0] in1, in2;
    logic [WIDTH:0]   sum;

    logic [WIDTH-1:0] in_q1      [$];   
    logic [WIDTH-1:0] in_q2      [$];   
    logic [WIDTH:0]   expected_q [$];   
    logic [WIDTH:0]   out_q      [$];   

    adder #(.WIDTH(WIDTH)) dut (
        .clk   (clk),
        .reset (reset),
        .in1   (in1),
        .in2   (in2),
        .sum   (sum)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, adder_tb);
	

        reset = 1;
        in1   = '0;
        in2   = '0;
        repeat (3) @(posedge clk);
        @(negedge clk);
        reset = 0;

        for (int i = 0; i < 100; i++) begin
            automatic logic [WIDTH-1:0] a = $urandom;
            automatic logic [WIDTH-1:0] b = $urandom;
            in_q1.push_back(a);
            in_q2.push_back(b);
            expected_q.push_back(a + b);
        end

        fork
            driver();
            monitor();
            checker();
        join
    end

    task automatic driver();
        while (in_q1.size() > 0) begin
            @(posedge clk);
            #1;
            in1 = in_q1.pop_front();
            in2 = in_q2.pop_front();
        end
        @(posedge clk);
        #1;
        in1 = '0;
        in2 = '0;
    endtask

    task automatic monitor();
        repeat (5) @(posedge clk);

        for (int i = 0; i < 100; i++) begin
            @(posedge clk);
            #1;
            out_q.push_back(sum);
        end
    endtask

    task automatic checker();
        int error_count = 0;
        logic [WIDTH:0] exp_val;
        logic [WIDTH:0] got_val;

        wait (out_q.size() == 100);


        for (int i = 0; i < 100; i++) begin
            exp_val = expected_q.pop_front();
            got_val = out_q.pop_front();

            if (got_val !== exp_val) begin
                $display("ERROR [sample %0d]: expected=%0d, got=%0d",
                          i, exp_val, got_val);
                error_count++;
            end
        end

        if (error_count == 0)
            $display("TEST PASSED all 100 samples matched.");
        else
            $display("TEST FAILED %0d error(s) found.", error_count);

        $finish;
    endtask

endmodule
