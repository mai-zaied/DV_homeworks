`timescale 1ns/1ps

module my_mem_tb;
    //signal declarations
    logic        clk;
    logic        write;
    logic        read;
    logic [7:0]  data_in;
    logic [15:0] address;
    logic [8:0]  data_out;

    //instantiate DUT
    my_mem dut (
        .clk     (clk),
        .write   (write),
        .read    (read),
        .data_in (data_in),
        .address (address),
        .data_out(data_out)
    );

    //clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    //required Data Structures
    logic [15:0] address_array [];
    logic [7:0]  data_to_write_array [];
    logic [7:0]  data_read_expect_assoc [logic [15:0]];
    logic [7:0]  data_read_queue [$];
    int error_counter = 0;

    //wavform
    initial begin
        $fsdbDumpfile("waves.fsdb");
        $fsdbDumpvars(0, my_mem_tb);
    end

    //Main Test Logic
    initial begin
        write   = 0;
        read    = 0;
        data_in = 0;
        address = 0;

        address_array       = new[6];
        data_to_write_array = new[6];

        for (int i = 0; i < 6; i++) begin
            address_array[i]       = $urandom();
            data_to_write_array[i] = $urandom();
            data_read_expect_assoc[ address_array[i] ] = data_to_write_array[i];
        end

        $display("============================================");
        $display("                 WRITE PHASE                ");
        $display("============================================");

        for (int i = 0; i < 6; i++) begin
            @(negedge clk);              // set inputs safely before rising edge
            write   = 1;
            read    = 0;
            address = address_array[i];
            data_in = data_to_write_array[i];

            @(posedge clk);          
            #1;                         

            $display("WRITE[%0d]: addr=0x%04h | data=0x%02h | parity=%0b",
                     i,
                     address_array[i],
                     data_to_write_array[i],
                     ^data_to_write_array[i]);
        end

        @(negedge clk);
        write = 0;

        $display("\n============================================");
        $display("                 READ PHASE                 ");
        $display("============================================");

        for (int i = 5; i >= 0; i--) begin
            @(negedge clk);           
            read    = 1;
            write   = 0;
            address = address_array[i];

            @(posedge clk);             
            #1;                         

            
            data_read_queue.push_back(data_out[7:0]);

           
            if (data_out[7:0] !== data_read_expect_assoc[ address_array[i] ]) begin
                $display("ERROR[%0d]: addr=0x%04h | expected=0x%02h | got=0x%02h",
                         i,
                         address_array[i],
                         data_read_expect_assoc[ address_array[i] ],
                         data_out[7:0]);
                error_counter++;
            end else begin
                $display("OK   [%0d]: addr=0x%04h | expected=0x%02h | got=0x%02h",
                         i,
                         address_array[i],
                         data_read_expect_assoc[ address_array[i] ],
                         data_out[7:0]);
            end
        end

        @(negedge clk);
        read = 0;

        $display("\n============================================");
        $display("         data_read_queue Contents          ");
        $display("============================================");
        foreach (data_read_queue[i])
            $display("  data_read_queue[%0d] = 0x%02h (%0d)",
                     i, data_read_queue[i], data_read_queue[i]);

        
        $display("\n============================================");
        $display("  FINAL ERROR COUNTER = %0d", error_counter);
        $display("============================================");

        if (error_counter == 0)
            $display("   TEST PASSED: All data matched! ");
        else
            $display("   TEST FAILED: %0d mismatch(es) found!", error_counter);

        $display("============================================\n");

        $finish;
    end

endmodule

