module BRAM_wrapper_src1(
    clk,
    rst_n,
    // 32组bce信号
    bce0, bce1, bce2, bce3, bce4, bce5, bce6, bce7,
    bce8, bce9, bce10, bce11, bce12, bce13, bce14, bce15,
    bce16, bce17, bce18, bce19, bce20, bce21, bce22, bce23,
    bce24, bce25, bce26, bce27, bce28, bce29, bce30, bce31,
    // 32组mod信号
    mod0, mod1, mod2, mod3, mod4, mod5, mod6, mod7,
    mod8, mod9, mod10, mod11, mod12, mod13, mod14, mod15,
    mod16, mod17, mod18, mod19, mod20, mod21, mod22, mod23,
    mod24, mod25, mod26, mod27, mod28, mod29, mod30, mod31,
    // 32组bwren信号
    bwren0, bwren1, bwren2, bwren3, bwren4, bwren5, bwren6, bwren7,
    bwren8, bwren9, bwren10, bwren11, bwren12, bwren13, bwren14, bwren15,
    bwren16, bwren17, bwren18, bwren19, bwren20, bwren21, bwren22, bwren23,
    bwren24, bwren25, bwren26, bwren27, bwren28, bwren29, bwren30, bwren31,
    // 32组addr信号
    addr0, addr1, addr2, addr3, addr4, addr5, addr6, addr7,
    addr8, addr9, addr10, addr11, addr12, addr13, addr14, addr15,
    addr16, addr17, addr18, addr19, addr20, addr21, addr22, addr23,
    addr24, addr25, addr26, addr27, addr28, addr29, addr30, addr31,
    // 32组bwdata信号
    bwdata0, bwdata1, bwdata2, bwdata3, bwdata4, bwdata5, bwdata6, bwdata7,
    bwdata8, bwdata9, bwdata10, bwdata11, bwdata12, bwdata13, bwdata14, bwdata15,
    bwdata16, bwdata17, bwdata18, bwdata19, bwdata20, bwdata21, bwdata22, bwdata23,
    bwdata24, bwdata25, bwdata26, bwdata27, bwdata28, bwdata29, bwdata30, bwdata31,
    // 32组brdata信号
    brdata0, brdata1, brdata2, brdata3, brdata4, brdata5, brdata6, brdata7,
    brdata8, brdata9, brdata10, brdata11, brdata12, brdata13, brdata14, brdata15,
    brdata16, brdata17, brdata18, brdata19, brdata20, brdata21, brdata22, brdata23,
    brdata24, brdata25, brdata26, brdata27, brdata28, brdata29, brdata30, brdata31,
    // 32组brvalid信号
    brvalid0, brvalid1, brvalid2, brvalid3, brvalid4, brvalid5, brvalid6, brvalid7,
    brvalid8, brvalid9, brvalid10, brvalid11, brvalid12, brvalid13, brvalid14, brvalid15,
    brvalid16, brvalid17, brvalid18, brvalid19, brvalid20, brvalid21, brvalid22, brvalid23,
    brvalid24, brvalid25, brvalid26, brvalid27, brvalid28, brvalid29, brvalid30, brvalid31
);

input clk;
input rst_n;

input bce0, bce1, bce2, bce3, bce4, bce5, bce6, bce7;
input bce8, bce9, bce10, bce11, bce12, bce13, bce14, bce15;
input bce16, bce17, bce18, bce19, bce20, bce21, bce22, bce23;
input bce24, bce25, bce26, bce27, bce28, bce29, bce30, bce31;

input [1:0] mod0, mod1, mod2, mod3, mod4, mod5, mod6, mod7;
input [1:0] mod8, mod9, mod10, mod11, mod12, mod13, mod14, mod15;
input [1:0] mod16, mod17, mod18, mod19, mod20, mod21, mod22, mod23;
input [1:0] mod24, mod25, mod26, mod27, mod28, mod29, mod30, mod31;

input bwren0, bwren1, bwren2, bwren3, bwren4, bwren5, bwren6, bwren7;
input bwren8, bwren9, bwren10, bwren11, bwren12, bwren13, bwren14, bwren15;
input bwren16, bwren17, bwren18, bwren19, bwren20, bwren21, bwren22, bwren23;
input bwren24, bwren25, bwren26, bwren27, bwren28, bwren29, bwren30, bwren31;

input [3:0] addr0, addr1, addr2, addr3, addr4, addr5, addr6, addr7;
input [3:0] addr8, addr9, addr10, addr11, addr12, addr13, addr14, addr15;
input [3:0] addr16, addr17, addr18, addr19, addr20, addr21, addr22, addr23;
input [3:0] addr24, addr25, addr26, addr27, addr28, addr29, addr30, addr31;

