module top(
    input logic clk, reset,
    output logic [31:0] WriteData, DataAdr,
    output logic MemWrite
);

    logic [31:0] PC, Instr, ReadData;
    logic [31:0] config_reg;
    logic [31:0] status_data;
    
    logic enable;
    logic [9:0] duration_state1, duration_state2, duration_state3;
    logic done, irrigation_active, ventilation_active;

    riscvsingle rvsingle(clk, reset, PC, Instr, MemWrite,
                         DataAdr, WriteData, ReadData);
    
    imem imem(PC, Instr);
    dmem dmem(clk, MemWrite, DataAdr, WriteData, ReadData, config_reg, status_data);
    
    main_fsm peripheral(
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .duration_state1(duration_state1),
        .duration_state2(duration_state2),
        .duration_state3(duration_state3),
        .done(done),
        .irrigation_active(irrigation_active),
        .ventilation_active(ventilation_active)
    );
    
    assign enable = config_reg[0];
    assign duration_state1 = config_reg[10:1];
    assign duration_state2 = config_reg[20:11];
    assign duration_state3 = config_reg[30:21];
    
    assign status_data[0] = done;
    assign status_data[1] = irrigation_active;
    assign status_data[2] = ventilation_active;
    assign status_data[31:3] = 29'b0;

endmodule