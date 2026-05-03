program test
    import mem_pkg::*;
(
    mem_if.tb_mp tb
);

    Transaction write_q  [$];
    Transaction read_q   [$];
    Transaction check_q  [$];

    localparam int NUM_TRANS = 20;


    task automatic generate_transactions();
        for (int i = 0; i < NUM_TRANS; i++) begin
            Transaction t = new();
            $display("[%0t] GEN: addr=0x%04h data_in=0x%02h",
                     $time, t.address, t.data_in);
            write_q.push_back(t);
            read_q.push_back(t.copy());
        end
    endtask


    task automatic drive_writes();
        while (write_q.size() > 0) begin
            Transaction t;
            logic exp_parity;

            t = write_q.pop_front();

            // Cycle 1: assert write + put address/data
            @(tb.cb);
            tb.cb.write   <= 1'b1;
            tb.cb.read    <= 1'b0;
            tb.cb.address <= t.address;
            tb.cb.data_in <= t.data_in;

            exp_parity      = ^t.data_in;
            t.expected_data = {exp_parity, t.data_in};

            $display("[%0t] DRV WRITE: addr=0x%04h data_in=0x%02h expected=0x%03h",
                     $time, t.address, t.data_in, t.expected_data);

            // Cycle 2: de-assert write
            @(tb.cb);
            tb.cb.write   <= 1'b0;
            tb.cb.address <= '0;
            tb.cb.data_in <= '0;
        end
    endtask


    task automatic drive_reads();
        while (read_q.size() > 0) begin
            Transaction t;
            logic exp_parity;

            t = read_q.pop_front();


            @(tb.cb);
            tb.cb.write   <= 1'b0;
            tb.cb.read    <= 1'b1;
            tb.cb.address <= t.address;
            tb.cb.data_in <= '0;


            @(tb.cb);
            tb.cb.read    <= 1'b0;
            tb.cb.address <= '0;


            @(tb.cb);
            t.data_out = tb.cb.data_out;   

            exp_parity      = ^t.data_in;
            t.expected_data = {exp_parity, t.data_in};

            $display("[%0t] DRV READ: addr=0x%04h data_out=0x%03h expected=0x%03h",
                     $time, t.address, t.data_out, t.expected_data);

            check_q.push_back(t);
        end
    endtask

    task automatic check_results();
        while (check_q.size() > 0) begin
            Transaction t;
            t = check_q.pop_front();
            t.check();
            t.print_data_out();
        end
    endtask


    // Main flow

    initial begin
        @(tb.cb);
        tb.cb.write   <= 1'b0;
        tb.cb.read    <= 1'b0;
        tb.cb.data_in <= '0;
        tb.cb.address <= '0;

        repeat(3) @(tb.cb);

        $display("\n=========== Starting Write Phase ===========");
        generate_transactions();
        drive_writes();

        repeat(2) @(tb.cb);

        $display("\n=========== Starting Read Phase ============");
        drive_reads();

        repeat(3) @(tb.cb);

        $display("\n=========== Checking Results ===============");
        check_results();

        $display("\n=========== Final Report ===================");
        Transaction::print_error();

        if (Transaction::error == 0)
            $display("[%0t] ALL TESTS PASSED!", $time);
        else
            $display("[%0t] %0d TEST(S) FAILED!", $time, Transaction::error);

        $finish;
    end

endprogram
