module tb_pipeline;

    reg clk = 0;
    reg reset = 1;
    wire [7:0] ACC;

    pipeline_cpu DUT (
        .clk(clk),
        .reset(reset),
        .ACC(ACC)
    );

    always #5 clk = ~clk;

    initial begin
        #10 reset = 0;
        #90 $finish;
    end

endmodule