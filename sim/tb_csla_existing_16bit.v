module tb_csla_existing_16bit;
    reg clk, rst;
    reg [15:0] A, B;
    reg Cin;
    wire [15:0] Sum;
    wire Cout;

    csla_existing_16bit DUT (
        .clk(clk),
        .rst(rst),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    always #5 clk = ~clk;

    task apply_and_check;
        input [15:0] a_value, b_value;
        input cin_value;
        reg [16:0] expected;
        begin
            @(negedge clk);
            A = a_value;
            B = b_value;
            Cin = cin_value;
            expected = {1'b0, a_value} + {1'b0, b_value} + cin_value;
            @(posedge clk);
            #1;
            if ({Cout, Sum} !== expected) begin
                $display("FAIL: A=%04h B=%04h Cin=%b got=%05h expected=%05h",
                         a_value, b_value, cin_value, {Cout, Sum}, expected);
                $fatal(1);
            end
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;
        Cin = 0;

        #1;
        if ({Cout, Sum} !== 17'b0) $fatal(1, "Reset did not clear outputs");
        #19 rst = 0;

        apply_and_check(16'h0001, 16'h0001, 1'b0);
        apply_and_check(16'h00FF, 16'h0001, 1'b0);
        apply_and_check(16'h1234, 16'h1111, 1'b0);
        apply_and_check(16'hFFFF, 16'h0001, 1'b1);
        apply_and_check(16'hAAAA, 16'h5555, 1'b0);
        apply_and_check(16'h0F0F, 16'h0101, 1'b1);

        $display("All CSLA test vectors passed.");
        $finish;
    end
endmodule