input [31:0] bwdata0, bwdata1, bwdata2, bwdata3, bwdata4, bwdata5, bwdata6, bwdata7;
input [31:0] bwdata8, bwdata9, bwdata10, bwdata11, bwdata12, bwdata13, bwdata14, bwdata15;
input [31:0] bwdata16, bwdata17, bwdata18, bwdata19, bwdata20, bwdata21, bwdata22, bwdata23;
input [31:0] bwdata24, bwdata25, bwdata26, bwdata27, bwdata28, bwdata29, bwdata30, bwdata31;

output [127:0] brdata0, brdata1, brdata2, brdata3, brdata4, brdata5, brdata6, brdata7;
output [127:0] brdata8, brdata9, brdata10, brdata11, brdata12, brdata13, brdata14, brdata15;
output [127:0] brdata16, brdata17, brdata18, brdata19, brdata20, brdata21, brdata22, brdata23;
output [127:0] brdata24, brdata25, brdata26, brdata27, brdata28, brdata29, brdata30, brdata31;

output brvalid0, brvalid1, brvalid2, brvalid3, brvalid4, brvalid5, brvalid6, brvalid7;
output brvalid8, brvalid9, brvalid10, brvalid11, brvalid12, brvalid13, brvalid14, brvalid15;
output brvalid16, brvalid17, brvalid18, brvalid19, brvalid20, brvalid21, brvalid22, brvalid23;
output brvalid24, brvalid25, brvalid26, brvalid27, brvalid28, brvalid29, brvalid30, brvalid31;

// 例化32个bank_src1
bank_src1 u_bank_src1_0 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce0), .mod(mod0), .bwren(bwren0),
    .addr(addr0), .bwdata({4{bwdata0}}),
    .brdata(brdata0), .brvalid(brvalid0)
);

bank_src1 u_bank_src1_1 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce1), .mod(mod1), .bwren(bwren1),
    .addr(addr1), .bwdata({4{bwdata1}}),
    .brdata(brdata1), .brvalid(brvalid1)
);

bank_src1 u_bank_src1_2 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce2), .mod(mod2), .bwren(bwren2),
    .addr(addr2), .bwdata({4{bwdata2}}),
    .brdata(brdata2), .brvalid(brvalid2)
);

bank_src1 u_bank_src1_3 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce3), .mod(mod3), .bwren(bwren3),
    .addr(addr3), .bwdata({4{bwdata3}}),
    .brdata(brdata3), .brvalid(brvalid3)
);

bank_src1 u_bank_src1_4 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce4), .mod(mod4), .bwren(bwren4),
    .addr(addr4), .bwdata({4{bwdata4}}),
    .brdata(brdata4), .brvalid(brvalid4)
);

bank_src1 u_bank_src1_5 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce5), .mod(mod5), .bwren(bwren5),
    .addr(addr5), .bwdata({4{bwdata5}}),
    .brdata(brdata5), .brvalid(brvalid5)
);

bank_src1 u_bank_src1_6 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce6), .mod(mod6), .bwren(bwren6),
    .addr(addr6), .bwdata({4{bwdata6}}),
    .brdata(brdata6), .brvalid(brvalid6)
);

bank_src1 u_bank_src1_7 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce7), .mod(mod7), .bwren(bwren7),
    .addr(addr7), .bwdata({4{bwdata7}}),
    .brdata(brdata7), .brvalid(brvalid7)
);

bank_src1 u_bank_src1_8 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce8), .mod(mod8), .bwren(bwren8),
    .addr(addr8), .bwdata({4{bwdata8}}),
    .brdata(brdata8), .brvalid(brvalid8)
);

bank_src1 u_bank_src1_9 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce9), .mod(mod9), .bwren(bwren9),
    .addr(addr9), .bwdata({4{bwdata9}}),
    .brdata(brdata9), .brvalid(brvalid9)
);

bank_src1 u_bank_src1_10 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce10), .mod(mod10), .bwren(bwren10),
    .addr(addr10), .bwdata({4{bwdata10}}),
    .brdata(brdata10), .brvalid(brvalid10)
);

bank_src1 u_bank_src1_11 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce11), .mod(mod11), .bwren(bwren11),
    .addr(addr11), .bwdata({4{bwdata11}}),
    .brdata(brdata11), .brvalid(brvalid11)
);

bank_src1 u_bank_src1_12 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce12), .mod(mod12), .bwren(bwren12),
    .addr(addr12), .bwdata({4{bwdata12}}),
    .brdata(brdata12), .brvalid(brvalid12)
);

