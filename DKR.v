module ALB (
input [7:0] R, S,
input carry_in, // CI
input [1:0] op_code, // I4 I3
output reg [7:0] raw_out,
output reg [7:0] norm_out,
output reg flag_C,
output reg flag_V,
output reg flag_N,
output reg flag_Z
);
reg [8:0] result;
always @(*) begin
raw_out = 8'd0;
norm_out = 8'd0;
flag_C = 0;
flag_V = 0;
flag_N = 0;
flag_Z = 0;
result = 9'd0;
case (op_code)
2'b00: result = {1'b0, R} - S - 1 + carry_in;
2'b01: result = {1'b0, R & S};
2'b10: result = {1'b0, R} + S + carry_in;
2'b11: result = {1'b0, R | S};
endcase
raw_out = result[7:0];
flag_C = result[8];
flag_N = raw_out[7];
flag_Z = (raw_out == 8'b0);
flag_V = ((op_code == 2'b00 || op_code == 2'b10) && (R[7] == S[7]) && (raw_out[7] != R[7]));
if (raw_out[7] != raw_out[6])
norm_out = {raw_out[7], raw_out[7:1]}; 
else
norm_out = raw_out;
end
endmodule
