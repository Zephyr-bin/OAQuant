module BRAM_wrapper_middle(
    clk,
    rst_n,
    // 16组bce信号
    bce0, bce1, bce2, bce3, bce4, bce5, bce6, bce7,
    bce8, bce9, bce10, bce11, bce12, bce13, bce14, bce15,
    // 16组mod信号
    mod0, mod1, mod2, mod3, mod4, mod5, mod6, mod7,
    mod8, mod9, mod10, mod11, mod12, mod13, mod14, mod15,
    // 16组bwren信号
    bwren0, bwren1, bwren2, bwren3, bwren4, bwren5, bwren6, bwren7,
    bwren8, bwren9, bwren10, bwren11, bwren12, bwren13, bwren14, bwren15,
    // 16组addr信号
    addr0, addr1, addr2, addr3, addr4, addr5, addr6, addr7,
    addr8, addr9, addr10, addr11, addr12, addr13, addr14, addr15,
    // 16组bwdata信号
    bwdata0, bwdata1, bwdata2, bwdata3, bwdata4, bwdata5, bwdata6, bwdata7,
    bwdata8, bwdata9, bwdata10, bwdata11, bwdata12, bwdata13, bwdata14, bwdata15,
    // 16组brdata信号
    brdata0, brdata1, brdata2, brdata3, brdata4, brdata5, brdata6, brdata7,
    brdata8, brdata9, brdata10, brdata11, brdata12, brdata13, brdata14, brdata15,
    // 16组brvalid信号
    brvalid0, brvalid1, brvalid2, brvalid3, brvalid4, brvalid5, brvalid6, brvalid7,
    brvalid8, brvalid9, brvalid10, brvalid11, brvalid12, brvalid13, brvalid14, brvalid15
);

input clk;
input rst_n;

input bce0, bce1, bce2, bce3, bce4, bce5, bce6, bce7;
input bce8, bce9, bce10, bce11, bce12, bce13, bce14, bce15;

input [1:0] mod0, mod1, mod2, mod3, mod4, mod5, mod6, mod7;
input [1:0] mod8, mod9, mod10, mod11, mod12, mod13, mod14, mod15;

input bwren0, bwren1, bwren2, bwren3, bwren4, bwren5, bwren6, bwren7;
input bwren8, bwren9, bwren10, bwren11, bwren12, bwren13, bwren14, bwren15;

input [3:0] addr0, addr1, addr2, addr3, addr4, addr5, addr6, addr7;
input [3:0] addr8, addr9, addr10, addr11, addr12, addr13, addr14, addr15;

input [127:0] bwdata0, bwdata1, bwdata2, bwdata3, bwdata4, bwdata5, bwdata6, bwdata7;
input [127:0] bwdata8, bwdata9, bwdata10, bwdata11, bwdata12, bwdata13, bwdata14, bwdata15;

wire [127:0] brdata0_t, brdata1_t, brdata2_t, brdata3_t, brdata4_t, brdata5_t, brdata6_t, brdata7_t;
wire [127:0] brdata8_t, brdata9_t, brdata10_t, brdata11_t, brdata12_t, brdata13_t, brdata14_t, brdata15_t;

output [31:0] brdata0, brdata1, brdata2, brdata3, brdata4, brdata5, brdata6, brdata7;
output [31:0] brdata8, brdata9, brdata10, brdata11, brdata12, brdata13, brdata14, brdata15;

output brvalid0, brvalid1, brvalid2, brvalid3, brvalid4, brvalid5, brvalid6, brvalid7;
output brvalid8, brvalid9, brvalid10, brvalid11, brvalid12, brvalid13, brvalid14, brvalid15;

// 例化16个bank_src1
bank_src1 u_bank_middle_0 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce0), .mod(mod0), .bwren(bwren0),
    .addr(addr0), .bwdata(bwdata0),
    .brdata(brdata0_t), .brvalid(brvalid0)
);

bank_src1 u_bank_middle_1 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce1), .mod(mod1), .bwren(bwren1),
    .addr(addr1), .bwdata(bwdata1),
    .brdata(brdata1_t), .brvalid(brvalid1)
);

