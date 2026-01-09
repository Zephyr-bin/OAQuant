module mixed_process(
    input  wire [31:0] fp32,
    output reg  [15:0] fp16,
    output reg         is_nan,
    output reg         is_inf,
    output reg         is_denorm
);

    reg       sign;
    reg [7:0] exp;
    reg [22:0] mant;
    // Conversion for normal and subnormal numbers
    reg [8:0]  exp16;
    reg [9:0]  mant16;
    reg        round_carry;
    reg [22:0] shifted;

    // always @(*) begin
    //     $display("exp: %b, mant: %b", exp, mant);
    //     $display("exp16: %b, mant16: %b", exp16, mant16);  
    // end
    always @(*) begin
    // Extract single precision fields
    sign = fp32[31];
    exp  = fp32[30:23];
    mant = fp32[22:0];
    // Default flags
    is_nan = 1'b0;
    is_inf = 1'b0;
    is_denorm = 1'b0;

    // Special cases: NaN and Infinity
    if(exp == 8'hFF) begin
        if(mant != 0) begin
            // NaN: use fp16 = {sign, all ones exponent, quiet NaN payload}
            fp16   = {sign, 5'b11111, 10'h200};
            is_nan = 1'b1;
            end else begin
            // Infinity
            fp16   = {sign, 5'b11111, 10'h0};
            is_inf = 1'b1;
        end
    end
    else begin
        
        // 四舍五入单元：取 fp32 23位中的位[22:13]，
        // 以位12为round位，11和10:0为sticky位
        round_carry = mant[12] & (mant[11] | (|mant[10:0]));
        {round_carry, mant16} = mant[22:13] + round_carry;
        
        // 若加法产生进位，再右移一位，且指数加1
        
        if(round_carry) begin
            mant16 = mant16 >> 1;
            exp16 = exp - 8'd112 + 1'b1;
        end else begin
            exp16 = exp - 8'd112;
        end
        
        if(exp16[8]) begin
            shifted = mant >> (1 - exp16);
            mant16 = shifted[22:13];
            fp16 = {sign, 5'b0, mant16};
            is_denorm = 1'b1;
        end
        else if(exp16 > 6'h1E) begin
            fp16 = {sign, 5'b11111, 10'h0};
            is_inf = 1'b1;
        // 下溢：包括零和亚正常数
        end else begin
        // 正常数
            fp16 = {sign, exp16[4:0], mant16};
        end
    end
    end

endmodule
