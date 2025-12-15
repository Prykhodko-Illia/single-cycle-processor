module testbench();
    logic clk;
    logic reset;
    logic [31:0] WriteData, DataAdr;
    logic MemWrite;

    // instantiate device to be tested
    top dut(clk, reset, WriteData, DataAdr, MemWrite);

    // initialize test
    initial
    begin
        reset <= 1; # 22; reset <= 0;
    end

    // generate clock to sequence tests
    always
    begin
        clk <= 1; # 5; clk <= 0; # 5;
    end

//    // check results
//    always @(negedge clk)
//    begin
//        if(MemWrite) begin
//            if(DataAdr === 100 & WriteData === 25) begin
//                $display("Simulation succeeded");
//                $stop;
//            end else if (DataAdr !== 96) begin
//                $display("Simulation failed");
//                $stop;
//            end
//        end
//    end
//    initial begin
//        # 500;
//        $display("Program execution completed");
//        $stop;
//    end
    always @(posedge clk)
    begin
        case(dut.peripheral.current_state)
            dut.peripheral.IDLE: begin
                if(dut.peripheral.done !== 0 || 
                   dut.peripheral.irrigation_active !== 0 || 
                   dut.peripheral.ventilation_active !== 0) begin
                    $display("ERROR: IDLE state outputs incorrect");
                    $stop;
                end
            end
            
            dut.peripheral.STATE1: begin
                if(dut.peripheral.done !== 0 || 
                   dut.peripheral.irrigation_active !== 1 || 
                   dut.peripheral.ventilation_active !== 0) begin
                    $display("ERROR: STATE1 outputs incorrect");
                    $stop;
                end
            end
            
            dut.peripheral.STATE2: begin
                if(dut.peripheral.done !== 0 || 
                   dut.peripheral.irrigation_active !== 0 || 
                   dut.peripheral.ventilation_active !== 0) begin
                    $display("ERROR: STATE2 outputs incorrect");
                    $stop;
                end
            end
            
            dut.peripheral.STATE3: begin
                if(dut.peripheral.done !== 0 || 
                   dut.peripheral.irrigation_active !== 0 || 
                   dut.peripheral.ventilation_active !== 1) begin
                    $display("ERROR: STATE3 outputs incorrect");
                    $stop;
                end
            end
            
            dut.peripheral.END: begin
                if(dut.peripheral.done !== 1 || 
                   dut.peripheral.irrigation_active !== 0 || 
                   dut.peripheral.ventilation_active !== 0) begin
                    $display("ERROR: END state outputs incorrect");
                    $stop;
                end
            end
        endcase
    end

    initial begin
        # 2000;
        $display("Timeout");
        $stop;
    end
    

endmodule