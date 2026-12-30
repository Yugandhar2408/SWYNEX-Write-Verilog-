module tb_digital_controller;

reg reset, enable, input_a, input_b;
wire out;
integer i;

digital_controller dut(
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .out(out)
);

initial begin
    $display("case_id reset enable a b out");
    for (i = 0; i < 16; i = i + 1) begin
        {reset, enable, input_a, input_b} = i[3:0];
        #5;
        $display("T%02d     %b     %b      %b %b %b", i+1, reset, enable, input_a, input_b, out);
    end

    reset = 0; enable = 1; input_a = 1'bx; input_b = 1;
    #5;
    $display("MISS    %b     %b      %b %b %b", reset, enable, input_a, input_b, out);

    $finish;
end

endmodule