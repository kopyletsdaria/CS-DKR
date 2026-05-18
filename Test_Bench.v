module ALB_tb;
reg [7:0] R, S;
reg carry_in;
reg [1:0] op_code;
wire [7:0] raw_out, norm_out;
wire flag_C, flag_V, flag_N, flag_Z;
ALB uut (
.R(R), .S(S), .carry_in(carry_in), .op_code(op_code),
.raw_out(raw_out), .norm_out(norm_out),
.flag_C(flag_C), .flag_V(flag_V), .flag_N(flag_N), .flag_Z(flag_Z)
);
initial begin
$display("OP | R | S | CI | raw | norm | C V N Z");
$monitor("%b | %b | %b | %b | %b | %b | %b %b %b %b",
op_code, R, S, carry_in, raw_out, norm_out,
flag_C, flag_V, flag_N, flag_Z);
// ????
R = 8'b11110100; // -12
S = 8'b11101110; // -18
carry_in = 1;
// 00: R - S - 1 + CI
op_code = 2'b00; #20;
// 01: R & S
op_code = 2'b01; carry_in = 0; #20;
// 10: R + S + CI
op_code = 2'b10; carry_in = 1; #20;
// 11: R | S
op_code = 2'b11; #20;
$stop;
end
endmodule

