module BRAM_wrapper_src3(
    clk,
    rst_n,
    // 16组bce信号
    bce0, bce1, bce2, bce3, bce4, bce5, bce6, bce7,
    bce8, bce9, bce10, bce11, bce12, bce13, bce14, bce15,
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

input bwren0, bwren1, bwren2, bwren3, bwren4, bwren5, bwren6, bwren7;
input bwren8, bwren9, bwren10, bwren11, bwren12, bwren13, bwren14, bwren15;

input [3:0] addr0, addr1, addr2, addr3, addr4, addr5, addr6, addr7;
input [3:0] addr8, addr9, addr10, addr11, addr12, addr13, addr14, addr15;

input [31:0] bwdata0, bwdata1, bwdata2, bwdata3, bwdata4, bwdata5, bwdata6, bwdata7;
input [31:0] bwdata8, bwdata9, bwdata10, bwdata11, bwdata12, bwdata13, bwdata14, bwdata15;

output [31:0] brdata0, brdata1, brdata2, brdata3, brdata4, brdata5, brdata6, brdata7;
output [31:0] brdata8, brdata9, brdata10, brdata11, brdata12, brdata13, brdata14, brdata15;

output brvalid0, brvalid1, brvalid2, brvalid3, brvalid4, brvalid5, brvalid6, brvalid7;
output brvalid8, brvalid9, brvalid10, brvalid11, brvalid12, brvalid13, brvalid14, brvalid15;

// 例化16个bank_src3
bank_src3 u_bank_src3_0 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce0), .bwren(bwren0),
    .addr(addr0[2:0]), .bwdata(bwdata0),
    .brdata(brdata0), .brvalid(brvalid0)
);

bank_src3 u_bank_src3_1 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce1), .bwren(bwren1),
    .addr(addr1[2:0]), .bwdata(bwdata1),
    .brdata(brdata1), .brvalid(brvalid1)
);

bank_src3 u_bank_src3_2 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce2), .bwren(bwren2),
    .addr(addr2[2:0]), .bwdata(bwdata2),
    .brdata(brdata2), .brvalid(brvalid2)
);

bank_src3 u_bank_src3_3 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce3), .bwren(bwren3),
    .addr(addr3[2:0]), .bwdata(bwdata3),
    .brdata(brdata3), .brvalid(brvalid3)
);

bank_src3 u_bank_src3_4 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce4), .bwren(bwren4),
    .addr(addr4[2:0]), .bwdata(bwdata4),
    .brdata(brdata4), .brvalid(brvalid4)
);

bank_src3 u_bank_src3_5 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce5), .bwren(bwren5),
    .addr(addr5[2:0]), .bwdata(bwdata5),
    .brdata(brdata5), .brvalid(brvalid5)
);

bank_src3 u_bank_src3_6 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce6), .bwren(bwren6),
    .addr(addr6[2:0]), .bwdata(bwdata6),
    .brdata(brdata6), .brvalid(brvalid6)
);

bank_src3 u_bank_src3_7 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce7), .bwren(bwren7),
    .addr(addr7[2:0]), .bwdata(bwdata7),
    .brdata(brdata7), .brvalid(brvalid7)
);

bank_src3 u_bank_src3_8 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce8), .bwren(bwren8),
    .addr(addr8[2:0]), .bwdata(bwdata8),
    .brdata(brdata8), .brvalid(brvalid8)
);

bank_src3 u_bank_src3_9 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce9), .bwren(bwren9),
    .addr(addr9[2:0]), .bwdata(bwdata9),
    .brdata(brdata9), .brvalid(brvalid9)
);

bank_src3 u_bank_src3_10 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce10), .bwren(bwren10),
    .addr(addr10[2:0]), .bwdata(bwdata10),
    .brdata(brdata10), .brvalid(brvalid10)
);

bank_src3 u_bank_src3_11 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce11), .bwren(bwren11),
    .addr(addr11[2:0]), .bwdata(bwdata11),
    .brdata(brdata11), .brvalid(brvalid11)
);

bank_src3 u_bank_src3_12 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce12), .bwren(bwren12),
    .addr(addr12[2:0]), .bwdata(bwdata12),
    .brdata(brdata12), .brvalid(brvalid12)
);

bank_src3 u_bank_src3_13 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce13), .bwren(bwren13),
    .addr(addr13[2:0]), .bwdata(bwdata13),
    .brdata(brdata13), .brvalid(brvalid13)
);

bank_src3 u_bank_src3_14 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce14), .bwren(bwren14),
    .addr(addr14[2:0]), .bwdata(bwdata14),
    .brdata(brdata14), .brvalid(brvalid14)
);

bank_src3 u_bank_src3_15 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce15), .bwren(bwren15),
    .addr(addr15[2:0]), .bwdata(bwdata15),
    .brdata(brdata15), .brvalid(brvalid15)
);

endmodule
