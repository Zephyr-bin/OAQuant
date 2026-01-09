`timescale 1ns/1ps
module pe_mux_sparse (
//INPUT
//Global signals
    clk,
    rst_n,
//Signals from Main Controller
    A_pingpong_i,
    sparse_mask0_i,
//Signals from FSM
    sto_start_i,
    address_start_mul_i,
//Signals from SRAM
    brvalid0_i,
    brvalid4_i,
    brvalid8_i,
    brvalid12_i,
    brvalid16_i,
    brvalid20_i,
    brvalid24_i,
    brvalid28_i,
    brvalid32_i,
    brvalid40_i,
    brvalid96_i,
    brvalid104_i,
    //SRC1
    brdata0_i,
    brdata1_i,
    brdata2_i,
    brdata3_i,
    brdata4_i,
    brdata5_i,
    brdata6_i,
    brdata7_i,
    brdata8_i,
    brdata9_i,
    brdata10_i,
    brdata11_i,
    brdata12_i,
    brdata13_i,
    brdata14_i,
    brdata15_i,
    brdata16_i,
    brdata17_i,
    brdata18_i,
    brdata19_i,
    brdata20_i,
    brdata21_i,
    brdata22_i,
    brdata23_i,
    brdata24_i,
    brdata25_i,
    brdata26_i,
    brdata27_i,
    brdata28_i,
    brdata29_i,
    brdata30_i, 
    brdata31_i,
    brdata32_i,
    brdata33_i,
    brdata34_i,
    brdata35_i,
    brdata36_i,
    brdata37_i,
    brdata38_i,
    brdata39_i,
    brdata40_i,
    brdata41_i,
    brdata42_i,
    brdata43_i,
    brdata44_i,
    brdata45_i,
    brdata46_i,
    brdata47_i,
    brdata96_i,
    brdata97_i,
    brdata98_i,
    brdata99_i,
    brdata100_i,
    brdata101_i,
    brdata102_i,
    brdata103_i,
    brdata104_i,
    brdata105_i,
    brdata106_i,
    brdata107_i,
    brdata108_i,
    brdata109_i,
    brdata110_i,
    brdata111_i,
    //signal to pe
    pe_req_mul_o,
    last_mul_o,
    sto2pe_src1_0_o,
    sto2pe_src1_1_o,
    sto2pe_src1_2_o,
    sto2pe_src1_3_o,
    sto2pe_src1_4_o,
    sto2pe_src1_5_o,
    sto2pe_src1_6_o,
    sto2pe_src1_7_o,
    sto2pe_src1_8_o,
    sto2pe_src1_9_o,
    sto2pe_src1_10_o,
    sto2pe_src1_11_o,
    sto2pe_src1_12_o,
    sto2pe_src1_13_o,
    sto2pe_src1_14_o,
    sto2pe_src1_15_o,
    sto2pe_src1_16_o,
    sto2pe_src1_17_o,
    sto2pe_src1_18_o,
    sto2pe_src1_19_o,
    sto2pe_src1_20_o,
    sto2pe_src1_21_o,
    sto2pe_src1_22_o,
    sto2pe_src1_23_o,
    sto2pe_src1_24_o,
    sto2pe_src1_25_o,
    sto2pe_src1_26_o,
    sto2pe_src1_27_o,
    sto2pe_src1_28_o,
    sto2pe_src1_29_o,
    sto2pe_src1_30_o,
    sto2pe_src1_31_o,
    //SRC2
    sto2pe_src2_0_o,
    sto2pe_src2_1_o,
    sto2pe_src2_2_o,
    sto2pe_src2_3_o,
    sto2pe_src2_4_o,
    sto2pe_src2_5_o,
    sto2pe_src2_6_o,
    sto2pe_src2_7_o,
    sto2pe_src2_8_o,
    sto2pe_src2_9_o,
    sto2pe_src2_10_o,
    sto2pe_src2_11_o,
    sto2pe_src2_12_o,
    sto2pe_src2_13_o,
    sto2pe_src2_14_o,
    sto2pe_src2_15_o,
    sto2pe_src2_16_o,
    sto2pe_src2_17_o,
    sto2pe_src2_18_o,
    sto2pe_src2_19_o,
    sto2pe_src2_20_o,
    sto2pe_src2_21_o,
    sto2pe_src2_22_o,
    sto2pe_src2_23_o,
    sto2pe_src2_24_o,
    sto2pe_src2_25_o,
    sto2pe_src2_26_o,
    sto2pe_src2_27_o,
    sto2pe_src2_28_o,
    sto2pe_src2_29_o,
    sto2pe_src2_30_o,
    sto2pe_src2_31_o
);

//INPUT
input clk;
input rst_n;
input A_pingpong_i;
input sto_start_i;
input address_start_mul_i;
input brvalid0_i;
input brvalid4_i;
input brvalid8_i;
input brvalid12_i;
input brvalid16_i;
input brvalid20_i;
input brvalid24_i;
input brvalid28_i;
input brvalid32_i;
input brvalid40_i;
input brvalid96_i;
input brvalid104_i;
input [127:0] brdata0_i;
input [127:0] brdata1_i;
input [127:0] brdata2_i;
input [127:0] brdata3_i;
input [127:0] brdata4_i;
input [127:0] brdata5_i;
input [127:0] brdata6_i;
input [127:0] brdata7_i;
input [127:0] brdata8_i;
input [127:0] brdata9_i;
input [127:0] brdata10_i;
input [127:0] brdata11_i;
input [127:0] brdata12_i;
input [127:0] brdata13_i;
input [127:0] brdata14_i;
input [127:0] brdata15_i;
input [127:0] brdata16_i;
input [127:0] brdata17_i;
input [127:0] brdata18_i;
input [127:0] brdata19_i;
input [127:0] brdata20_i;
input [127:0] brdata21_i;
input [127:0] brdata22_i;
input [127:0] brdata23_i;
input [127:0] brdata24_i;
input [127:0] brdata25_i;
input [127:0] brdata26_i;
input [127:0] brdata27_i;
input [127:0] brdata28_i;
input [127:0] brdata29_i;
input [127:0] brdata30_i;
input [127:0] brdata31_i;
input [31:0] brdata32_i;
input [31:0] brdata33_i;
input [31:0] brdata34_i;
input [31:0] brdata35_i;
input [31:0] brdata36_i;
input [31:0] brdata37_i;
input [31:0] brdata38_i;
input [31:0] brdata39_i;
input [31:0] brdata40_i;
input [31:0] brdata41_i;
input [31:0] brdata42_i;
input [31:0] brdata43_i;
input [31:0] brdata44_i;
input [31:0] brdata45_i;
input [31:0] brdata46_i;
input [31:0] brdata47_i;
input [31:0] brdata96_i;
input [31:0] brdata97_i;
input [31:0] brdata98_i;
input [31:0] brdata99_i;
input [31:0] brdata100_i;
input [31:0] brdata101_i;
input [31:0] brdata102_i;
input [31:0] brdata103_i;
input [31:0] brdata104_i;
input [31:0] brdata105_i;
input [31:0] brdata106_i;
input [31:0] brdata107_i;
input [31:0] brdata108_i;
input [31:0] brdata109_i;
input [31:0] brdata110_i;
input [31:0] brdata111_i;
input [255:0] sparse_mask0_i;

//OUTPUT
output wire pe_req_mul_o;
output reg  last_mul_o;
output reg [31:0] sto2pe_src1_0_o;
output reg [31:0] sto2pe_src1_1_o;
output reg [31:0] sto2pe_src1_2_o;
output reg [31:0] sto2pe_src1_3_o;
output reg [31:0] sto2pe_src1_4_o;
output reg [31:0] sto2pe_src1_5_o;
output reg [31:0] sto2pe_src1_6_o;
output reg [31:0] sto2pe_src1_7_o;
output reg [31:0] sto2pe_src1_8_o;
output reg [31:0] sto2pe_src1_9_o;
output reg [31:0] sto2pe_src1_10_o;
output reg [31:0] sto2pe_src1_11_o;
output reg [31:0] sto2pe_src1_12_o;
output reg [31:0] sto2pe_src1_13_o;
output reg [31:0] sto2pe_src1_14_o;
output reg [31:0] sto2pe_src1_15_o;
output reg [31:0] sto2pe_src1_16_o;
output reg [31:0] sto2pe_src1_17_o;
output reg [31:0] sto2pe_src1_18_o;
output reg [31:0] sto2pe_src1_19_o;
output reg [31:0] sto2pe_src1_20_o;
output reg [31:0] sto2pe_src1_21_o;
output reg [31:0] sto2pe_src1_22_o;
output reg [31:0] sto2pe_src1_23_o;
output reg [31:0] sto2pe_src1_24_o;
output reg [31:0] sto2pe_src1_25_o;
output reg [31:0] sto2pe_src1_26_o;
output reg [31:0] sto2pe_src1_27_o;
output reg [31:0] sto2pe_src1_28_o;
output reg [31:0] sto2pe_src1_29_o;
output reg [31:0] sto2pe_src1_30_o;
output reg [31:0] sto2pe_src1_31_o;
output reg [31:0] sto2pe_src2_0_o; 
output reg [31:0] sto2pe_src2_1_o; 
output reg [31:0] sto2pe_src2_2_o; 
output reg [31:0] sto2pe_src2_3_o; 
output reg [31:0] sto2pe_src2_4_o; 
output reg [31:0] sto2pe_src2_5_o; 
output reg [31:0] sto2pe_src2_6_o; 
output reg [31:0] sto2pe_src2_7_o; 
output reg [31:0] sto2pe_src2_8_o; 
output reg [31:0] sto2pe_src2_9_o; 
output reg [31:0] sto2pe_src2_10_o;
output reg [31:0] sto2pe_src2_11_o;
output reg [31:0] sto2pe_src2_12_o;
output reg [31:0] sto2pe_src2_13_o;
output reg [31:0] sto2pe_src2_14_o;
output reg [31:0] sto2pe_src2_15_o;
output reg [31:0] sto2pe_src2_16_o;
output reg [31:0] sto2pe_src2_17_o;
output reg [31:0] sto2pe_src2_18_o;
output reg [31:0] sto2pe_src2_19_o;
output reg [31:0] sto2pe_src2_20_o;
output reg [31:0] sto2pe_src2_21_o;
output reg [31:0] sto2pe_src2_22_o;
output reg [31:0] sto2pe_src2_23_o;
output reg [31:0] sto2pe_src2_24_o;
output reg [31:0] sto2pe_src2_25_o;
output reg [31:0] sto2pe_src2_26_o;
output reg [31:0] sto2pe_src2_27_o;
output reg [31:0] sto2pe_src2_28_o;
output reg [31:0] sto2pe_src2_29_o;
output reg [31:0] sto2pe_src2_30_o;
output reg [31:0] sto2pe_src2_31_o;

assign pe_req_mul_o = brvalid0_i || brvalid4_i || brvalid8_i || brvalid12_i ||
                       brvalid16_i || brvalid20_i || brvalid24_i || brvalid28_i;

reg [2:0]cnt_req;
reg cnt_mul_times;
always @(posedge clk or negedge rst_n) 
begin
    if(!rst_n)
        cnt_req <= 3'b0;
    else if(pe_req_mul_o)
        cnt_req <= cnt_req + 1'b1;     
    else
        cnt_req <= 3'b0;   
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        last_mul_o <= 1'b0;
    else if(last_mul_o)
        last_mul_o <= 1'b0;
    else if(cnt_req == 3'b110)
        last_mul_o <= 1'b1;
end

always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
        cnt_mul_times <= 1'b0;
    else if(sto_start_i)
        cnt_mul_times <= 1'b0;
    else if(address_start_mul_i)
        cnt_mul_times <= ~cnt_mul_times;
end

reg [127:0] brdata0;
reg [127:0] brdata1;
reg [127:0] brdata2;
reg [127:0] brdata3;

always @(*)
begin
    case(cnt_req)
        3'b000,3'b001:
        begin
            brdata0 = A_pingpong_i ? brdata16_i : brdata0_i;
            brdata1 = A_pingpong_i ? brdata17_i : brdata1_i;
            brdata2 = A_pingpong_i ? brdata18_i : brdata2_i;
            brdata3 = A_pingpong_i ? brdata19_i : brdata3_i;
        end
        3'b010,3'b011:
        begin
            brdata0 = A_pingpong_i ? brdata20_i : brdata4_i;
            brdata1 = A_pingpong_i ? brdata21_i : brdata5_i;
            brdata2 = A_pingpong_i ? brdata22_i : brdata6_i;
            brdata3 = A_pingpong_i ? brdata23_i : brdata7_i;
        end
        3'b100,3'b101:
        begin
            brdata0 = A_pingpong_i ? brdata24_i : brdata8_i;
            brdata1 = A_pingpong_i ? brdata25_i : brdata9_i;
            brdata2 = A_pingpong_i ? brdata26_i : brdata10_i;
            brdata3 = A_pingpong_i ? brdata27_i : brdata11_i;
        end
        3'b110,3'b111:
        begin
            brdata0 = A_pingpong_i ? brdata28_i : brdata12_i;
            brdata1 = A_pingpong_i ? brdata29_i : brdata13_i;
            brdata2 = A_pingpong_i ? brdata30_i : brdata14_i;
            brdata3 = A_pingpong_i ? brdata31_i : brdata15_i;
        end
        default:
        begin
            brdata0 = 128'b0;
            brdata1 = 128'b0;
            brdata2 = 128'b0;
            brdata3 = 128'b0;
        end
    endcase
end

reg [15:0] sparse_mask0_r;
reg [15:0] sparse_mask1_r;
reg [15:0] sparse_mask2_r;
reg [15:0] sparse_mask3_r;
reg [15:0] sparse_mask4_r;
reg [15:0] sparse_mask5_r;
reg [15:0] sparse_mask6_r;
reg [15:0] sparse_mask7_r;
always @(posedge clk or negedge rst_n)
begin
    if(!rst_n)
    begin
        sparse_mask0_r <= 16'b0;
        sparse_mask1_r <= 16'b0;
        sparse_mask2_r <= 16'b0;
        sparse_mask3_r <= 16'b0;
        sparse_mask4_r <= 16'b0;
        sparse_mask5_r <= 16'b0;
        sparse_mask6_r <= 16'b0;
        sparse_mask7_r <= 16'b0;
    end
    else if(pe_req_mul_o && cnt_req[0])
    begin
        sparse_mask0_r <= sparse_mask0_r >> 4;
        sparse_mask1_r <= sparse_mask1_r >> 4;
        sparse_mask2_r <= sparse_mask2_r >> 4;
        sparse_mask3_r <= sparse_mask3_r >> 4;
        sparse_mask4_r <= sparse_mask4_r >> 4;
        sparse_mask5_r <= sparse_mask5_r >> 4;
        sparse_mask6_r <= sparse_mask6_r >> 4;
        sparse_mask7_r <= sparse_mask7_r >> 4;
    end
    else if(!pe_req_mul_o && !cnt_mul_times) //行存储转为列存储（8列）
    begin
        sparse_mask0_r <=  {sparse_mask0_i[240],sparse_mask0_i[224],sparse_mask0_i[208],sparse_mask0_i[192],
                            sparse_mask0_i[176],sparse_mask0_i[160],sparse_mask0_i[144],sparse_mask0_i[128],
                            sparse_mask0_i[112],sparse_mask0_i[96],sparse_mask0_i[80],sparse_mask0_i[64],
                            sparse_mask0_i[48],sparse_mask0_i[32],sparse_mask0_i[16],sparse_mask0_i[0]};
        sparse_mask1_r <=  {sparse_mask0_i[241],sparse_mask0_i[225],sparse_mask0_i[209],sparse_mask0_i[193],
                            sparse_mask0_i[177],sparse_mask0_i[161],sparse_mask0_i[145],sparse_mask0_i[129],
                            sparse_mask0_i[113],sparse_mask0_i[97],sparse_mask0_i[81],sparse_mask0_i[65],
                            sparse_mask0_i[49],sparse_mask0_i[33],sparse_mask0_i[17],sparse_mask0_i[1]};
        sparse_mask2_r <=  {sparse_mask0_i[242],sparse_mask0_i[226],sparse_mask0_i[210],sparse_mask0_i[194],
                            sparse_mask0_i[178],sparse_mask0_i[162],sparse_mask0_i[146],sparse_mask0_i[130],
                            sparse_mask0_i[114],sparse_mask0_i[98],sparse_mask0_i[82],sparse_mask0_i[66],
                            sparse_mask0_i[50],sparse_mask0_i[34],sparse_mask0_i[18],sparse_mask0_i[2]};
        sparse_mask3_r <=  {sparse_mask0_i[243],sparse_mask0_i[227],sparse_mask0_i[211],sparse_mask0_i[195],
                            sparse_mask0_i[179],sparse_mask0_i[163],sparse_mask0_i[147],sparse_mask0_i[131],
                            sparse_mask0_i[115],sparse_mask0_i[99],sparse_mask0_i[83],sparse_mask0_i[67],
                            sparse_mask0_i[51],sparse_mask0_i[35],sparse_mask0_i[19],sparse_mask0_i[3]};
        sparse_mask4_r <=  {sparse_mask0_i[244],sparse_mask0_i[228],sparse_mask0_i[212],sparse_mask0_i[196],
                            sparse_mask0_i[180],sparse_mask0_i[164],sparse_mask0_i[148],sparse_mask0_i[132],
                            sparse_mask0_i[116],sparse_mask0_i[100],sparse_mask0_i[84],sparse_mask0_i[68],
                            sparse_mask0_i[52],sparse_mask0_i[36],sparse_mask0_i[20],sparse_mask0_i[4]};
        sparse_mask5_r <=  {sparse_mask0_i[245],sparse_mask0_i[229],sparse_mask0_i[213],sparse_mask0_i[197],
                            sparse_mask0_i[181],sparse_mask0_i[165],sparse_mask0_i[149],sparse_mask0_i[133],
                            sparse_mask0_i[117],sparse_mask0_i[101],sparse_mask0_i[85],sparse_mask0_i[69],
                            sparse_mask0_i[53],sparse_mask0_i[37],sparse_mask0_i[21],sparse_mask0_i[5]}; 
        sparse_mask6_r <=  {sparse_mask0_i[246],sparse_mask0_i[230],sparse_mask0_i[214],sparse_mask0_i[198],
                            sparse_mask0_i[182],sparse_mask0_i[166],sparse_mask0_i[150],sparse_mask0_i[134],
                            sparse_mask0_i[118],sparse_mask0_i[102],sparse_mask0_i[86],sparse_mask0_i[70],
                            sparse_mask0_i[54],sparse_mask0_i[38],sparse_mask0_i[22],sparse_mask0_i[6]};
        sparse_mask7_r <=  {sparse_mask0_i[247],sparse_mask0_i[231],sparse_mask0_i[215],sparse_mask0_i[199],
                            sparse_mask0_i[183],sparse_mask0_i[167],sparse_mask0_i[151],sparse_mask0_i[135],
                            sparse_mask0_i[119],sparse_mask0_i[103],sparse_mask0_i[87],sparse_mask0_i[71],
                            sparse_mask0_i[55],sparse_mask0_i[39],sparse_mask0_i[23],sparse_mask0_i[7]};   
    end
    else if(pe_req_mul_o && cnt_mul_times)
    begin
        sparse_mask0_r <= {sparse_mask0_i[248],sparse_mask0_i[232],sparse_mask0_i[216],sparse_mask0_i[200],
                           sparse_mask0_i[184],sparse_mask0_i[168],sparse_mask0_i[152],sparse_mask0_i[136],
                           sparse_mask0_i[120],sparse_mask0_i[104],sparse_mask0_i[88],sparse_mask0_i[72],
                           sparse_mask0_i[56],sparse_mask0_i[40],sparse_mask0_i[24],sparse_mask0_i[8]};
        sparse_mask1_r <= {sparse_mask0_i[249],sparse_mask0_i[233],sparse_mask0_i[217],sparse_mask0_i[201],
                           sparse_mask0_i[185],sparse_mask0_i[169],sparse_mask0_i[153],sparse_mask0_i[137],
                           sparse_mask0_i[121],sparse_mask0_i[105],sparse_mask0_i[89],sparse_mask0_i[73],
                           sparse_mask0_i[57],sparse_mask0_i[41],sparse_mask0_i[25],sparse_mask0_i[9]};
        sparse_mask2_r <= {sparse_mask0_i[250],sparse_mask0_i[234],sparse_mask0_i[218],sparse_mask0_i[202],
                           sparse_mask0_i[186],sparse_mask0_i[170],sparse_mask0_i[154],sparse_mask0_i[138],
                           sparse_mask0_i[122],sparse_mask0_i[106],sparse_mask0_i[90],sparse_mask0_i[74],
                           sparse_mask0_i[58],sparse_mask0_i[42],sparse_mask0_i[26],sparse_mask0_i[10]};
        sparse_mask3_r <= {sparse_mask0_i[251],sparse_mask0_i[235],sparse_mask0_i[219],sparse_mask0_i[203],
                           sparse_mask0_i[187],sparse_mask0_i[171],sparse_mask0_i[155],sparse_mask0_i[139],
                           sparse_mask0_i[123],sparse_mask0_i[107],sparse_mask0_i[91],sparse_mask0_i[75],
                           sparse_mask0_i[59],sparse_mask0_i[43],sparse_mask0_i[27],sparse_mask0_i[11]};
        sparse_mask4_r <= {sparse_mask0_i[252],sparse_mask0_i[236],sparse_mask0_i[220],sparse_mask0_i[204],
                           sparse_mask0_i[188],sparse_mask0_i[172],sparse_mask0_i[156],sparse_mask0_i[140],
                           sparse_mask0_i[124],sparse_mask0_i[108],sparse_mask0_i[92],sparse_mask0_i[76],
                           sparse_mask0_i[60],sparse_mask0_i[44],sparse_mask0_i[28],sparse_mask0_i[12]};
        sparse_mask5_r <= {sparse_mask0_i[253],sparse_mask0_i[237],sparse_mask0_i[221],sparse_mask0_i[205],
                           sparse_mask0_i[189],sparse_mask0_i[173],sparse_mask0_i[157],sparse_mask0_i[141],
                           sparse_mask0_i[125],sparse_mask0_i[109],sparse_mask0_i[93],sparse_mask0_i[77],
                           sparse_mask0_i[61],sparse_mask0_i[45],sparse_mask0_i[29],sparse_mask0_i[13]};
        sparse_mask6_r <= {sparse_mask0_i[254],sparse_mask0_i[238],sparse_mask0_i[222],sparse_mask0_i[206],
                           sparse_mask0_i[190],sparse_mask0_i[174],sparse_mask0_i[158],sparse_mask0_i[142],
                           sparse_mask0_i[126],sparse_mask0_i[110],sparse_mask0_i[94],sparse_mask0_i[78],
                           sparse_mask0_i[62],sparse_mask0_i[46],sparse_mask0_i[30],sparse_mask0_i[14]};
        sparse_mask7_r <= {sparse_mask0_i[255],sparse_mask0_i[239],sparse_mask0_i[223],sparse_mask0_i[207],
                           sparse_mask0_i[191],sparse_mask0_i[175],sparse_mask0_i[159],sparse_mask0_i[143],
                           sparse_mask0_i[127],sparse_mask0_i[111],sparse_mask0_i[95],sparse_mask0_i[79],
                           sparse_mask0_i[63],sparse_mask0_i[47],sparse_mask0_i[31],sparse_mask0_i[15]};
    end
end
always @(*)
begin
    case(sparse_mask0_r[3:0])
        4'b0011: 
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_0_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_8_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_16_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_24_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default: 
        begin
            sto2pe_src1_0_o = 32'b0;
            sto2pe_src1_8_o = 32'b0;
            sto2pe_src1_16_o = 32'b0;
            sto2pe_src1_24_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask1_r[3:0])
        3'b0011:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        3'b0101:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        3'b1001:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        3'b0110:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        3'b1010:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        3'b1100:
        begin
            sto2pe_src1_1_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_9_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_17_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_25_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_1_o = 32'b0;
            sto2pe_src1_9_o = 32'b0;
            sto2pe_src1_17_o = 32'b0;
            sto2pe_src1_25_o = 32'b0;
        end
    endcase
end

always @(*) 
begin
    case(sparse_mask2_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_2_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_10_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_18_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_26_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_2_o = 32'b0;
            sto2pe_src1_10_o = 32'b0;
            sto2pe_src1_18_o = 32'b0;
            sto2pe_src1_26_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask3_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_3_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_11_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_19_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_27_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_3_o = 32'b0;
            sto2pe_src1_11_o = 32'b0;
            sto2pe_src1_19_o = 32'b0;
            sto2pe_src1_27_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask4_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_4_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_12_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_20_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_28_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_4_o = 32'b0;
            sto2pe_src1_12_o = 32'b0;
            sto2pe_src1_20_o = 32'b0;
            sto2pe_src1_28_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask5_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_5_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_13_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_21_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_29_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_5_o = 32'b0;
            sto2pe_src1_13_o = 32'b0;
            sto2pe_src1_21_o = 32'b0;
            sto2pe_src1_29_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask6_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_6_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_14_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_22_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_30_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_6_o = 32'b0;
            sto2pe_src1_14_o = 32'b0;
            sto2pe_src1_22_o = 32'b0;
            sto2pe_src1_30_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case(sparse_mask7_r[3:0])
        4'b0011:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata1[31:0] : brdata0[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata1[63:32] : brdata0[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata1[95:64] : brdata0[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata1[127:96] : brdata0[127:96];
        end
        4'b0101:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata2[31:0] : brdata0[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata2[63:32] : brdata0[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata2[95:64] : brdata0[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata2[127:96] : brdata0[127:96];
        end
        4'b1001:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata3[31:0] : brdata0[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata3[63:32] : brdata0[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata3[95:64] : brdata0[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata3[127:96] : brdata0[127:96];
        end
        4'b0110:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata2[31:0] : brdata1[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata2[63:32] : brdata1[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata2[95:64] : brdata1[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata2[127:96] : brdata1[127:96];
        end
        4'b1010:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata3[31:0] : brdata1[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata3[63:32] : brdata1[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata3[95:64] : brdata1[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata3[127:96] : brdata1[127:96];
        end
        4'b1100:
        begin
            sto2pe_src1_7_o = cnt_req[0] ? brdata3[31:0] : brdata2[31:0];
            sto2pe_src1_15_o = cnt_req[0] ? brdata3[63:32] : brdata2[63:32];
            sto2pe_src1_23_o = cnt_req[0] ? brdata3[95:64] : brdata2[95:64];
            sto2pe_src1_31_o = cnt_req[0] ? brdata3[127:96] : brdata2[127:96];
        end
        default:
        begin
            sto2pe_src1_7_o = 32'b0;
            sto2pe_src1_15_o = 32'b0;
            sto2pe_src1_23_o = 32'b0;
            sto2pe_src1_31_o = 32'b0;
        end
    endcase
end

always @(*)
begin
    case({brvalid32_i,brvalid40_i,brvalid96_i,brvalid104_i})
    4'b1000:
    begin
        sto2pe_src2_0_o =  brdata32_i;
        sto2pe_src2_1_o =  brdata33_i;
        sto2pe_src2_2_o =  brdata34_i;
        sto2pe_src2_3_o =  brdata35_i;
        sto2pe_src2_4_o =  brdata36_i;
        sto2pe_src2_5_o =  brdata37_i;
        sto2pe_src2_6_o =  brdata38_i;
        sto2pe_src2_7_o =  brdata39_i;
        sto2pe_src2_8_o =  brdata32_i;
        sto2pe_src2_9_o =  brdata33_i;
        sto2pe_src2_10_o = brdata34_i;
        sto2pe_src2_11_o = brdata35_i;
        sto2pe_src2_12_o = brdata36_i;
        sto2pe_src2_13_o = brdata37_i;
        sto2pe_src2_14_o = brdata38_i;
        sto2pe_src2_15_o = brdata39_i;
        sto2pe_src2_16_o = brdata32_i;
        sto2pe_src2_17_o = brdata33_i;
        sto2pe_src2_18_o = brdata34_i;
        sto2pe_src2_19_o = brdata35_i;
        sto2pe_src2_20_o = brdata36_i;
        sto2pe_src2_21_o = brdata37_i;
        sto2pe_src2_22_o = brdata38_i;
        sto2pe_src2_23_o = brdata39_i;
        sto2pe_src2_24_o = brdata32_i;
        sto2pe_src2_25_o = brdata33_i;
        sto2pe_src2_26_o = brdata34_i;
        sto2pe_src2_27_o = brdata35_i;
        sto2pe_src2_28_o = brdata36_i;
        sto2pe_src2_29_o = brdata37_i;
        sto2pe_src2_30_o = brdata38_i;
        sto2pe_src2_31_o = brdata39_i;
    end
    4'b0100:
    begin
        sto2pe_src2_0_o =  brdata40_i;
        sto2pe_src2_1_o =  brdata41_i;
        sto2pe_src2_2_o =  brdata42_i;
        sto2pe_src2_3_o =  brdata43_i;
        sto2pe_src2_4_o =  brdata44_i;
        sto2pe_src2_5_o =  brdata45_i;
        sto2pe_src2_6_o =  brdata46_i;
        sto2pe_src2_7_o =  brdata47_i;
        sto2pe_src2_8_o =  brdata40_i;
        sto2pe_src2_9_o =  brdata41_i;
        sto2pe_src2_10_o = brdata42_i;
        sto2pe_src2_11_o = brdata43_i;
        sto2pe_src2_12_o = brdata44_i;
        sto2pe_src2_13_o = brdata45_i;
        sto2pe_src2_14_o = brdata46_i;
        sto2pe_src2_15_o = brdata47_i;
        sto2pe_src2_16_o = brdata40_i;
        sto2pe_src2_17_o = brdata41_i;
        sto2pe_src2_18_o = brdata42_i;
        sto2pe_src2_19_o = brdata43_i;
        sto2pe_src2_20_o = brdata44_i;
        sto2pe_src2_21_o = brdata45_i;
        sto2pe_src2_22_o = brdata46_i;
        sto2pe_src2_23_o = brdata47_i;
        sto2pe_src2_24_o = brdata40_i;
        sto2pe_src2_25_o = brdata41_i;
        sto2pe_src2_26_o = brdata42_i;
        sto2pe_src2_27_o = brdata43_i;
        sto2pe_src2_28_o = brdata44_i;
        sto2pe_src2_29_o = brdata45_i;
        sto2pe_src2_30_o = brdata46_i;
        sto2pe_src2_31_o = brdata47_i;        
    end
    4'b0010:
    begin
        sto2pe_src2_0_o =  brdata96_i;
        sto2pe_src2_1_o =  brdata97_i;
        sto2pe_src2_2_o =  brdata98_i;
        sto2pe_src2_3_o =  brdata99_i;
        sto2pe_src2_4_o =  brdata100_i;
        sto2pe_src2_5_o =  brdata101_i;
        sto2pe_src2_6_o =  brdata102_i;
        sto2pe_src2_7_o =  brdata103_i;
        sto2pe_src2_8_o =  brdata96_i;
        sto2pe_src2_9_o =  brdata97_i;
        sto2pe_src2_10_o = brdata98_i;
        sto2pe_src2_11_o = brdata99_i;
        sto2pe_src2_12_o = brdata100_i;
        sto2pe_src2_13_o = brdata101_i;
        sto2pe_src2_14_o = brdata102_i;
        sto2pe_src2_15_o = brdata103_i;
        sto2pe_src2_16_o = brdata96_i;
        sto2pe_src2_17_o = brdata97_i;
        sto2pe_src2_18_o = brdata98_i;
        sto2pe_src2_19_o = brdata99_i;
        sto2pe_src2_20_o = brdata100_i;
        sto2pe_src2_21_o = brdata101_i;
        sto2pe_src2_22_o = brdata102_i;
        sto2pe_src2_23_o = brdata103_i;
        sto2pe_src2_24_o = brdata96_i;
        sto2pe_src2_25_o = brdata97_i;
        sto2pe_src2_26_o = brdata98_i;
        sto2pe_src2_27_o = brdata99_i;
        sto2pe_src2_28_o = brdata100_i;
        sto2pe_src2_29_o = brdata101_i;
        sto2pe_src2_30_o = brdata102_i;
        sto2pe_src2_31_o = brdata103_i;        
    end
    4'b0001:
    begin
        sto2pe_src2_0_o =  brdata104_i;
        sto2pe_src2_1_o =  brdata105_i;
        sto2pe_src2_2_o =  brdata106_i;
        sto2pe_src2_3_o =  brdata107_i;
        sto2pe_src2_4_o =  brdata108_i;
        sto2pe_src2_5_o =  brdata109_i;
        sto2pe_src2_6_o =  brdata110_i;
        sto2pe_src2_7_o =  brdata111_i;
        sto2pe_src2_8_o =  brdata104_i;
        sto2pe_src2_9_o =  brdata105_i;
        sto2pe_src2_10_o = brdata106_i;
        sto2pe_src2_11_o = brdata107_i;
        sto2pe_src2_12_o = brdata108_i;
        sto2pe_src2_13_o = brdata109_i;
        sto2pe_src2_14_o = brdata110_i;
        sto2pe_src2_15_o = brdata111_i;
        sto2pe_src2_16_o = brdata104_i;
        sto2pe_src2_17_o = brdata105_i;
        sto2pe_src2_18_o = brdata106_i;
        sto2pe_src2_19_o = brdata107_i;
        sto2pe_src2_20_o = brdata108_i;
        sto2pe_src2_21_o = brdata109_i;
        sto2pe_src2_22_o = brdata110_i;
        sto2pe_src2_23_o = brdata111_i;
        sto2pe_src2_24_o = brdata104_i;
        sto2pe_src2_25_o = brdata105_i;
        sto2pe_src2_26_o = brdata106_i;
        sto2pe_src2_27_o = brdata107_i;
        sto2pe_src2_28_o = brdata108_i;
        sto2pe_src2_29_o = brdata109_i;
        sto2pe_src2_30_o = brdata110_i;
        sto2pe_src2_31_o = brdata111_i;        
    end
    default:
    begin
        sto2pe_src2_0_o =  32'b0;
        sto2pe_src2_1_o =  32'b0;
        sto2pe_src2_2_o =  32'b0;
        sto2pe_src2_3_o =  32'b0;
        sto2pe_src2_4_o =  32'b0;
        sto2pe_src2_5_o =  32'b0;
        sto2pe_src2_6_o =  32'b0;
        sto2pe_src2_7_o =  32'b0;
        sto2pe_src2_8_o =  32'b0;
        sto2pe_src2_9_o =  32'b0;
        sto2pe_src2_10_o = 32'b0;
        sto2pe_src2_11_o = 32'b0;
        sto2pe_src2_12_o = 32'b0;
        sto2pe_src2_13_o = 32'b0;
        sto2pe_src2_14_o = 32'b0;
        sto2pe_src2_15_o = 32'b0;
        sto2pe_src2_16_o = 32'b0;
        sto2pe_src2_17_o = 32'b0;
        sto2pe_src2_18_o = 32'b0;
        sto2pe_src2_19_o = 32'b0;
        sto2pe_src2_20_o = 32'b0;
        sto2pe_src2_21_o = 32'b0;
        sto2pe_src2_22_o = 32'b0;
        sto2pe_src2_23_o = 32'b0;
        sto2pe_src2_24_o = 32'b0;
        sto2pe_src2_25_o = 32'b0;
        sto2pe_src2_26_o = 32'b0;
        sto2pe_src2_27_o = 32'b0;
        sto2pe_src2_28_o = 32'b0;
        sto2pe_src2_29_o = 32'b0;
        sto2pe_src2_30_o = 32'b0;
        sto2pe_src2_31_o = 32'b0;        
    end
    endcase
end
endmodule