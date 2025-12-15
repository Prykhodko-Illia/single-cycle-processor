module dmem(
    input logic clk, we,
    input logic [31:0] a, wd,
    output logic [31:0] rd,
    output logic [31:0] config_reg,
    input logic [31:0] status_data
);

    logic [31:0] RAM[63:0];
	 
    always_ff @(posedge clk) begin
        if (we) begin
            if (a == 32'd40) begin
                config_reg <= wd;
            end else begin
                RAM[a[31:2]] <= wd;
            end
        end
    end

    always_comb begin
        if (a == 32'd44) begin
            rd = status_data;
        end else if (a == 32'd40) begin
            rd = config_reg;
        end else begin
            rd = RAM[a[31:2]];
        end
    end

endmodule