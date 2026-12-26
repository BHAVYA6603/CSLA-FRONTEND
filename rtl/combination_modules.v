module permute_matrix (
    input  [127:0] in_matrix,
    output [127:0] array_matrix
);
    assign array_matrix[0*8 +: 8]  = in_matrix[3*8 +: 8];
    assign array_matrix[1*8 +: 8]  = in_matrix[7*8 +: 8];
    assign array_matrix[2*8 +: 8]  = in_matrix[11*8 +: 8];
    assign array_matrix[3*8 +: 8]  = in_matrix[15*8 +: 8];
    assign array_matrix[4*8 +: 8]  = in_matrix[14*8 +: 8];
    assign array_matrix[5*8 +: 8]  = in_matrix[10*8 +: 8];
    assign array_matrix[6*8 +: 8]  = in_matrix[6*8 +: 8];
    assign array_matrix[7*8 +: 8]  = in_matrix[2*8 +: 8];
    assign array_matrix[8*8 +: 8]  = in_matrix[1*8 +: 8];
    assign array_matrix[9*8 +: 8]  = in_matrix[5*8 +: 8];
    assign array_matrix[10*8 +: 8] = in_matrix[9*8 +: 8];
    assign array_matrix[11*8 +: 8] = in_matrix[13*8 +: 8];
    assign array_matrix[12*8 +: 8] = in_matrix[12*8 +: 8];
    assign array_matrix[13*8 +: 8] = in_matrix[8*8 +: 8];
    assign array_matrix[14*8 +: 8] = in_matrix[4*8 +: 8];
    assign array_matrix[15*8 +: 8] = in_matrix[0*8 +: 8];
endmodule

module binary_to_gray_128 (
    input  [127:0] binary_in,
    output [127:0] gray_out
);
    assign gray_out = binary_in ^ (binary_in >> 1);
endmodule

module btg (
    input  [127:0] binary_in,
    output [127:0] gray_out
);
    binary_to_gray_128 converter (
        .binary_in(binary_in),
        .gray_out(gray_out)
    );
endmodule

module bitplanes_128bit (
    input  [127:0] in_data,
    output [127:0] bitplanes_flat
);
    genvar bit_index;
    genvar byte_index;
    generate
        for (bit_index = 0; bit_index < 8; bit_index = bit_index + 1) begin : bit_plane
            for (byte_index = 0; byte_index < 16; byte_index = byte_index + 1) begin : byte_position
                assign bitplanes_flat[bit_index*16 + byte_index] =
                    in_data[byte_index*8 + bit_index];
            end
        end
    endgenerate
endmodule

module xor_gray_random (
    output [127:0] xor_result
);
    assign xor_result =
        128'h0A11AB120C28EF81AA010008140B0907 ^
        128'h4444000000000000A222D55577F78808;
endmodule