bank_src1 u_bank_middle_2 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce2), .mod(mod2), .bwren(bwren2),
    .addr(addr2), .bwdata(bwdata2),
    .brdata(brdata2_t), .brvalid(brvalid2)
);

bank_src1 u_bank_middle_3 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce3), .mod(mod3), .bwren(bwren3),
    .addr(addr3), .bwdata(bwdata3),
    .brdata(brdata3_t), .brvalid(brvalid3)
);

bank_src1 u_bank_middle_4 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce4), .mod(mod4), .bwren(bwren4),
    .addr(addr4), .bwdata(bwdata4),
    .brdata(brdata4_t), .brvalid(brvalid4)
);

bank_src1 u_bank_middle_5 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce5), .mod(mod5), .bwren(bwren5),
    .addr(addr5), .bwdata(bwdata5),
    .brdata(brdata5_t), .brvalid(brvalid5)
);

bank_src1 u_bank_middle_6 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce6), .mod(mod6), .bwren(bwren6),
    .addr(addr6), .bwdata(bwdata6),
    .brdata(brdata6_t), .brvalid(brvalid6)
);

bank_src1 u_bank_middle_7 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce7), .mod(mod7), .bwren(bwren7),
    .addr(addr7), .bwdata(bwdata7),
    .brdata(brdata7_t), .brvalid(brvalid7)
);

bank_src1 u_bank_middle_8 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce8), .mod(mod8), .bwren(bwren8),
    .addr(addr8), .bwdata(bwdata8),
    .brdata(brdata8_t), .brvalid(brvalid8)
);

bank_src1 u_bank_middle_9 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce9), .mod(mod9), .bwren(bwren9),
    .addr(addr9), .bwdata(bwdata9),
    .brdata(brdata9_t), .brvalid(brvalid9)
);

bank_src1 u_bank_middle_10 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce10), .mod(mod10), .bwren(bwren10),
    .addr(addr10), .bwdata(bwdata10),
    .brdata(brdata10_t), .brvalid(brvalid10)
);

bank_src1 u_bank_middle_11 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce11), .mod(mod11), .bwren(bwren11),
    .addr(addr11), .bwdata(bwdata11),
    .brdata(brdata11_t), .brvalid(brvalid11)
);

bank_src1 u_bank_middle_12 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce12), .mod(mod12), .bwren(bwren12),
    .addr(addr12), .bwdata(bwdata12),
    .brdata(brdata12_t), .brvalid(brvalid12)
);

bank_src1 u_bank_middle_13 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce13), .mod(mod13), .bwren(bwren13),
    .addr(addr13), .bwdata(bwdata13),
    .brdata(brdata13_t), .brvalid(brvalid13)
);

bank_src1 u_bank_middle_14 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce14), .mod(mod14), .bwren(bwren14),
    .addr(addr14), .bwdata(bwdata14),
    .brdata(brdata14_t), .brvalid(brvalid14)
);

bank_src1 u_bank_middle_15 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce15), .mod(mod15), .bwren(bwren15),
    .addr(addr15), .bwdata(bwdata15),
    .brdata(brdata15_t), .brvalid(brvalid15)
);

assign brdata0 = brdata0_t[31:0];
assign brdata1 = brdata1_t[31:0];
assign brdata2 = brdata2_t[31:0];
assign brdata3 = brdata3_t[31:0];   
assign brdata4 = brdata4_t[31:0];
assign brdata5 = brdata5_t[31:0];
assign brdata6 = brdata6_t[31:0];
assign brdata7 = brdata7_t[31:0];
assign brdata8 = brdata8_t[31:0];
assign brdata9 = brdata9_t[31:0];
assign brdata10 = brdata10_t[31:0];
assign brdata11 = brdata11_t[31:0];
assign brdata12 = brdata12_t[31:0];
assign brdata13 = brdata13_t[31:0];
assign brdata14 = brdata14_t[31:0];
assign brdata15 = brdata15_t[31:0];

endmodule
