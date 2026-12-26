module top_combined_module;
    reg  [127:0] permutation_input;
    reg  [127:0] gray_input;
    reg  [127:0] bitplanes_input;
    wire [127:0] permutation_output;
    wire [127:0] gray_output;
    wire [127:0] btg_output;
    wire [127:0] bitplanes_output;
    wire [127:0] xor_output;

    permute_matrix permutation (
        .in_matrix(permutation_input),
        .array_matrix(permutation_output)
    );

    binary_to_gray_128 gray_converter (
        .binary_in(gray_input),
        .gray_out(gray_output)
    );

    btg gray_wrapper (
        .binary_in(gray_input),
        .gray_out(btg_output)
    );

    bitplanes_128bit bitplane_converter (
        .in_data(bitplanes_input),
        .bitplanes_flat(bitplanes_output)
    );

    xor_gray_random constant_xor (
        .xor_result(xor_output)
    );

    initial begin
        permutation_input = 128'h000102030405060708090A0B0C0D0E0F;
        gray_input = 128'h088E848283050F090B8D878180060C0A;
        bitplanes_input = 128'h7878000000000000C3C366665AA50FF0;

        #10;
        $display("permutation_output = %032h", permutation_output);
        $display("gray_output        = %032h", gray_output);
        $display("btg_output         = %032h", btg_output);
        $display("bitplanes_output   = %032h", bitplanes_output);
        $display("xor_output         = %032h", xor_output);

        #10;
        $finish;
    end
endmodule