bank_src1 u_bank_src1_13 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce13), .mod(mod13), .bwren(bwren13),
    .addr(addr13), .bwdata({4{bwdata13}}),
    .brdata(brdata13), .brvalid(brvalid13)
);

bank_src1 u_bank_src1_14 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce14), .mod(mod14), .bwren(bwren14),
    .addr(addr14), .bwdata({4{bwdata14}}),
    .brdata(brdata14), .brvalid(brvalid14)
);

bank_src1 u_bank_src1_15 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce15), .mod(mod15), .bwren(bwren15),
    .addr(addr15), .bwdata({4{bwdata15}}),
    .brdata(brdata15), .brvalid(brvalid15)
);

bank_src1 u_bank_src1_16 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce16), .mod(mod16), .bwren(bwren16),
    .addr(addr16), .bwdata({4{bwdata16}}),
    .brdata(brdata16), .brvalid(brvalid16)
);

bank_src1 u_bank_src1_17 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce17), .mod(mod17), .bwren(bwren17),
    .addr(addr17), .bwdata({4{bwdata17}}),
    .brdata(brdata17), .brvalid(brvalid17)
);

bank_src1 u_bank_src1_18 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce18), .mod(mod18), .bwren(bwren18),
    .addr(addr18), .bwdata({4{bwdata18}}),
    .brdata(brdata18), .brvalid(brvalid18)
);

bank_src1 u_bank_src1_19 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce19), .mod(mod19), .bwren(bwren19),
    .addr(addr19), .bwdata({4{bwdata19}}),
    .brdata(brdata19), .brvalid(brvalid19)
);

bank_src1 u_bank_src1_20 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce20), .mod(mod20), .bwren(bwren20),
    .addr(addr20), .bwdata({4{bwdata20}}),
    .brdata(brdata20), .brvalid(brvalid20)
);

bank_src1 u_bank_src1_21 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce21), .mod(mod21), .bwren(bwren21),
    .addr(addr21), .bwdata({4{bwdata21}}),
    .brdata(brdata21), .brvalid(brvalid21)
);

bank_src1 u_bank_src1_22 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce22), .mod(mod22), .bwren(bwren22),
    .addr(addr22), .bwdata({4{bwdata22}}),
    .brdata(brdata22), .brvalid(brvalid22)
);

bank_src1 u_bank_src1_23 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce23), .mod(mod23), .bwren(bwren23),
    .addr(addr23), .bwdata({4{bwdata23}}),
    .brdata(brdata23), .brvalid(brvalid23)
);

bank_src1 u_bank_src1_24 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce24), .mod(mod24), .bwren(bwren24),
    .addr(addr24), .bwdata({4{bwdata24}}),
    .brdata(brdata24), .brvalid(brvalid24)
);

bank_src1 u_bank_src1_25 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce25), .mod(mod25), .bwren(bwren25),
    .addr(addr25), .bwdata({4{bwdata25}}),
    .brdata(brdata25), .brvalid(brvalid25)
);

bank_src1 u_bank_src1_26 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce26), .mod(mod26), .bwren(bwren26),
    .addr(addr26), .bwdata({4{bwdata26}}),
    .brdata(brdata26), .brvalid(brvalid26)
);

bank_src1 u_bank_src1_27 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce27), .mod(mod27), .bwren(bwren27),
    .addr(addr27), .bwdata({4{bwdata27}}),
    .brdata(brdata27), .brvalid(brvalid27)
);

bank_src1 u_bank_src1_28 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce28), .mod(mod28), .bwren(bwren28),
    .addr(addr28), .bwdata({4{bwdata28}}),
    .brdata(brdata28), .brvalid(brvalid28)
);

bank_src1 u_bank_src1_29 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce29), .mod(mod29), .bwren(bwren29),
    .addr(addr29), .bwdata({4{bwdata29}}),
    .brdata(brdata29), .brvalid(brvalid29)
);

bank_src1 u_bank_src1_30 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce30), .mod(mod30), .bwren(bwren30),
    .addr(addr30), .bwdata({4{bwdata30}}),
    .brdata(brdata30), .brvalid(brvalid30)
);

bank_src1 u_bank_src1_31 (
    .clk(clk), .rst_n(rst_n),
    .bce(bce31), .mod(mod31), .bwren(bwren31),
    .addr(addr31), .bwdata({4{bwdata31}}),
    .brdata(brdata31), .brvalid(brvalid31)
);

endmodule
