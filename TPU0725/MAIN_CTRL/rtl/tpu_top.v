module tpu_top(
    clk,
    rst_n,

    //apb interface
    apb_paddr_i,
    apb_penable_i,
    apb_pwrite_i,
    apb_pwdata_i,
    apb_psel_i,   

    // AXI4 Interface
    ///////////////////////
    arid, 
    araddr, 
    arlen,
    arsize, 
    arburst, 
    arvalid,
    arready,
    rid, 
    rdata, 
    rresp,
    rlast, 
    rvalid, 
    rready,

    awid, 
    awaddr, 
    awlen,
    awsize, 
    awburst,
    awvalid,
    awready,
    wdata, 
    wstrb, 
    wlast,
    wvalid, 
    wready,

    bid, 
    bresp, 
    bvalid,
    bready,


    //output
    tpu_finish_o,
    apb_pready,
    //异常
    exception_flag,
    exception_type
);

input clk;
input rst_n;

input [31:0] apb_paddr_i;
input apb_penable_i;
input apb_pwrite_i;
input [31:0] apb_pwdata_i;
input apb_psel_i;

output tpu_finish_o;
output apb_pready;
output reg exception_flag;
output reg [1:0] exception_type;
// AXI4 Interface
///////////////////////
output wire [3:0]   arid;
output wire [31:0]  araddr;
output wire [7:0]   arlen;
output wire [2:0]   arsize; 
output wire [1:0]   arburst; 
output wire         arvalid;
input  wire         arready;
input  wire [3:0]   rid; 
input  wire [255:0] rdata;
input  wire [1:0]   rresp;
input  wire         rlast; 
input  wire         rvalid; 
output wire         rready;

output wire [3:0]   awid;
output wire [31:0]  awaddr;
output wire [7:0]   awlen;
output wire [2:0]   awsize; 
output wire [1:0]   awburst;
output wire         awvalid;
input  wire         awready;
output wire [255:0] wdata;
output wire [31:0]  wstrb;
output wire         wlast;
output wire         wvalid;
input wire          wready;

input  wire [3:0]   bid;
input  wire [1:0]   bresp; 
input  wire         bvalid;
output wire         bready;

wire [15:0] dma_port_mask;
wire [2:0]  res_trans_cnt;


wire exception_flag_wire;
wire [1:0] exception_type_wire;
wire          dma_ack;
wire          dma_finish;
wire          res_dma_ack;
wire          res_dma_finish;
wire          first_start;
wire          src_trans_start;
wire          res_trans_start;
wire [1:0]    src_state;
wire          res_en;
wire          src_dma_trans_valid;

wire          src_finish; //transfer finished
wire          res_finish; //transfer finished
wire [255:0]  src_data;

wire [31:0]    prdata;
wire           pready;
wire           pslverr;
wire [2:0]     cfg_precision;
wire [1:0]     cfg_matrix_dim;
wire           cfg_start;
wire           cfg_mixed_precision;
wire [31:0]    cfg_addr_a;
wire [31:0]    cfg_addr_b;
wire [31:0]    cfg_addr_c;
wire [31:0]    cfg_addr_mask;
wire           cfg_is_sparse;
wire [31:0]    cfg_addr_mask_r;
wire           cfg_is_sparse_r;

wire [31:0]    cfg_addr_out;
wire  [1:0]     cfg_matrix_dim_r;
wire [3:0]      to_dma_sparse_bwaddr;
//to bram
wire [3:0]     sto_to_bram_raddr0;
wire [3:0]     sto_to_bram_raddr1;
wire [3:0]     sto_to_bram_raddr2;
wire [3:0]     sto_to_bram_raddr3;
wire [3:0]     sto_to_bram_raddr4;
wire [3:0]     sto_to_bram_raddr5;
wire [3:0]     sto_to_bram_raddr6;
wire [3:0]     sto_to_bram_raddr7;
wire [3:0]     sto_to_bram_raddr8;
wire [3:0]     sto_to_bram_raddr9;
wire [3:0]     sto_to_bram_raddr10;
wire [3:0]     sto_to_bram_raddr11;
wire [3:0]     sto_to_bram_raddr12;
wire [3:0]     sto_to_bram_raddr13;
wire [3:0]     sto_to_bram_raddr14;
wire [3:0]     sto_to_bram_raddr15;
wire [3:0]     sto_to_bram_raddr16;
wire [3:0]     sto_to_bram_raddr17;
wire [3:0]     sto_to_bram_raddr18;
wire [3:0]     sto_to_bram_raddr19;
wire [3:0]     sto_to_bram_raddr20;
wire [3:0]     sto_to_bram_raddr21;
wire [3:0]     sto_to_bram_raddr22;
wire [3:0]     sto_to_bram_raddr23;
wire [3:0]     sto_to_bram_raddr24;
wire [3:0]     sto_to_bram_raddr25;
wire [3:0]     sto_to_bram_raddr26;
wire [3:0]     sto_to_bram_raddr27;
wire [3:0]     sto_to_bram_raddr28;
wire [3:0]     sto_to_bram_raddr29;
wire [3:0]     sto_to_bram_raddr30;
wire [3:0]     sto_to_bram_raddr31;
wire [3:0]     sto_to_bram_raddr32;
wire [3:0]     sto_to_bram_raddr33;
wire [3:0]     sto_to_bram_raddr34;
wire [3:0]     sto_to_bram_raddr35;
wire [3:0]     sto_to_bram_raddr36;
wire [3:0]     sto_to_bram_raddr37;
wire [3:0]     sto_to_bram_raddr38;
wire [3:0]     sto_to_bram_raddr39;
wire [3:0]     sto_to_bram_raddr40;
wire [3:0]     sto_to_bram_raddr41;
wire [3:0]     sto_to_bram_raddr42;
wire [3:0]     sto_to_bram_raddr43;
wire [3:0]     sto_to_bram_raddr44;
wire [3:0]     sto_to_bram_raddr45;
wire [3:0]     sto_to_bram_raddr46;
wire [3:0]     sto_to_bram_raddr47;
wire [3:0]     sto_to_bram_raddr48;
wire [3:0]     sto_to_bram_raddr49;
wire [3:0]     sto_to_bram_raddr50;
wire [3:0]     sto_to_bram_raddr51;
wire [3:0]     sto_to_bram_raddr52;
wire [3:0]     sto_to_bram_raddr53;
wire [3:0]     sto_to_bram_raddr54;
wire [3:0]     sto_to_bram_raddr55;
wire [3:0]     sto_to_bram_raddr56;
wire [3:0]     sto_to_bram_raddr57;
wire [3:0]     sto_to_bram_raddr58;
wire [3:0]     sto_to_bram_raddr59;
wire [3:0]     sto_to_bram_raddr60;
wire [3:0]     sto_to_bram_raddr61;
wire [3:0]     sto_to_bram_raddr62;
wire [3:0]     sto_to_bram_raddr63;
wire [3:0]     sto_to_bram_raddr64;
wire [3:0]     sto_to_bram_raddr65;
wire [3:0]     sto_to_bram_raddr66;
wire [3:0]     sto_to_bram_raddr67;
wire [3:0]     sto_to_bram_raddr68;
wire [3:0]     sto_to_bram_raddr69;
wire [3:0]     sto_to_bram_raddr70;
wire [3:0]     sto_to_bram_raddr71;
wire [3:0]     sto_to_bram_raddr72;
wire [3:0]     sto_to_bram_raddr73;
wire [3:0]     sto_to_bram_raddr74;
wire [3:0]     sto_to_bram_raddr75;
wire [3:0]     sto_to_bram_raddr76;
wire [3:0]     sto_to_bram_raddr77;
wire [3:0]     sto_to_bram_raddr78;
wire [3:0]     sto_to_bram_raddr79;

wire [3:0]     dma_to_bram_raddr80;
wire [3:0]     dma_to_bram_raddr81;
wire [3:0]     dma_to_bram_raddr82;
wire [3:0]     dma_to_bram_raddr83;
wire [3:0]     dma_to_bram_raddr84;
wire [3:0]     dma_to_bram_raddr85;
wire [3:0]     dma_to_bram_raddr86;
wire [3:0]     dma_to_bram_raddr87;
wire [3:0]     dma_to_bram_raddr88;
wire [3:0]     dma_to_bram_raddr89;
wire [3:0]     dma_to_bram_raddr90;
wire [3:0]     dma_to_bram_raddr91;
wire [3:0]     dma_to_bram_raddr92;
wire [3:0]     dma_to_bram_raddr93;
wire [3:0]     dma_to_bram_raddr94;
wire [3:0]     dma_to_bram_raddr95;
wire [3:0]     dma_to_bram_raddr96;
wire [3:0]     dma_to_bram_raddr97;
wire [3:0]     dma_to_bram_raddr98;
wire [3:0]     dma_to_bram_raddr99;
wire [3:0]     dma_to_bram_raddr100;
wire [3:0]     dma_to_bram_raddr101;
wire [3:0]     dma_to_bram_raddr102;
wire [3:0]     dma_to_bram_raddr103;
wire [3:0]     dma_to_bram_raddr104;
wire [3:0]     dma_to_bram_raddr105;
wire [3:0]     dma_to_bram_raddr106;
wire [3:0]     dma_to_bram_raddr107;
wire [3:0]     dma_to_bram_raddr108;
wire [3:0]     dma_to_bram_raddr109;
wire [3:0]     dma_to_bram_raddr110;
wire [3:0]     dma_to_bram_raddr111;

wire [3:0]     dma_to_bram_waddr96;
wire [3:0]     dma_to_bram_waddr97;
wire [3:0]     dma_to_bram_waddr98;
wire [3:0]     dma_to_bram_waddr99;
wire [3:0]     dma_to_bram_waddr100;
wire [3:0]     dma_to_bram_waddr101;
wire [3:0]     dma_to_bram_waddr102;
wire [3:0]     dma_to_bram_waddr103;
wire [3:0]     dma_to_bram_waddr104;
wire [3:0]     dma_to_bram_waddr105;
wire [3:0]     dma_to_bram_waddr106;
wire [3:0]     dma_to_bram_waddr107;
wire [3:0]     dma_to_bram_waddr108;
wire [3:0]     dma_to_bram_waddr109;
wire [3:0]     dma_to_bram_waddr110;
wire [3:0]     dma_to_bram_waddr111;

wire [3:0]     dma_to_bram_waddr0;
wire [3:0]     dma_to_bram_waddr1;
wire [3:0]     dma_to_bram_waddr2;
wire [3:0]     dma_to_bram_waddr3;
wire [3:0]     dma_to_bram_waddr4;
wire [3:0]     dma_to_bram_waddr5;
wire [3:0]     dma_to_bram_waddr6;
wire [3:0]     dma_to_bram_waddr7;
wire [3:0]     dma_to_bram_waddr8;
wire [3:0]     dma_to_bram_waddr9;
wire [3:0]     dma_to_bram_waddr10;
wire [3:0]     dma_to_bram_waddr11;
wire [3:0]     dma_to_bram_waddr12;
wire [3:0]     dma_to_bram_waddr13;
wire [3:0]     dma_to_bram_waddr14;
wire [3:0]     dma_to_bram_waddr15;
wire [3:0]     dma_to_bram_waddr16;
wire [3:0]     dma_to_bram_waddr17;
wire [3:0]     dma_to_bram_waddr18;
wire [3:0]     dma_to_bram_waddr19;
wire [3:0]     dma_to_bram_waddr20;
wire [3:0]     dma_to_bram_waddr21;
wire [3:0]     dma_to_bram_waddr22;
wire [3:0]     dma_to_bram_waddr23;
wire [3:0]     dma_to_bram_waddr24;
wire [3:0]     dma_to_bram_waddr25;
wire [3:0]     dma_to_bram_waddr26;
wire [3:0]     dma_to_bram_waddr27;
wire [3:0]     dma_to_bram_waddr28;
wire [3:0]     dma_to_bram_waddr29;
wire [3:0]     dma_to_bram_waddr30;
wire [3:0]     dma_to_bram_waddr31;
wire [3:0]     dma_to_bram_waddr32;
wire [3:0]     dma_to_bram_waddr33;
wire [3:0]     dma_to_bram_waddr34;
wire [3:0]     dma_to_bram_waddr35;
wire [3:0]     dma_to_bram_waddr36;
wire [3:0]     dma_to_bram_waddr37;
wire [3:0]     dma_to_bram_waddr38;
wire [3:0]     dma_to_bram_waddr39;
wire [3:0]     dma_to_bram_waddr40;
wire [3:0]     dma_to_bram_waddr41;
wire [3:0]     dma_to_bram_waddr42;
wire [3:0]     dma_to_bram_waddr43;
wire [3:0]     dma_to_bram_waddr44;
wire [3:0]     dma_to_bram_waddr45;
wire [3:0]     dma_to_bram_waddr46;
wire [3:0]     dma_to_bram_waddr47;
wire [3:0]     dma_to_bram_waddr48;
wire [3:0]     dma_to_bram_waddr49;
wire [3:0]     dma_to_bram_waddr50;
wire [3:0]     dma_to_bram_waddr51;
wire [3:0]     dma_to_bram_waddr52;
wire [3:0]     dma_to_bram_waddr53;
wire [3:0]     dma_to_bram_waddr54;
wire [3:0]     dma_to_bram_waddr55;
wire [3:0]     dma_to_bram_waddr56;
wire [3:0]     dma_to_bram_waddr57;
wire [3:0]     dma_to_bram_waddr58;
wire [3:0]     dma_to_bram_waddr59;
wire [3:0]     dma_to_bram_waddr60;
wire [3:0]     dma_to_bram_waddr61;
wire [3:0]     dma_to_bram_waddr62;
wire [3:0]     dma_to_bram_waddr63;

wire [3:0]     sto_to_bram_waddr64;
wire [3:0]     sto_to_bram_waddr65;
wire [3:0]     sto_to_bram_waddr66;
wire [3:0]     sto_to_bram_waddr67;
wire [3:0]     sto_to_bram_waddr68;
wire [3:0]     sto_to_bram_waddr69;
wire [3:0]     sto_to_bram_waddr70;
wire [3:0]     sto_to_bram_waddr71;
wire [3:0]     sto_to_bram_waddr72;
wire [3:0]     sto_to_bram_waddr73;
wire [3:0]     sto_to_bram_waddr74;
wire [3:0]     sto_to_bram_waddr75;
wire [3:0]     sto_to_bram_waddr76;
wire [3:0]     sto_to_bram_waddr77;
wire [3:0]     sto_to_bram_waddr78;
wire [3:0]     sto_to_bram_waddr79;
wire [3:0]     sto_to_bram_waddr80;
wire [3:0]     sto_to_bram_waddr81;
wire [3:0]     sto_to_bram_waddr82;
wire [3:0]     sto_to_bram_waddr83;
wire [3:0]     sto_to_bram_waddr84;
wire [3:0]     sto_to_bram_waddr85;
wire [3:0]     sto_to_bram_waddr86;
wire [3:0]     sto_to_bram_waddr87;
wire [3:0]     sto_to_bram_waddr88;
wire [3:0]     sto_to_bram_waddr89;
wire [3:0]     sto_to_bram_waddr90;
wire [3:0]     sto_to_bram_waddr91;
wire [3:0]     sto_to_bram_waddr92;
wire [3:0]     sto_to_bram_waddr93;
wire [3:0]     sto_to_bram_waddr94;
wire [3:0]     sto_to_bram_waddr95;
wire [3:0]     sto_to_bram_waddr96;
wire [3:0]     sto_to_bram_waddr97;
wire [3:0]     sto_to_bram_waddr98;
wire [3:0]     sto_to_bram_waddr99;
wire [3:0]     sto_to_bram_waddr100;
wire [3:0]     sto_to_bram_waddr101;
wire [3:0]     sto_to_bram_waddr102;
wire [3:0]     sto_to_bram_waddr103;
wire [3:0]     sto_to_bram_waddr104;
wire [3:0]     sto_to_bram_waddr105;
wire [3:0]     sto_to_bram_waddr106;
wire [3:0]     sto_to_bram_waddr107;
wire [3:0]     sto_to_bram_waddr108;
wire [3:0]     sto_to_bram_waddr109;
wire [3:0]     sto_to_bram_waddr110;
wire [3:0]     sto_to_bram_waddr111;

wire [3:0]     sto_to_bram_raddr96;
wire [3:0]     sto_to_bram_raddr97;
wire [3:0]     sto_to_bram_raddr98;
wire [3:0]     sto_to_bram_raddr99;
wire [3:0]     sto_to_bram_raddr100;
wire [3:0]     sto_to_bram_raddr101;
wire [3:0]     sto_to_bram_raddr102;
wire [3:0]     sto_to_bram_raddr103;
wire [3:0]     sto_to_bram_raddr104;
wire [3:0]     sto_to_bram_raddr105;
wire [3:0]     sto_to_bram_raddr106;
wire [3:0]     sto_to_bram_raddr107;
wire [3:0]     sto_to_bram_raddr108;
wire [3:0]     sto_to_bram_raddr109;
wire [3:0]     sto_to_bram_raddr110;
wire [3:0]     sto_to_bram_raddr111;

wire           sto_to_bram_bce0;
wire           sto_to_bram_bce1;
wire           sto_to_bram_bce2;
wire           sto_to_bram_bce3;
wire           sto_to_bram_bce4;
wire           sto_to_bram_bce5;
wire           sto_to_bram_bce6;
wire           sto_to_bram_bce7;
wire           sto_to_bram_bce8;
wire           sto_to_bram_bce9;
wire           sto_to_bram_bce10;
wire           sto_to_bram_bce11;
wire           sto_to_bram_bce12;
wire           sto_to_bram_bce13;
wire           sto_to_bram_bce14;
wire           sto_to_bram_bce15;
wire           sto_to_bram_bce16;
wire           sto_to_bram_bce17;
wire           sto_to_bram_bce18;
wire           sto_to_bram_bce19;
wire           sto_to_bram_bce20;
wire           sto_to_bram_bce21;
wire           sto_to_bram_bce22;
wire           sto_to_bram_bce23;
wire           sto_to_bram_bce24;
wire           sto_to_bram_bce25;
wire           sto_to_bram_bce26;
wire           sto_to_bram_bce27;
wire           sto_to_bram_bce28;
wire           sto_to_bram_bce29;
wire           sto_to_bram_bce30;
wire           sto_to_bram_bce31;
wire           sto_to_bram_bce32;
wire           sto_to_bram_bce33;
wire           sto_to_bram_bce34;
wire           sto_to_bram_bce35;
wire           sto_to_bram_bce36;
wire           sto_to_bram_bce37;
wire           sto_to_bram_bce38;
wire           sto_to_bram_bce39;
wire           sto_to_bram_bce40;
wire           sto_to_bram_bce41;
wire           sto_to_bram_bce42;
wire           sto_to_bram_bce43;
wire           sto_to_bram_bce44;
wire           sto_to_bram_bce45;
wire           sto_to_bram_bce46;
wire           sto_to_bram_bce47;
wire           sto_to_bram_bce48;
wire           sto_to_bram_bce49;
wire           sto_to_bram_bce50;
wire           sto_to_bram_bce51;
wire           sto_to_bram_bce52;
wire           sto_to_bram_bce53;
wire           sto_to_bram_bce54;
wire           sto_to_bram_bce55;
wire           sto_to_bram_bce56;
wire           sto_to_bram_bce57;
wire           sto_to_bram_bce58;
wire           sto_to_bram_bce59;
wire           sto_to_bram_bce60;
wire           sto_to_bram_bce61;
wire           sto_to_bram_bce62;
wire           sto_to_bram_bce63;
wire           sto_to_bram_bce80;
wire           sto_to_bram_bce81;
wire           sto_to_bram_bce82;
wire           sto_to_bram_bce83;
wire           sto_to_bram_bce84;
wire           sto_to_bram_bce85;
wire           sto_to_bram_bce86;
wire           sto_to_bram_bce87;
wire           sto_to_bram_bce88;
wire           sto_to_bram_bce89;
wire           sto_to_bram_bce90;
wire           sto_to_bram_bce91;
wire           sto_to_bram_bce92;
wire           sto_to_bram_bce93;
wire           sto_to_bram_bce94;
wire           sto_to_bram_bce95;
wire           sto_to_bram_bce96;
wire           sto_to_bram_bce97;
wire           sto_to_bram_bce98;
wire           sto_to_bram_bce99;
wire           sto_to_bram_bce100;
wire           sto_to_bram_bce101;
wire           sto_to_bram_bce102;
wire           sto_to_bram_bce103;
wire           sto_to_bram_bce104;
wire           sto_to_bram_bce105;
wire           sto_to_bram_bce106;
wire           sto_to_bram_bce107;
wire           sto_to_bram_bce108;
wire           sto_to_bram_bce109;
wire           sto_to_bram_bce110;
wire           sto_to_bram_bce111;

wire           dma_to_bram_bce0;
wire           dma_to_bram_bce1;
wire           dma_to_bram_bce2;
wire           dma_to_bram_bce3;
wire           dma_to_bram_bce4;
wire           dma_to_bram_bce5;
wire           dma_to_bram_bce6;
wire           dma_to_bram_bce7;
wire           dma_to_bram_bce8;
wire           dma_to_bram_bce9;
wire           dma_to_bram_bce10;
wire           dma_to_bram_bce11;
wire           dma_to_bram_bce12;
wire           dma_to_bram_bce13;
wire           dma_to_bram_bce14;
wire           dma_to_bram_bce15;
wire           dma_to_bram_bce16;
wire           dma_to_bram_bce17;
wire           dma_to_bram_bce18;
wire           dma_to_bram_bce19;
wire           dma_to_bram_bce20;
wire           dma_to_bram_bce21;
wire           dma_to_bram_bce22;
wire           dma_to_bram_bce23;
wire           dma_to_bram_bce24;
wire           dma_to_bram_bce25;
wire           dma_to_bram_bce26;
wire           dma_to_bram_bce27;
wire           dma_to_bram_bce28;
wire           dma_to_bram_bce29;
wire           dma_to_bram_bce30;
wire           dma_to_bram_bce31;
wire           dma_to_bram_bce32;
wire           dma_to_bram_bce33;
wire           dma_to_bram_bce34;
wire           dma_to_bram_bce35;
wire           dma_to_bram_bce36;
wire           dma_to_bram_bce37;
wire           dma_to_bram_bce38;
wire           dma_to_bram_bce39;
wire           dma_to_bram_bce40;
wire           dma_to_bram_bce41;
wire           dma_to_bram_bce42;
wire           dma_to_bram_bce43;
wire           dma_to_bram_bce44;
wire           dma_to_bram_bce45;
wire           dma_to_bram_bce46;
wire           dma_to_bram_bce47;
wire           dma_to_bram_bce48;
wire           dma_to_bram_bce49;
wire           dma_to_bram_bce50;
wire           dma_to_bram_bce51;
wire           dma_to_bram_bce52;
wire           dma_to_bram_bce53;
wire           dma_to_bram_bce54;
wire           dma_to_bram_bce55;
wire           dma_to_bram_bce56;
wire           dma_to_bram_bce57;
wire           dma_to_bram_bce58;
wire           dma_to_bram_bce59;
wire           dma_to_bram_bce60;
wire           dma_to_bram_bce61;
wire           dma_to_bram_bce62;
wire           dma_to_bram_bce63;
wire           dma_to_bram_bce80;
wire           dma_to_bram_bce81;
wire           dma_to_bram_bce82;
wire           dma_to_bram_bce83;
wire           dma_to_bram_bce84;
wire           dma_to_bram_bce85;
wire           dma_to_bram_bce86;
wire           dma_to_bram_bce87;
wire           dma_to_bram_bce88;
wire           dma_to_bram_bce89;
wire           dma_to_bram_bce90;
wire           dma_to_bram_bce91;
wire           dma_to_bram_bce92;
wire           dma_to_bram_bce93;
wire           dma_to_bram_bce94;
wire           dma_to_bram_bce95;
wire           dma_to_bram_bce96;
wire           dma_to_bram_bce97;
wire           dma_to_bram_bce98;
wire           dma_to_bram_bce99;
wire           dma_to_bram_bce100;
wire           dma_to_bram_bce101;
wire           dma_to_bram_bce102;
wire           dma_to_bram_bce103;
wire           dma_to_bram_bce104;
wire           dma_to_bram_bce105;
wire           dma_to_bram_bce106;
wire           dma_to_bram_bce107;
wire           dma_to_bram_bce108;
wire           dma_to_bram_bce109;
wire           dma_to_bram_bce110;
wire           dma_to_bram_bce111;

wire           dma_to_bram_bwren0;
wire           dma_to_bram_bwren1;
wire           dma_to_bram_bwren2;
wire           dma_to_bram_bwren3;
wire           dma_to_bram_bwren4;
wire           dma_to_bram_bwren5;
wire           dma_to_bram_bwren6;
wire           dma_to_bram_bwren7;
wire           dma_to_bram_bwren8;
wire           dma_to_bram_bwren9;
wire           dma_to_bram_bwren10;
wire           dma_to_bram_bwren11;
wire           dma_to_bram_bwren12;
wire           dma_to_bram_bwren13;
wire           dma_to_bram_bwren14;
wire           dma_to_bram_bwren15;
wire           dma_to_bram_bwren16;
wire           dma_to_bram_bwren17;
wire           dma_to_bram_bwren18;
wire           dma_to_bram_bwren19;
wire           dma_to_bram_bwren20;
wire           dma_to_bram_bwren21;
wire           dma_to_bram_bwren22;
wire           dma_to_bram_bwren23;
wire           dma_to_bram_bwren24;
wire           dma_to_bram_bwren25;
wire           dma_to_bram_bwren26;
wire           dma_to_bram_bwren27;
wire           dma_to_bram_bwren28;
wire           dma_to_bram_bwren29;
wire           dma_to_bram_bwren30;
wire           dma_to_bram_bwren31;
wire           dma_to_bram_bwren32;
wire           dma_to_bram_bwren33;
wire           dma_to_bram_bwren34;
wire           dma_to_bram_bwren35;
wire           dma_to_bram_bwren36;
wire           dma_to_bram_bwren37;
wire           dma_to_bram_bwren38;
wire           dma_to_bram_bwren39;
wire           dma_to_bram_bwren40;
wire           dma_to_bram_bwren41;
wire           dma_to_bram_bwren42;
wire           dma_to_bram_bwren43;
wire           dma_to_bram_bwren44;
wire           dma_to_bram_bwren45;
wire           dma_to_bram_bwren46;
wire           dma_to_bram_bwren47;
wire           dma_to_bram_bwren48;
wire           dma_to_bram_bwren49;
wire           dma_to_bram_bwren50;
wire           dma_to_bram_bwren51;
wire           dma_to_bram_bwren52;
wire           dma_to_bram_bwren53;
wire           dma_to_bram_bwren54;
wire           dma_to_bram_bwren55;
wire           dma_to_bram_bwren56;
wire           dma_to_bram_bwren57;
wire           dma_to_bram_bwren58;
wire           dma_to_bram_bwren59;
wire           dma_to_bram_bwren60;
wire           dma_to_bram_bwren61;
wire           dma_to_bram_bwren62;
wire           dma_to_bram_bwren63;
wire 	       mac_start;
wire [31:0]    sto2pe_src1_0;
wire [31:0]    sto2pe_src1_1;
wire [31:0]    sto2pe_src1_2;
wire [31:0]    sto2pe_src1_3;
wire [31:0]    sto2pe_src1_4;
wire [31:0]    sto2pe_src1_5;
wire [31:0]    sto2pe_src1_6;
wire [31:0]    sto2pe_src1_7;
wire [31:0]    sto2pe_src1_8;
wire [31:0]    sto2pe_src1_9;
wire [31:0]    sto2pe_src1_10;
wire [31:0]    sto2pe_src1_11;
wire [31:0]    sto2pe_src1_12;
wire [31:0]    sto2pe_src1_13;
wire [31:0]    sto2pe_src1_14;
wire [31:0]    sto2pe_src1_15;
wire [31:0]    sto2pe_src1_16;
wire [31:0]    sto2pe_src1_17;
wire [31:0]    sto2pe_src1_18;
wire [31:0]    sto2pe_src1_19;
wire [31:0]    sto2pe_src1_20;
wire [31:0]    sto2pe_src1_21;
wire [31:0]    sto2pe_src1_22;
wire [31:0]    sto2pe_src1_23;
wire [31:0]    sto2pe_src1_24;
wire [31:0]    sto2pe_src1_25;
wire [31:0]    sto2pe_src1_26;
wire [31:0]    sto2pe_src1_27;
wire [31:0]    sto2pe_src1_28;
wire [31:0]    sto2pe_src1_29;
wire [31:0]    sto2pe_src1_30;
wire [31:0]    sto2pe_src1_31;
wire [31:0]    sto2pe_src2_0;
wire [31:0]    sto2pe_src2_1;
wire [31:0]    sto2pe_src2_2;
wire [31:0]    sto2pe_src2_3;
wire [31:0]    sto2pe_src2_4;
wire [31:0]    sto2pe_src2_5;
wire [31:0]    sto2pe_src2_6;
wire [31:0]    sto2pe_src2_7;
wire [31:0]    sto2pe_src2_8;
wire [31:0]    sto2pe_src2_9;
wire [31:0]    sto2pe_src2_10;
wire [31:0]    sto2pe_src2_11;
wire [31:0]    sto2pe_src2_12;
wire [31:0]    sto2pe_src2_13;
wire [31:0]    sto2pe_src2_14;
wire [31:0]    sto2pe_src2_15;
wire [31:0]    sto2pe_src2_16;
wire [31:0]    sto2pe_src2_17;
wire [31:0]    sto2pe_src2_18;
wire [31:0]    sto2pe_src2_19;
wire [31:0]    sto2pe_src2_20;
wire [31:0]    sto2pe_src2_21;
wire [31:0]    sto2pe_src2_22;
wire [31:0]    sto2pe_src2_23;
wire [31:0]    sto2pe_src2_24;
wire [31:0]    sto2pe_src2_25;
wire [31:0]    sto2pe_src2_26;
wire [31:0]    sto2pe_src2_27;
wire [31:0]    sto2pe_src2_28;
wire [31:0]    sto2pe_src2_29;
wire [31:0]    sto2pe_src2_30;
wire [31:0]    sto2pe_src2_31;
wire [31:0]    sto2pe_src3_0;
wire [31:0]    sto2pe_src3_1;
wire [31:0]    sto2pe_src3_2;
wire [31:0]    sto2pe_src3_3;
wire [31:0]    sto2pe_src3_4;
wire [31:0]    sto2pe_src3_5;
wire [31:0]    sto2pe_src3_6;
wire [31:0]    sto2pe_src3_7;
wire [31:0]    sto2pe_src3_8;
wire [31:0]    sto2pe_src3_9;
wire [31:0]    sto2pe_src3_10;
wire [31:0]    sto2pe_src3_11;
wire [31:0]    sto2pe_src3_12;
wire [31:0]    sto2pe_src3_13;
wire [31:0]    sto2pe_src3_14;
wire [31:0]    sto2pe_src3_15;
wire [31:0]    sto2pe_src4_0;
wire [31:0]    sto2pe_src4_1;
wire [31:0]    sto2pe_src4_2;
wire [31:0]    sto2pe_src4_3;
wire [31:0]    sto2pe_src4_4;
wire [31:0]    sto2pe_src4_5;
wire [31:0]    sto2pe_src4_6;
wire [31:0]    sto2pe_src4_7;
wire [31:0]    sto2pe_src4_8;
wire [31:0]    sto2pe_src4_9;
wire [31:0]    sto2pe_src4_10;
wire [31:0]    sto2pe_src4_11;
wire [31:0]    sto2pe_src4_12;
wire [31:0]    sto2pe_src4_13;
wire [31:0]    sto2pe_src4_14;
wire [31:0]    sto2pe_src4_15;
wire           pe_req_mul;
wire           pe_req_add;

wire [255:0]   pe_result0;
wire [255:0]   pe_result1;
wire [255:0]   pe_result2;
wire [255:0]   pe_result3;
wire [255:0]   pe_result4;
wire [255:0]   pe_result5;
wire [255:0]   pe_result6;
wire [255:0]   pe_result7;
wire [255:0]   pe_result8;
wire [255:0]   pe_result9;
wire [255:0]   pe_result10;
wire [255:0]   pe_result11;
wire [255:0]   pe_result12;
wire [255:0]   pe_result13;
wire [255:0]   pe_result14;
wire [255:0]   pe_result15;
wire [255:0]   pe_result16;
wire [255:0]   pe_result17;
wire [255:0]   pe_result18;
wire [255:0]   pe_result19;
wire [255:0]   pe_result20;
wire [255:0]   pe_result21;
wire [255:0]   pe_result22;
wire [255:0]   pe_result23;
wire [255:0]   pe_result24;
wire [255:0]   pe_result25;
wire [255:0]   pe_result26;
wire [255:0]   pe_result27;
wire [255:0]   pe_result28;
wire [255:0]   pe_result29;
wire [255:0]   pe_result30;
wire [255:0]   pe_result31;

wire [31:0]    adder_result0;
wire [31:0]    adder_result1;
wire [31:0]    adder_result2;
wire [31:0]    adder_result3;
wire [31:0]    adder_result4;
wire [31:0]    adder_result5;
wire [31:0]    adder_result6;
wire [31:0]    adder_result7;
wire [31:0]    adder_result8;
wire [31:0]    adder_result9;
wire [31:0]    adder_result10;
wire [31:0]    adder_result11;
wire [31:0]    adder_result12;
wire [31:0]    adder_result13;
wire [31:0]    adder_result14;
wire [31:0]    adder_result15;
wire           overflow_adder;
wire           underflow_adder;


wire           pe_mul_finish;
wire           pe_add_finish;
//instance bram
wire [1:0]     bram_mod_src1;
wire [1:0]     bram_mod_src1_pang;
wire [1:0]     dma_to_bram_mod_src;
wire [1:0]     dma_to_bram_mod_src2_0;
wire [1:0]     dma_to_bram_mod_src2_1;
wire [1:0]     dma_to_bram_mod_src2_2;
wire [1:0]     dma_to_bram_mod_src2_3;
wire [1:0]     dma_to_bram_mod_src2_4;
wire [1:0]     dma_to_bram_mod_src2_5;
wire [1:0]     dma_to_bram_mod_src2_6;
wire [1:0]     dma_to_bram_mod_src2_7;
wire [127:0]   sparse_mask1;
wire [127:0]   sparse_mask2;

wire [1:0]     dma_to_bram_mod_src_pang;
wire [1:0]     bram_mod_middle_ping;
wire [1:0]     bram_mod_middle_pong;
wire [1:0]     sto_to_bram_mod_src1;
wire [1:0]     sto_to_bram_mod_src2;

wire [1:0]     sto_to_bram_mod_src1_pang;

// bce signals
wire           bram_bce0;
wire           bram_bce1;
wire           bram_bce2;
wire           bram_bce3;
wire           bram_bce4;
wire           bram_bce5;
wire           bram_bce6;
wire           bram_bce7;
wire           bram_bce8;
wire           bram_bce9;
wire           bram_bce10;
wire           bram_bce11;
wire           bram_bce12;
wire           bram_bce13;
wire           bram_bce14;
wire           bram_bce15;
wire           bram_bce16;
wire           bram_bce17;
wire           bram_bce18;
wire           bram_bce19;
wire           bram_bce20;
wire           bram_bce21;
wire           bram_bce22;
wire           bram_bce23;
wire           bram_bce24;
wire           bram_bce25;
wire           bram_bce26;
wire           bram_bce27;
wire           bram_bce28;
wire           bram_bce29;
wire           bram_bce30;
wire           bram_bce31;
wire           bram_bce32;
wire           bram_bce33;
wire           bram_bce34;
wire           bram_bce35;
wire           bram_bce36;
wire           bram_bce37;
wire           bram_bce38;
wire           bram_bce39;
wire           bram_bce40;
wire           bram_bce41;
wire           bram_bce42;
wire           bram_bce43;
wire           bram_bce44;
wire           bram_bce45;
wire           bram_bce46;
wire           bram_bce47;
wire           bram_bce48;
wire           bram_bce49;
wire           bram_bce50;
wire           bram_bce51;
wire           bram_bce52;
wire           bram_bce53;
wire           bram_bce54;
wire           bram_bce55;
wire           bram_bce56;
wire           bram_bce57;
wire           bram_bce58;
wire           bram_bce59;
wire           bram_bce60;
wire           bram_bce61;
wire           bram_bce62;
wire           bram_bce63;
wire           bram_bce64;
wire           bram_bce65;
wire           bram_bce66;
wire           bram_bce67;
wire           bram_bce68;
wire           bram_bce69;
wire           bram_bce70;
wire           bram_bce71;
wire           bram_bce72;
wire           bram_bce73;
wire           bram_bce74;
wire           bram_bce75;
wire           bram_bce76;
wire           bram_bce77;
wire           bram_bce78;
wire           bram_bce79;
wire           bram_bce80;
wire           bram_bce81;
wire           bram_bce82;
wire           bram_bce83;
wire           bram_bce84;
wire           bram_bce85;
wire           bram_bce86;
wire           bram_bce87;
wire           bram_bce88;
wire           bram_bce89;
wire           bram_bce90;
wire           bram_bce91;
wire           bram_bce92;
wire           bram_bce93;
wire           bram_bce94;
wire           bram_bce95;
wire           bram_bce96;
wire           bram_bce97;
wire           bram_bce98;
wire           bram_bce99;
wire           bram_bce100;
wire           bram_bce101;
wire           bram_bce102;
wire           bram_bce103;
wire           bram_bce104;
wire           bram_bce105;
wire           bram_bce106;
wire           bram_bce107;
wire           bram_bce108;
wire           bram_bce109;
wire           bram_bce110;
wire           bram_bce111;

// bwren signals
wire           bram_bwren0;
wire           bram_bwren1;
wire           bram_bwren2;
wire           bram_bwren3;
wire           bram_bwren4;
wire           bram_bwren5;
wire           bram_bwren6;
wire           bram_bwren7;
wire           bram_bwren8;
wire           bram_bwren9;
wire           bram_bwren10;
wire           bram_bwren11;
wire           bram_bwren12;
wire           bram_bwren13;
wire           bram_bwren14;
wire           bram_bwren15;
wire           bram_bwren16;
wire           bram_bwren17;
wire           bram_bwren18;
wire           bram_bwren19;
wire           bram_bwren20;
wire           bram_bwren21;
wire           bram_bwren22;
wire           bram_bwren23;
wire           bram_bwren24;
wire           bram_bwren25;
wire           bram_bwren26;
wire           bram_bwren27;
wire           bram_bwren28;
wire           bram_bwren29;
wire           bram_bwren30;
wire           bram_bwren31;
wire           bram_bwren32;
wire           bram_bwren33;
wire           bram_bwren34;
wire           bram_bwren35;
wire           bram_bwren36;
wire           bram_bwren37;
wire           bram_bwren38;
wire           bram_bwren39;
wire           bram_bwren40;
wire           bram_bwren41;
wire           bram_bwren42;
wire           bram_bwren43;
wire           bram_bwren44;
wire           bram_bwren45;
wire           bram_bwren46;
wire           bram_bwren47;
wire           bram_bwren48;
wire           bram_bwren49;
wire           bram_bwren50;
wire           bram_bwren51;
wire           bram_bwren52;
wire           bram_bwren53;
wire           bram_bwren54;
wire           bram_bwren55;
wire           bram_bwren56;
wire           bram_bwren57;
wire           bram_bwren58;
wire           bram_bwren59;
wire           bram_bwren60;
wire           bram_bwren61;
wire           bram_bwren62;
wire           bram_bwren63;
wire           bram_bwren64;
wire           bram_bwren65;
wire           bram_bwren66;
wire           bram_bwren67;
wire           bram_bwren68;
wire           bram_bwren69;
wire           bram_bwren70;
wire           bram_bwren71;
wire           bram_bwren72;
wire           bram_bwren73;
wire           bram_bwren74;
wire           bram_bwren75;
wire           bram_bwren76;
wire           bram_bwren77;
wire           bram_bwren78;
wire           bram_bwren79;
wire           bram_bwren80;
wire           bram_bwren81;
wire           bram_bwren82;
wire           bram_bwren83;
wire           bram_bwren84;
wire           bram_bwren85;
wire           bram_bwren86;
wire           bram_bwren87;
wire           bram_bwren88;
wire           bram_bwren89;
wire           bram_bwren90;
wire           bram_bwren91;
wire           bram_bwren92;
wire           bram_bwren93;
wire           bram_bwren94;
wire           bram_bwren95;

wire           bram_bwren96;
wire           bram_bwren97;
wire           bram_bwren98;
wire           bram_bwren99;
wire           bram_bwren100;
wire           bram_bwren101;
wire           bram_bwren102;
wire           bram_bwren103;
wire           bram_bwren104;
wire           bram_bwren105;
wire           bram_bwren106;
wire           bram_bwren107;
wire           bram_bwren108;
wire           bram_bwren109;
wire           bram_bwren110;
wire           bram_bwren111;

wire           dma_to_bram_bwren96;
wire           dma_to_bram_bwren97;
wire           dma_to_bram_bwren98;
wire           dma_to_bram_bwren99;
wire           dma_to_bram_bwren100;
wire           dma_to_bram_bwren101;
wire           dma_to_bram_bwren102;
wire           dma_to_bram_bwren103;
wire           dma_to_bram_bwren104;
wire           dma_to_bram_bwren105;
wire           dma_to_bram_bwren106;
wire           dma_to_bram_bwren107;
wire           dma_to_bram_bwren108;
wire           dma_to_bram_bwren109;
wire           dma_to_bram_bwren110;
wire           dma_to_bram_bwren111;

wire           sto_to_bram_bwren80;
wire           sto_to_bram_bwren88;
wire           sto_to_bram_bwren96;
wire           sto_to_bram_bwren104;

// addr, wdata, rdata, valid signals
wire [3:0]     bram_addr0;
wire [3:0]     bram_addr1;
wire [3:0]     bram_addr2;
wire [3:0]     bram_addr3;
wire [3:0]     bram_addr4;
wire [3:0]     bram_addr5;
wire [3:0]     bram_addr6;
wire [3:0]     bram_addr7;
wire [3:0]     bram_addr8;
wire [3:0]     bram_addr9;
wire [3:0]     bram_addr10;
wire [3:0]     bram_addr11;
wire [3:0]     bram_addr12;
wire [3:0]     bram_addr13;
wire [3:0]     bram_addr14;
wire [3:0]     bram_addr15;
wire [3:0]     bram_addr16;
wire [3:0]     bram_addr17;
wire [3:0]     bram_addr18;
wire [3:0]     bram_addr19;
wire [3:0]     bram_addr20;
wire [3:0]     bram_addr21;
wire [3:0]     bram_addr22;
wire [3:0]     bram_addr23;
wire [3:0]     bram_addr24;
wire [3:0]     bram_addr25;
wire [3:0]     bram_addr26;
wire [3:0]     bram_addr27;
wire [3:0]     bram_addr28;
wire [3:0]     bram_addr29;
wire [3:0]     bram_addr30;
wire [3:0]     bram_addr31;
wire [3:0]     bram_addr32;
wire [3:0]     bram_addr33;
wire [3:0]     bram_addr34;
wire [3:0]     bram_addr35;
wire [3:0]     bram_addr36;
wire [3:0]     bram_addr37;
wire [3:0]     bram_addr38;
wire [3:0]     bram_addr39;
wire [3:0]     bram_addr40;
wire [3:0]     bram_addr41;
wire [3:0]     bram_addr42;
wire [3:0]     bram_addr43;
wire [3:0]     bram_addr44;
wire [3:0]     bram_addr45;
wire [3:0]     bram_addr46;
wire [3:0]     bram_addr47;
wire [3:0]     bram_addr48;
wire [3:0]     bram_addr49;
wire [3:0]     bram_addr50;
wire [3:0]     bram_addr51;
wire [3:0]     bram_addr52;
wire [3:0]     bram_addr53;
wire [3:0]     bram_addr54;
wire [3:0]     bram_addr55;
wire [3:0]     bram_addr56;
wire [3:0]     bram_addr57;
wire [3:0]     bram_addr58;
wire [3:0]     bram_addr59;
wire [3:0]     bram_addr60;
wire [3:0]     bram_addr61;
wire [3:0]     bram_addr62;
wire [3:0]     bram_addr63;
wire [3:0]     bram_addr64;
wire [3:0]     bram_addr65;
wire [3:0]     bram_addr66;
wire [3:0]     bram_addr67;
wire [3:0]     bram_addr68;
wire [3:0]     bram_addr69;
wire [3:0]     bram_addr70;
wire [3:0]     bram_addr71;
wire [3:0]     bram_addr72;
wire [3:0]     bram_addr73;
wire [3:0]     bram_addr74;
wire [3:0]     bram_addr75;
wire [3:0]     bram_addr76;
wire [3:0]     bram_addr77;
wire [3:0]     bram_addr78;
wire [3:0]     bram_addr79;
wire [3:0]     bram_addr80;
wire [3:0]     bram_addr81;
wire [3:0]     bram_addr82;
wire [3:0]     bram_addr83;
wire [3:0]     bram_addr84;
wire [3:0]     bram_addr85;
wire [3:0]     bram_addr86;
wire [3:0]     bram_addr87;
wire [3:0]     bram_addr88;
wire [3:0]     bram_addr89;
wire [3:0]     bram_addr90;
wire [3:0]     bram_addr91;
wire [3:0]     bram_addr92;
wire [3:0]     bram_addr93;
wire [3:0]     bram_addr94;
wire [3:0]     bram_addr95;
wire [3:0]     bram_addr96;
wire [3:0]     bram_addr97;
wire [3:0]     bram_addr98;
wire [3:0]     bram_addr99;
wire [3:0]     bram_addr100;
wire [3:0]     bram_addr101;
wire [3:0]     bram_addr102;
wire [3:0]     bram_addr103;
wire [3:0]     bram_addr104;
wire [3:0]     bram_addr105;
wire [3:0]     bram_addr106;
wire [3:0]     bram_addr107;
wire [3:0]     bram_addr108;
wire [3:0]     bram_addr109;
wire [3:0]     bram_addr110;
wire [3:0]     bram_addr111;

wire [31:0]    bram_wdata0;
wire [31:0]    bram_wdata1;
wire [31:0]    bram_wdata2;
wire [31:0]    bram_wdata3;
wire [31:0]    bram_wdata4;
wire [31:0]    bram_wdata5;
wire [31:0]    bram_wdata6;
wire [31:0]    bram_wdata7;
wire [31:0]    bram_wdata8;
wire [31:0]    bram_wdata9;
wire [31:0]    bram_wdata10;
wire [31:0]    bram_wdata11;
wire [31:0]    bram_wdata12;
wire [31:0]    bram_wdata13;
wire [31:0]    bram_wdata14;
wire [31:0]    bram_wdata15;
wire [31:0]    bram_wdata16;
wire [31:0]    bram_wdata17;
wire [31:0]    bram_wdata18;
wire [31:0]    bram_wdata19;
wire [31:0]    bram_wdata20;
wire [31:0]    bram_wdata21;
wire [31:0]    bram_wdata22;
wire [31:0]    bram_wdata23;
wire [31:0]    bram_wdata24;
wire [31:0]    bram_wdata25;
wire [31:0]    bram_wdata26;
wire [31:0]    bram_wdata27;
wire [31:0]    bram_wdata28;
wire [31:0]    bram_wdata29;
wire [31:0]    bram_wdata30;
wire [31:0]    bram_wdata31;
wire [63:0]    bram_wdata32;
wire [63:0]    bram_wdata33;
wire [63:0]    bram_wdata34;
wire [63:0]    bram_wdata35;
wire [63:0]    bram_wdata36;
wire [63:0]    bram_wdata37;
wire [63:0]    bram_wdata38;
wire [63:0]    bram_wdata39;
wire [31:0]    bram_wdata40;
wire [31:0]    bram_wdata41;
wire [31:0]    bram_wdata42;
wire [31:0]    bram_wdata43;
wire [31:0]    bram_wdata44;
wire [31:0]    bram_wdata45;
wire [31:0]    bram_wdata46;
wire [31:0]    bram_wdata47;
wire [31:0]    bram_wdata48;
wire [31:0]    bram_wdata49;
wire [31:0]    bram_wdata50;
wire [31:0]    bram_wdata51;
wire [31:0]    bram_wdata52;
wire [31:0]    bram_wdata53;
wire [31:0]    bram_wdata54;
wire [31:0]    bram_wdata55;
wire [31:0]    bram_wdata56;
wire [31:0]    bram_wdata57;
wire [31:0]    bram_wdata58;
wire [31:0]    bram_wdata59;
wire [31:0]    bram_wdata60;
wire [31:0]    bram_wdata61;
wire [31:0]    bram_wdata62;
wire [31:0]    bram_wdata63;
wire [127:0]   bram_wdata64;
wire [127:0]   bram_wdata65;
wire [127:0]   bram_wdata66;
wire [127:0]   bram_wdata67;
wire [127:0]   bram_wdata68;
wire [127:0]   bram_wdata69;
wire [127:0]   bram_wdata70;
wire [127:0]   bram_wdata71;
wire [127:0]   bram_wdata72;
wire [127:0]   bram_wdata73;
wire [127:0]   bram_wdata74;
wire [127:0]   bram_wdata75;
wire [127:0]   bram_wdata76;
wire [127:0]   bram_wdata77;
wire [127:0]   bram_wdata78;
wire [127:0]   bram_wdata79;
wire [31:0]    bram_wdata80;
wire [31:0]    bram_wdata81;
wire [31:0]    bram_wdata82;
wire [31:0]    bram_wdata83;
wire [31:0]    bram_wdata84;
wire [31:0]    bram_wdata85;
wire [31:0]    bram_wdata86;
wire [31:0]    bram_wdata87;
wire [31:0]    bram_wdata88;
wire [31:0]    bram_wdata89;
wire [31:0]    bram_wdata90;
wire [31:0]    bram_wdata91;
wire [31:0]    bram_wdata92;
wire [31:0]    bram_wdata93;
wire [31:0]    bram_wdata94;
wire [31:0]    bram_wdata95;
wire [31:0]    bram_wdata96;
wire [31:0]    bram_wdata97;
wire [31:0]    bram_wdata98;
wire [31:0]    bram_wdata99;
wire [31:0]    bram_wdata100;
wire [31:0]    bram_wdata101;
wire [31:0]    bram_wdata102;
wire [31:0]    bram_wdata103;
wire [31:0]    bram_wdata104;
wire [31:0]    bram_wdata105;
wire [31:0]    bram_wdata106;
wire [31:0]    bram_wdata107;
wire [31:0]    bram_wdata108;
wire [31:0]    bram_wdata109;
wire [31:0]    bram_wdata110;
wire [31:0]    bram_wdata111;

wire [31:0]    sto_to_bram_wdata96;
wire [31:0]    sto_to_bram_wdata97;
wire [31:0]    sto_to_bram_wdata98;
wire [31:0]    sto_to_bram_wdata99;
wire [31:0]    sto_to_bram_wdata100;
wire [31:0]    sto_to_bram_wdata101;
wire [31:0]    sto_to_bram_wdata102;
wire [31:0]    sto_to_bram_wdata103;
wire [31:0]    sto_to_bram_wdata104;
wire [31:0]    sto_to_bram_wdata105;
wire [31:0]    sto_to_bram_wdata106;
wire [31:0]    sto_to_bram_wdata107;
wire [31:0]    sto_to_bram_wdata108;
wire [31:0]    sto_to_bram_wdata109;
wire [31:0]    sto_to_bram_wdata110;
wire [31:0]    sto_to_bram_wdata111;

wire [31:0]    dma_to_bram_wdata96;
wire [31:0]    dma_to_bram_wdata97;
wire [31:0]    dma_to_bram_wdata98;
wire [31:0]    dma_to_bram_wdata99;
wire [31:0]    dma_to_bram_wdata100;
wire [31:0]    dma_to_bram_wdata101;
wire [31:0]    dma_to_bram_wdata102;
wire [31:0]    dma_to_bram_wdata103;
wire [31:0]    dma_to_bram_wdata104;
wire [31:0]    dma_to_bram_wdata105;
wire [31:0]    dma_to_bram_wdata106;
wire [31:0]    dma_to_bram_wdata107;
wire [31:0]    dma_to_bram_wdata108;
wire [31:0]    dma_to_bram_wdata109;
wire [31:0]    dma_to_bram_wdata110;
wire [31:0]    dma_to_bram_wdata111;

wire [127:0]   bram_rdata0;
wire [127:0]   bram_rdata1;
wire [127:0]   bram_rdata2;
wire [127:0]   bram_rdata3;
wire [127:0]   bram_rdata4;
wire [127:0]   bram_rdata5;
wire [127:0]   bram_rdata6;
wire [127:0]   bram_rdata7;
wire [127:0]   bram_rdata8;
wire [127:0]   bram_rdata9;
wire [127:0]   bram_rdata10;
wire [127:0]   bram_rdata11;
wire [127:0]   bram_rdata12;
wire [127:0]   bram_rdata13;
wire [127:0]   bram_rdata14;
wire [127:0]   bram_rdata15;
wire [127:0]   bram_rdata16;
wire [127:0]   bram_rdata17;
wire [127:0]   bram_rdata18;
wire [127:0]   bram_rdata19;
wire [127:0]   bram_rdata20;
wire [127:0]   bram_rdata21;
wire [127:0]   bram_rdata22;
wire [127:0]   bram_rdata23;
wire [127:0]   bram_rdata24;
wire [127:0]   bram_rdata25;
wire [127:0]   bram_rdata26;
wire [127:0]   bram_rdata27;
wire [127:0]   bram_rdata28;
wire [127:0]   bram_rdata29;
wire [127:0]   bram_rdata30;
wire [127:0]   bram_rdata31;
wire [31:0]    bram_rdata32;
wire [31:0]    bram_rdata33;
wire [31:0]    bram_rdata34;
wire [31:0]    bram_rdata35;
wire [31:0]    bram_rdata36;
wire [31:0]    bram_rdata37;
wire [31:0]    bram_rdata38;
wire [31:0]    bram_rdata39;
wire [31:0]    bram_rdata40;
wire [31:0]    bram_rdata41;
wire [31:0]    bram_rdata42;
wire [31:0]    bram_rdata43;
wire [31:0]    bram_rdata44;
wire [31:0]    bram_rdata45;
wire [31:0]    bram_rdata46;
wire [31:0]    bram_rdata47;
wire [31:0]    bram_rdata48;
wire [31:0]    bram_rdata49;
wire [31:0]    bram_rdata50;
wire [31:0]    bram_rdata51;
wire [31:0]    bram_rdata52;
wire [31:0]    bram_rdata53;
wire [31:0]    bram_rdata54;
wire [31:0]    bram_rdata55;
wire [31:0]    bram_rdata56;
wire [31:0]    bram_rdata57;
wire [31:0]    bram_rdata58;
wire [31:0]    bram_rdata59;
wire [31:0]    bram_rdata60;
wire [31:0]    bram_rdata61;
wire [31:0]    bram_rdata62;
wire [31:0]    bram_rdata63;
wire [31:0]    bram_rdata64;
wire [31:0]    bram_rdata65;
wire [31:0]    bram_rdata66;
wire [31:0]    bram_rdata67;
wire [31:0]    bram_rdata68;
wire [31:0]    bram_rdata69;
wire [31:0]    bram_rdata70;
wire [31:0]    bram_rdata71;
wire [31:0]    bram_rdata72;
wire [31:0]    bram_rdata73;
wire [31:0]    bram_rdata74;
wire [31:0]    bram_rdata75;
wire [31:0]    bram_rdata76;
wire [31:0]    bram_rdata77;
wire [31:0]    bram_rdata78;
wire [31:0]    bram_rdata79;
wire [31:0]    bram_rdata80;
wire [31:0]    bram_rdata81;
wire [31:0]    bram_rdata82;
wire [31:0]    bram_rdata83;
wire [31:0]    bram_rdata84;
wire [31:0]    bram_rdata85;
wire [31:0]    bram_rdata86;
wire [31:0]    bram_rdata87;
wire [31:0]    bram_rdata88;
wire [31:0]    bram_rdata89;
wire [31:0]    bram_rdata90;
wire [31:0]    bram_rdata91;
wire [31:0]    bram_rdata92;
wire [31:0]    bram_rdata93;
wire [31:0]    bram_rdata94;
wire [31:0]    bram_rdata95;
wire [31:0]    bram_rdata96;
wire [31:0]    bram_rdata97;
wire [31:0]    bram_rdata98;
wire [31:0]    bram_rdata99;
wire [31:0]    bram_rdata100;
wire [31:0]    bram_rdata101;
wire [31:0]    bram_rdata102;
wire [31:0]    bram_rdata103;
wire [31:0]    bram_rdata104;
wire [31:0]    bram_rdata105;
wire [31:0]    bram_rdata106;
wire [31:0]    bram_rdata107;
wire [31:0]    bram_rdata108;
wire [31:0]    bram_rdata109;
wire [31:0]    bram_rdata110;
wire [31:0]    bram_rdata111;

wire           bram_valid0;
wire           bram_valid1;
wire           bram_valid2;
wire           bram_valid3;
wire           bram_valid4;
wire           bram_valid5;
wire           bram_valid6;
wire           bram_valid7;
wire           bram_valid8;
wire           bram_valid9;
wire           bram_valid10;
wire           bram_valid11;
wire           bram_valid12;
wire           bram_valid13;
wire           bram_valid14;
wire           bram_valid15;
wire           bram_valid16;
wire           bram_valid17;
wire           bram_valid18;
wire           bram_valid19;
wire           bram_valid20;
wire           bram_valid21;
wire           bram_valid22;
wire           bram_valid23;
wire           bram_valid24;
wire           bram_valid25;
wire           bram_valid26;
wire           bram_valid27;
wire           bram_valid28;
wire           bram_valid29;
wire           bram_valid30;
wire           bram_valid31;
wire           bram_valid32;
wire           bram_valid33;
wire           bram_valid34;
wire           bram_valid35;
wire           bram_valid36;
wire           bram_valid37;
wire           bram_valid38;
wire           bram_valid39;
wire           bram_valid40;
wire           bram_valid41;
wire           bram_valid42;
wire           bram_valid43;
wire           bram_valid44;
wire           bram_valid45;
wire           bram_valid46;
wire           bram_valid47;
wire           bram_valid48;
wire           bram_valid49;
wire           bram_valid50;
wire           bram_valid51;
wire           bram_valid52;
wire           bram_valid53;
wire           bram_valid54;
wire           bram_valid55;
wire           bram_valid56;
wire           bram_valid57;
wire           bram_valid58;
wire           bram_valid59;
wire           bram_valid60;
wire           bram_valid61;
wire           bram_valid62;
wire           bram_valid63;
wire           bram_valid64;
wire           bram_valid65;
wire           bram_valid66;
wire           bram_valid67;
wire           bram_valid68;
wire           bram_valid69;
wire           bram_valid70;
wire           bram_valid71;
wire           bram_valid72;
wire           bram_valid73;
wire           bram_valid74;
wire           bram_valid75;
wire           bram_valid76;
wire           bram_valid77;
wire           bram_valid78;
wire           bram_valid79;
wire           bram_valid80;
wire           bram_valid81;
wire           bram_valid82;
wire           bram_valid83;
wire           bram_valid84;
wire           bram_valid85;
wire           bram_valid86;
wire           bram_valid87;
wire           bram_valid88;
wire           bram_valid89;
wire           bram_valid90;
wire           bram_valid91;
wire           bram_valid92;
wire           bram_valid93;
wire           bram_valid94;
wire           bram_valid95;
wire           bram_valid96;
wire           bram_valid97;
wire           bram_valid98;
wire           bram_valid99;
wire           bram_valid100;
wire           bram_valid101;
wire           bram_valid102;
wire           bram_valid103;
wire           bram_valid104;
wire           bram_valid105;
wire           bram_valid106;
wire           bram_valid107;
wire           bram_valid108;
wire           bram_valid109;
wire           bram_valid110;
wire           bram_valid111;

// fifo
wire           fifo_wr_en;
wire           fifo_rd_en;
wire [255:0]   fifo_din;
wire [255:0]   fifo_dout;
wire           fifo_empty;
wire           axi_wr_finish;
      
//from dma_controller
wire           res_finish_all;

//to dma_controller
wire           dma_trans_start_r;
wire [31:0]    cfg_addr_a_r;
wire [31:0]    cfg_addr_b_r;
wire [31:0]    cfg_addr_c_r;
wire [31:0]    cfg_addr_out_r;
wire           mixed_precision_r;

//to sto controller
wire           sto_start_r;
wire           sto_valid_r;

//to config register
wire           clear_r;

//to both dma_controller and sto controller
wire [2:0]     cfg_precision_r;   //also to pe
wire [5:0]     cfg_matrix_a_row_r;
wire [0:0]     cfg_matrix_c_col_r;
wire [5:0]     cfg_matrix_b_row_r;

wire           last_mul;
wire           sto_ack_o;
wire           sto_finish_o;
wire           sto_res_ack_o;
wire           sto_res_finish_o;
wire           src3_mix;

wire           A_pingpong;
wire           B_pingpong;
wire [1:0]     src1_pingpang;
wire [1:0]     src2_pingpang;
wire [1:0]     src3_pingpang;
wire           res_pingpong;
wire [1:0]     res_pingpang;
wire           dma_ready;

reg  [4:0]     mode_pe;
reg  [1:0]     mode_dma_sto;
wire [1:0]     mode_src2_0;
wire [1:0]     mode_src2_1;
wire [1:0]     mode_src2_2;
wire [1:0]     mode_src2_3;
wire [1:0]     mode_src2_4;
wire [1:0]     mode_src2_5;
wire [1:0]     mode_src2_6;
wire [1:0]     mode_src2_7;

assign mode_src2_0 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_0;
assign mode_src2_1 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_1;
assign mode_src2_2 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_2;
assign mode_src2_3 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_3;
assign mode_src2_4 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_4;
assign mode_src2_5 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_5;
assign mode_src2_6 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_6;
assign mode_src2_7 = sto_to_bram_mod_src2 | dma_to_bram_mod_src2_7;

assign bram_mod_src1 = sto_to_bram_mod_src1 | dma_to_bram_mod_src;
assign bram_mod_src1_pang = sto_to_bram_mod_src1_pang | dma_to_bram_mod_src_pang;

assign bram_bce0 = sto_to_bram_bce0 | dma_to_bram_bce0;
assign bram_bce1 = sto_to_bram_bce1 | dma_to_bram_bce1;
assign bram_bce2 = sto_to_bram_bce2 | dma_to_bram_bce2;
assign bram_bce3 = sto_to_bram_bce3 | dma_to_bram_bce3;
assign bram_bce4 = sto_to_bram_bce4 | dma_to_bram_bce4;
assign bram_bce5 = sto_to_bram_bce5 | dma_to_bram_bce5;
assign bram_bce6 = sto_to_bram_bce6 | dma_to_bram_bce6;
assign bram_bce7 = sto_to_bram_bce7 | dma_to_bram_bce7;
assign bram_bce8 = sto_to_bram_bce8 | dma_to_bram_bce8;
assign bram_bce9 = sto_to_bram_bce9 | dma_to_bram_bce9;
assign bram_bce10 = sto_to_bram_bce10 | dma_to_bram_bce10;
assign bram_bce11 = sto_to_bram_bce11 | dma_to_bram_bce11;
assign bram_bce12 = sto_to_bram_bce12 | dma_to_bram_bce12;
assign bram_bce13 = sto_to_bram_bce13 | dma_to_bram_bce13;
assign bram_bce14 = sto_to_bram_bce14 | dma_to_bram_bce14;
assign bram_bce15 = sto_to_bram_bce15 | dma_to_bram_bce15;
assign bram_bce16 = sto_to_bram_bce16 | dma_to_bram_bce16;
assign bram_bce17 = sto_to_bram_bce17 | dma_to_bram_bce17;
assign bram_bce18 = sto_to_bram_bce18 | dma_to_bram_bce18;
assign bram_bce19 = sto_to_bram_bce19 | dma_to_bram_bce19;
assign bram_bce20 = sto_to_bram_bce20 | dma_to_bram_bce20;
assign bram_bce21 = sto_to_bram_bce21 | dma_to_bram_bce21;
assign bram_bce22 = sto_to_bram_bce22 | dma_to_bram_bce22;
assign bram_bce23 = sto_to_bram_bce23 | dma_to_bram_bce23;
assign bram_bce24 = sto_to_bram_bce24 | dma_to_bram_bce24;
assign bram_bce25 = sto_to_bram_bce25 | dma_to_bram_bce25;
assign bram_bce26 = sto_to_bram_bce26 | dma_to_bram_bce26;
assign bram_bce27 = sto_to_bram_bce27 | dma_to_bram_bce27;
assign bram_bce28 = sto_to_bram_bce28 | dma_to_bram_bce28;
assign bram_bce29 = sto_to_bram_bce29 | dma_to_bram_bce29;
assign bram_bce30 = sto_to_bram_bce30 | dma_to_bram_bce30;
assign bram_bce31 = sto_to_bram_bce31 | dma_to_bram_bce31;
assign bram_bce32 = sto_to_bram_bce32 | dma_to_bram_bce32;
assign bram_bce33 = sto_to_bram_bce33 | dma_to_bram_bce33;
assign bram_bce34 = sto_to_bram_bce34 | dma_to_bram_bce34;
assign bram_bce35 = sto_to_bram_bce35 | dma_to_bram_bce35;
assign bram_bce36 = sto_to_bram_bce36 | dma_to_bram_bce36;
assign bram_bce37 = sto_to_bram_bce37 | dma_to_bram_bce37;
assign bram_bce38 = sto_to_bram_bce38 | dma_to_bram_bce38;
assign bram_bce39 = sto_to_bram_bce39 | dma_to_bram_bce39;
assign bram_bce40 = sto_to_bram_bce40 | dma_to_bram_bce40;
assign bram_bce41 = sto_to_bram_bce41 | dma_to_bram_bce41;
assign bram_bce42 = sto_to_bram_bce42 | dma_to_bram_bce42;
assign bram_bce43 = sto_to_bram_bce43 | dma_to_bram_bce43;
assign bram_bce44 = sto_to_bram_bce44 | dma_to_bram_bce44;
assign bram_bce45 = sto_to_bram_bce45 | dma_to_bram_bce45;
assign bram_bce46 = sto_to_bram_bce46 | dma_to_bram_bce46;
assign bram_bce47 = sto_to_bram_bce47 | dma_to_bram_bce47;
assign bram_bce48 = sto_to_bram_bce48 | dma_to_bram_bce48;
assign bram_bce49 = sto_to_bram_bce49 | dma_to_bram_bce49;
assign bram_bce50 = sto_to_bram_bce50 | dma_to_bram_bce50;
assign bram_bce51 = sto_to_bram_bce51 | dma_to_bram_bce51;
assign bram_bce52 = sto_to_bram_bce52 | dma_to_bram_bce52;
assign bram_bce53 = sto_to_bram_bce53 | dma_to_bram_bce53;
assign bram_bce54 = sto_to_bram_bce54 | dma_to_bram_bce54;
assign bram_bce55 = sto_to_bram_bce55 | dma_to_bram_bce55;
assign bram_bce56 = sto_to_bram_bce56 | dma_to_bram_bce56;
assign bram_bce57 = sto_to_bram_bce57 | dma_to_bram_bce57;
assign bram_bce58 = sto_to_bram_bce58 | dma_to_bram_bce58;
assign bram_bce59 = sto_to_bram_bce59 | dma_to_bram_bce59;
assign bram_bce60 = sto_to_bram_bce60 | dma_to_bram_bce60;
assign bram_bce61 = sto_to_bram_bce61 | dma_to_bram_bce61;
assign bram_bce62 = sto_to_bram_bce62 | dma_to_bram_bce62;
assign bram_bce63 = sto_to_bram_bce63 | dma_to_bram_bce63;
assign bram_bce80 = sto_to_bram_bce80 | dma_to_bram_bce80;
assign bram_bce81 = sto_to_bram_bce81 | dma_to_bram_bce81;
assign bram_bce82 = sto_to_bram_bce82 | dma_to_bram_bce82;
assign bram_bce83 = sto_to_bram_bce83 | dma_to_bram_bce83;
assign bram_bce84 = sto_to_bram_bce84 | dma_to_bram_bce84;
assign bram_bce85 = sto_to_bram_bce85 | dma_to_bram_bce85;
assign bram_bce86 = sto_to_bram_bce86 | dma_to_bram_bce86;
assign bram_bce87 = sto_to_bram_bce87 | dma_to_bram_bce87;
assign bram_bce88 = sto_to_bram_bce88 | dma_to_bram_bce88;
assign bram_bce89 = sto_to_bram_bce89 | dma_to_bram_bce89;
assign bram_bce90 = sto_to_bram_bce90 | dma_to_bram_bce90;
assign bram_bce91 = sto_to_bram_bce91 | dma_to_bram_bce91;
assign bram_bce92 = sto_to_bram_bce92 | dma_to_bram_bce92;
assign bram_bce93 = sto_to_bram_bce93 | dma_to_bram_bce93;
assign bram_bce94 = sto_to_bram_bce94 | dma_to_bram_bce94;
assign bram_bce95 = sto_to_bram_bce95 | dma_to_bram_bce95;
assign bram_bce96 = sto_to_bram_bce96 | dma_to_bram_bce96;
assign bram_bce97 = sto_to_bram_bce97 | dma_to_bram_bce97;
assign bram_bce98 = sto_to_bram_bce98 | dma_to_bram_bce98;
assign bram_bce99 = sto_to_bram_bce99 | dma_to_bram_bce99;
assign bram_bce100 = sto_to_bram_bce100 | dma_to_bram_bce100;
assign bram_bce101 = sto_to_bram_bce101 | dma_to_bram_bce101;
assign bram_bce102 = sto_to_bram_bce102 | dma_to_bram_bce102;
assign bram_bce103 = sto_to_bram_bce103 | dma_to_bram_bce103;
assign bram_bce104 = sto_to_bram_bce104 | dma_to_bram_bce104;
assign bram_bce105 = sto_to_bram_bce105 | dma_to_bram_bce105;
assign bram_bce106 = sto_to_bram_bce106 | dma_to_bram_bce106;
assign bram_bce107 = sto_to_bram_bce107 | dma_to_bram_bce107;
assign bram_bce108 = sto_to_bram_bce108 | dma_to_bram_bce108;
assign bram_bce109 = sto_to_bram_bce109 | dma_to_bram_bce109;
assign bram_bce110 = sto_to_bram_bce110 | dma_to_bram_bce110;
assign bram_bce111 = sto_to_bram_bce111 | dma_to_bram_bce111;

assign bram_addr0 = sto_to_bram_raddr0 | dma_to_bram_waddr0;
assign bram_addr1 = sto_to_bram_raddr1 | dma_to_bram_waddr1;
assign bram_addr2 = sto_to_bram_raddr2 | dma_to_bram_waddr2;
assign bram_addr3 = sto_to_bram_raddr3 | dma_to_bram_waddr3;
assign bram_addr4 = sto_to_bram_raddr4 | dma_to_bram_waddr4;
assign bram_addr5 = sto_to_bram_raddr5 | dma_to_bram_waddr5;
assign bram_addr6 = sto_to_bram_raddr6 | dma_to_bram_waddr6;
assign bram_addr7 = sto_to_bram_raddr7 | dma_to_bram_waddr7;
assign bram_addr8 = sto_to_bram_raddr8 | dma_to_bram_waddr8;
assign bram_addr9 = sto_to_bram_raddr9 | dma_to_bram_waddr9;
assign bram_addr10 = sto_to_bram_raddr10 | dma_to_bram_waddr10;
assign bram_addr11 = sto_to_bram_raddr11 | dma_to_bram_waddr11;
assign bram_addr12 = sto_to_bram_raddr12 | dma_to_bram_waddr12;
assign bram_addr13 = sto_to_bram_raddr13 | dma_to_bram_waddr13;
assign bram_addr14 = sto_to_bram_raddr14 | dma_to_bram_waddr14;
assign bram_addr15 = sto_to_bram_raddr15 | dma_to_bram_waddr15;
assign bram_addr16 = sto_to_bram_raddr16 | dma_to_bram_waddr16;
assign bram_addr17 = sto_to_bram_raddr17 | dma_to_bram_waddr17;
assign bram_addr18 = sto_to_bram_raddr18 | dma_to_bram_waddr18;
assign bram_addr19 = sto_to_bram_raddr19 | dma_to_bram_waddr19;
assign bram_addr20 = sto_to_bram_raddr20 | dma_to_bram_waddr20;
assign bram_addr21 = sto_to_bram_raddr21 | dma_to_bram_waddr21;
assign bram_addr22 = sto_to_bram_raddr22 | dma_to_bram_waddr22;
assign bram_addr23 = sto_to_bram_raddr23 | dma_to_bram_waddr23;
assign bram_addr24 = sto_to_bram_raddr24 | dma_to_bram_waddr24;
assign bram_addr25 = sto_to_bram_raddr25 | dma_to_bram_waddr25;
assign bram_addr26 = sto_to_bram_raddr26 | dma_to_bram_waddr26;
assign bram_addr27 = sto_to_bram_raddr27 | dma_to_bram_waddr27;
assign bram_addr28 = sto_to_bram_raddr28 | dma_to_bram_waddr28;
assign bram_addr29 = sto_to_bram_raddr29 | dma_to_bram_waddr29;
assign bram_addr30 = sto_to_bram_raddr30 | dma_to_bram_waddr30;
assign bram_addr31 = sto_to_bram_raddr31 | dma_to_bram_waddr31;
assign bram_addr32 = sto_to_bram_raddr32 | dma_to_bram_waddr32;
assign bram_addr33 = sto_to_bram_raddr33 | dma_to_bram_waddr33;
assign bram_addr34 = sto_to_bram_raddr34 | dma_to_bram_waddr34;
assign bram_addr35 = sto_to_bram_raddr35 | dma_to_bram_waddr35;
assign bram_addr36 = sto_to_bram_raddr36 | dma_to_bram_waddr36;
assign bram_addr37 = sto_to_bram_raddr37 | dma_to_bram_waddr37;
assign bram_addr38 = sto_to_bram_raddr38 | dma_to_bram_waddr38;
assign bram_addr39 = sto_to_bram_raddr39 | dma_to_bram_waddr39;
assign bram_addr40 = sto_to_bram_raddr40 | dma_to_bram_waddr40;
assign bram_addr41 = sto_to_bram_raddr41 | dma_to_bram_waddr41;
assign bram_addr42 = sto_to_bram_raddr42 | dma_to_bram_waddr42;
assign bram_addr43 = sto_to_bram_raddr43 | dma_to_bram_waddr43;
assign bram_addr44 = sto_to_bram_raddr44 | dma_to_bram_waddr44;
assign bram_addr45 = sto_to_bram_raddr45 | dma_to_bram_waddr45;
assign bram_addr46 = sto_to_bram_raddr46 | dma_to_bram_waddr46;
assign bram_addr47 = sto_to_bram_raddr47 | dma_to_bram_waddr47;
assign bram_addr48 = sto_to_bram_raddr48 | dma_to_bram_waddr48;
assign bram_addr49 = sto_to_bram_raddr49 | dma_to_bram_waddr49;
assign bram_addr50 = sto_to_bram_raddr50 | dma_to_bram_waddr50;
assign bram_addr51 = sto_to_bram_raddr51 | dma_to_bram_waddr51;
assign bram_addr52 = sto_to_bram_raddr52 | dma_to_bram_waddr52;
assign bram_addr53 = sto_to_bram_raddr53 | dma_to_bram_waddr53;
assign bram_addr54 = sto_to_bram_raddr54 | dma_to_bram_waddr54;
assign bram_addr55 = sto_to_bram_raddr55 | dma_to_bram_waddr55;
assign bram_addr56 = sto_to_bram_raddr56 | dma_to_bram_waddr56;
assign bram_addr57 = sto_to_bram_raddr57 | dma_to_bram_waddr57;
assign bram_addr58 = sto_to_bram_raddr58 | dma_to_bram_waddr58;
assign bram_addr59 = sto_to_bram_raddr59 | dma_to_bram_waddr59;
assign bram_addr60 = sto_to_bram_raddr60 | dma_to_bram_waddr60;
assign bram_addr61 = sto_to_bram_raddr61 | dma_to_bram_waddr61;
assign bram_addr62 = sto_to_bram_raddr62 | dma_to_bram_waddr62;
assign bram_addr63 = sto_to_bram_raddr63 | dma_to_bram_waddr63;
assign bram_addr64 = sto_to_bram_raddr64 | sto_to_bram_waddr64;
assign bram_addr65 = sto_to_bram_raddr65 | sto_to_bram_waddr65;
assign bram_addr66 = sto_to_bram_raddr66 | sto_to_bram_waddr66;
assign bram_addr67 = sto_to_bram_raddr67 | sto_to_bram_waddr67;
assign bram_addr68 = sto_to_bram_raddr68 | sto_to_bram_waddr68;
assign bram_addr69 = sto_to_bram_raddr69 | sto_to_bram_waddr69;
assign bram_addr70 = sto_to_bram_raddr70 | sto_to_bram_waddr70;
assign bram_addr71 = sto_to_bram_raddr71 | sto_to_bram_waddr71;
assign bram_addr72 = sto_to_bram_raddr72 | sto_to_bram_waddr72;
assign bram_addr73 = sto_to_bram_raddr73 | sto_to_bram_waddr73;
assign bram_addr74 = sto_to_bram_raddr74 | sto_to_bram_waddr74;
assign bram_addr75 = sto_to_bram_raddr75 | sto_to_bram_waddr75;
assign bram_addr76 = sto_to_bram_raddr76 | sto_to_bram_waddr76;
assign bram_addr77 = sto_to_bram_raddr77 | sto_to_bram_waddr77;
assign bram_addr78 = sto_to_bram_raddr78 | sto_to_bram_waddr78;
assign bram_addr79 = sto_to_bram_raddr79 | sto_to_bram_waddr79;
assign bram_addr80 = dma_to_bram_raddr80 | sto_to_bram_waddr80;
assign bram_addr81 = dma_to_bram_raddr81 | sto_to_bram_waddr81;
assign bram_addr82 = dma_to_bram_raddr82 | sto_to_bram_waddr82;
assign bram_addr83 = dma_to_bram_raddr83 | sto_to_bram_waddr83;
assign bram_addr84 = dma_to_bram_raddr84 | sto_to_bram_waddr84;
assign bram_addr85 = dma_to_bram_raddr85 | sto_to_bram_waddr85;
assign bram_addr86 = dma_to_bram_raddr86 | sto_to_bram_waddr86;
assign bram_addr87 = dma_to_bram_raddr87 | sto_to_bram_waddr87;
assign bram_addr88 = dma_to_bram_raddr88 | sto_to_bram_waddr88;
assign bram_addr89 = dma_to_bram_raddr89 | sto_to_bram_waddr89;
assign bram_addr90 = dma_to_bram_raddr90 | sto_to_bram_waddr90;
assign bram_addr91 = dma_to_bram_raddr91 | sto_to_bram_waddr91;
assign bram_addr92 = dma_to_bram_raddr92 | sto_to_bram_waddr92;
assign bram_addr93 = dma_to_bram_raddr93 | sto_to_bram_waddr93;
assign bram_addr94 = dma_to_bram_raddr94 | sto_to_bram_waddr94;
assign bram_addr95 = dma_to_bram_raddr95 | sto_to_bram_waddr95;
assign bram_addr96 =  dma_to_bram_waddr96  | dma_to_bram_raddr96  | sto_to_bram_waddr96  | sto_to_bram_raddr96;
assign bram_addr97 =  dma_to_bram_waddr97  | dma_to_bram_raddr97  | sto_to_bram_waddr97  | sto_to_bram_raddr97;
assign bram_addr98 =  dma_to_bram_waddr98  | dma_to_bram_raddr98  | sto_to_bram_waddr98  | sto_to_bram_raddr98;
assign bram_addr99 =  dma_to_bram_waddr99  | dma_to_bram_raddr99  | sto_to_bram_waddr99  | sto_to_bram_raddr99;
assign bram_addr100 = dma_to_bram_waddr100 | dma_to_bram_raddr100 | sto_to_bram_waddr100 | sto_to_bram_raddr100;
assign bram_addr101 = dma_to_bram_waddr101 | dma_to_bram_raddr101 | sto_to_bram_waddr101 | sto_to_bram_raddr101;
assign bram_addr102 = dma_to_bram_waddr102 | dma_to_bram_raddr102 | sto_to_bram_waddr102 | sto_to_bram_raddr102;
assign bram_addr103 = dma_to_bram_waddr103 | dma_to_bram_raddr103 | sto_to_bram_waddr103 | sto_to_bram_raddr103;
assign bram_addr104 = dma_to_bram_waddr104 | dma_to_bram_raddr104 | sto_to_bram_waddr104 | sto_to_bram_raddr104;
assign bram_addr105 = dma_to_bram_waddr105 | dma_to_bram_raddr105 | sto_to_bram_waddr105 | sto_to_bram_raddr105;
assign bram_addr106 = dma_to_bram_waddr106 | dma_to_bram_raddr106 | sto_to_bram_waddr106 | sto_to_bram_raddr106;
assign bram_addr107 = dma_to_bram_waddr107 | dma_to_bram_raddr107 | sto_to_bram_waddr107 | sto_to_bram_raddr107;
assign bram_addr108 = dma_to_bram_waddr108 | dma_to_bram_raddr108 | sto_to_bram_waddr108 | sto_to_bram_raddr108;
assign bram_addr109 = dma_to_bram_waddr109 | dma_to_bram_raddr109 | sto_to_bram_waddr109 | sto_to_bram_raddr109;
assign bram_addr110 = dma_to_bram_waddr110 | dma_to_bram_raddr110 | sto_to_bram_waddr110 | sto_to_bram_raddr110;
assign bram_addr111 = dma_to_bram_waddr111 | dma_to_bram_raddr111 | sto_to_bram_waddr111 | sto_to_bram_raddr111;

assign bram_bwren80 = sto_to_bram_bwren80;
assign bram_bwren88 = sto_to_bram_bwren88;
assign bram_bwren96 = dma_to_bram_bwren96 | sto_to_bram_bwren96;
assign bram_bwren97 = dma_to_bram_bwren97 | sto_to_bram_bwren96;
assign bram_bwren98 = dma_to_bram_bwren98 | sto_to_bram_bwren96;
assign bram_bwren99 = dma_to_bram_bwren99 | sto_to_bram_bwren96;
assign bram_bwren100 = dma_to_bram_bwren100 | sto_to_bram_bwren96;
assign bram_bwren101 = dma_to_bram_bwren101 | sto_to_bram_bwren96;
assign bram_bwren102 = dma_to_bram_bwren102 | sto_to_bram_bwren96;
assign bram_bwren103 = dma_to_bram_bwren103 | sto_to_bram_bwren96;
assign bram_bwren104 = dma_to_bram_bwren104 | sto_to_bram_bwren104;
assign bram_bwren105 = dma_to_bram_bwren105 | sto_to_bram_bwren104;
assign bram_bwren106 = dma_to_bram_bwren106 | sto_to_bram_bwren104;
assign bram_bwren107 = dma_to_bram_bwren107 | sto_to_bram_bwren104;
assign bram_bwren108 = dma_to_bram_bwren108 | sto_to_bram_bwren104;
assign bram_bwren109 = dma_to_bram_bwren109 | sto_to_bram_bwren104;
assign bram_bwren110 = dma_to_bram_bwren110 | sto_to_bram_bwren104;
assign bram_bwren111 = dma_to_bram_bwren111 | sto_to_bram_bwren104;

assign bram_wdata96 = sto_to_bram_wdata96 | dma_to_bram_wdata96;
assign bram_wdata97 = sto_to_bram_wdata97 | dma_to_bram_wdata97;
assign bram_wdata98 = sto_to_bram_wdata98 | dma_to_bram_wdata98;
assign bram_wdata99 = sto_to_bram_wdata99 | dma_to_bram_wdata99;
assign bram_wdata100 = sto_to_bram_wdata100 | dma_to_bram_wdata100;
assign bram_wdata101 = sto_to_bram_wdata101 | dma_to_bram_wdata101;
assign bram_wdata102 = sto_to_bram_wdata102 | dma_to_bram_wdata102;
assign bram_wdata103 = sto_to_bram_wdata103 | dma_to_bram_wdata103;
assign bram_wdata104 = sto_to_bram_wdata104 | dma_to_bram_wdata104;
assign bram_wdata105 = sto_to_bram_wdata105 | dma_to_bram_wdata105;
assign bram_wdata106 = sto_to_bram_wdata106 | dma_to_bram_wdata106;
assign bram_wdata107 = sto_to_bram_wdata107 | dma_to_bram_wdata107;
assign bram_wdata108 = sto_to_bram_wdata108 | dma_to_bram_wdata108;
assign bram_wdata109 = sto_to_bram_wdata109 | dma_to_bram_wdata109;
assign bram_wdata110 = sto_to_bram_wdata110 | dma_to_bram_wdata110;
assign bram_wdata111 = sto_to_bram_wdata111 | dma_to_bram_wdata111;

reg mixed_mode; //adder_array
always @(posedge clk or negedge rst_n) 
begin
    if(~rst_n)
    begin
        mode_pe <= 5'b0;
        mode_dma_sto <= 2'b0;
	mixed_mode <= 1'b0;
    end
    else
    begin
        case(cfg_precision_r)
            3'b000: begin
                mode_pe <= 5'b00001; // fp32
                mode_dma_sto <= 2'b00; 
		mixed_mode <= 1'b1;
            end
            3'b001: begin
                mode_pe <= 5'b00010; // fp16
                mode_dma_sto <= 2'b01; 
		mixed_mode <= mixed_precision_r;
            end
            3'b010: begin
                mode_pe <= 5'b00100; // int8
                mode_dma_sto <= 2'b10; 
		mixed_mode <= 1'b0;
            end
            3'b011: begin
                mode_pe <= 5'b01000; // bf16
                mode_dma_sto <= 2'b01; 
		mixed_mode <= 1'b1;
            end
            3'b100: begin
                mode_pe <= 5'b10000; // int4
                mode_dma_sto <= 2'b11; 
		mixed_mode <= 1'b0;
            end
            default: begin
                mode_pe <= 5'b00000; 
                mode_dma_sto <= 2'b00; 
		mixed_mode <= 1'b0;
            end
        endcase
    end
end

//异常输出，当最终结果中有异常值时输出，指示整个输出结果矩阵中有异常值而非具体某个元素为异常
always @(posedge clk or negedge rst_n)
begin
        if(~rst_n)
        begin
            exception_flag <= 1'b0;
            exception_type <= 2'b0;
        end
        else if(cfg_start)
        begin
            exception_flag <= 1'b0;
            exception_type <= 2'b0;
        end
        else if(pe_add_finish)
        begin
            exception_flag <= exception_flag | exception_flag_wire;
            exception_type <= exception_type | exception_type_wire;
        end
end
apb2reg u_apb_interface(
        .pclk(clk),
        .presetn(rst_n),
        .paddr(apb_paddr_i[7:0]),
        .psel(apb_psel_i),
        .penable(apb_penable_i),
        .pwrite(apb_pwrite_i),
        .pwdata(apb_pwdata_i),
        .prdata(prdata),
        .pready(apb_pready),
        .pslverr(pslverr),
        .tpu_clear_config_req(clear_r), 
        .cfg_precision(cfg_precision),
        .cfg_matrix_dim(cfg_matrix_dim),
        .cfg_start(cfg_start),
        .cfg_mixed_precision(cfg_mixed_precision),
        .cfg_addr_a(cfg_addr_a),
        .cfg_addr_b(cfg_addr_b),
        .cfg_addr_c(cfg_addr_c),
        .cfg_addr_mask(cfg_addr_mask),
        .cfg_is_sparse(cfg_is_sparse),
        .cfg_addr_out(cfg_addr_out)
);

tpu_fsm u_top_fsm(
        .clk(clk),
        .rst_n(rst_n),
        .start_i(cfg_start),
        .precision_i(cfg_precision),
        .matrix_dim_i(cfg_matrix_dim),
        .mixed_precision_i(cfg_mixed_precision),
        .addr_a_i(cfg_addr_a),
        .addr_b_i(cfg_addr_b),
        .addr_c_i(cfg_addr_c),
        .addr_mask_i(cfg_addr_mask),
        .is_sparse_i(cfg_is_sparse),
        .addr_out_i(cfg_addr_out),
        .src_finish_i(first_start),
        .res_finish_i(res_finish_all),
        .dma_trans_start_r(dma_trans_start_r),
        .cfg_addr_a_r(cfg_addr_a_r),
        .cfg_addr_b_r(cfg_addr_b_r),
        .cfg_addr_c_r(cfg_addr_c_r),
        .cfg_addr_mask_r(cfg_addr_mask_r),
	.cfg_is_sparse_r(cfg_is_sparse_r),
        .cfg_addr_out_r(cfg_addr_out_r),
        .mixed_precision_r(mixed_precision_r),
        .sto_start_r(sto_start_r),
        .sto_valid_r(sto_valid_r),
        .clear_r(clear_r),
        .cfg_precision_r(cfg_precision_r),
        .cfg_matrix_a_row_r(cfg_matrix_a_row_r),
        .cfg_matrix_c_col_r(cfg_matrix_c_col_r),
        .cfg_matrix_b_row_r(cfg_matrix_b_row_r),
        .cfg_matrix_dim_r(cfg_matrix_dim_r),
        .tpu_finish_r(tpu_finish_o)
);

sto_top u_sto_top(
        .clk(clk),
        .rst_n(rst_n),
        // Signals from MainControl
        .sparse_mode_i(cfg_is_sparse_r),
        .sparse_mask0_i(sparse_mask1),
        .sparse_mask1_i(sparse_mask2),
        .matrix_mode_i(mode_dma_sto),
        .mixed_mode_i(mixed_precision_r),
        .matrix_Arow_i(cfg_matrix_a_row_r),
        .matrix_Bcol_i(cfg_matrix_b_row_r),
        .matrix_Ccol_i(cfg_matrix_c_col_r),
        .sto_start_i(sto_start_r),
        .sto_valid_i(sto_valid_r),
        // Signals from Memory Controller
        .A_pingpong_i(A_pingpong), 
        .B_pingpong_i(B_pingpong), 
        .res_pingpong_i(res_pingpong), 
        // .dma_ready_i(dma_ready), 
        .dma_src_finish_i(dma_finish),
        .dma_res_ack_i(res_dma_ack),
        .dma_res_finish_i(res_dma_finish),
        .dma_src_ack_i(dma_ack),
        // Signals from SRAM (BRAM)
        .brvalid0_i(bram_valid0),
        .brvalid1_i(bram_valid1),
        .brvalid2_i(bram_valid2),
        .brvalid3_i(bram_valid3),
        .brvalid4_i(bram_valid4),
        .brvalid5_i(bram_valid5),
        .brvalid6_i(bram_valid6),
        .brvalid7_i(bram_valid7),
        .brvalid8_i(bram_valid8),
        .brvalid9_i(bram_valid9),
        .brvalid10_i(bram_valid10),
        .brvalid11_i(bram_valid11),
        .brvalid12_i(bram_valid12),
        .brvalid13_i(bram_valid13),
        .brvalid14_i(bram_valid14),
        .brvalid15_i(bram_valid15),
        .brvalid16_i(bram_valid16),
        .brvalid17_i(bram_valid17),
        .brvalid18_i(bram_valid18),
        .brvalid19_i(bram_valid19),
        .brvalid20_i(bram_valid20),
        .brvalid21_i(bram_valid21),
        .brvalid22_i(bram_valid22),
        .brvalid23_i(bram_valid23),
        .brvalid24_i(bram_valid24),
        .brvalid25_i(bram_valid25),
        .brvalid26_i(bram_valid26),
        .brvalid27_i(bram_valid27),
        .brvalid28_i(bram_valid28),
        .brvalid29_i(bram_valid29),
        .brvalid30_i(bram_valid30),
        .brvalid31_i(bram_valid31),
        .brvalid32_i(bram_valid32),
        .brvalid33_i(bram_valid33),
        .brvalid34_i(bram_valid34),
        .brvalid35_i(bram_valid35),
        .brvalid36_i(bram_valid36),
        .brvalid37_i(bram_valid37),
        .brvalid38_i(bram_valid38),
        .brvalid39_i(bram_valid39),
        .brvalid40_i(bram_valid40),
        .brvalid41_i(bram_valid41),
        .brvalid42_i(bram_valid42),
        .brvalid43_i(bram_valid43),
        .brvalid44_i(bram_valid44),
        .brvalid45_i(bram_valid45),
        .brvalid46_i(bram_valid46),
        .brvalid47_i(bram_valid47),
        .brvalid48_i(bram_valid48),
        // .brvalid49_i(bram_valid49),
        .brvalid50_i(bram_valid50),
        // .brvalid51_i(bram_valid51),
        .brvalid52_i(bram_valid52),
        // .brvalid53_i(bram_valid53),
        .brvalid54_i(bram_valid54),
        // .brvalid55_i(bram_valid55),
        .brvalid56_i(bram_valid56),
        // .brvalid57_i(bram_valid57),
        // .brvalid58_i(bram_valid58),
        // .brvalid59_i(bram_valid59),
        .brvalid60_i(bram_valid60),
        // .brvalid61_i(bram_valid61),
        // .brvalid62_i(bram_valid62),
        // .brvalid63_i(bram_valid63),
        .brvalid64_i(bram_valid64),
        // .brvalid65_i(bram_valid65),
        // .brvalid66_i(bram_valid66),
        // .brvalid67_i(bram_valid67),
        // .brvalid68_i(bram_valid68),
        // .brvalid69_i(bram_valid69),
        // .brvalid70_i(bram_valid70),
        // .brvalid71_i(bram_valid71),
        .brvalid72_i(bram_valid72),

        .brvalid96_i(bram_valid96),

        .brvalid104_i(bram_valid104),
        // .brvalid73_i(bram_valid73),
        // .brvalid74_i(bram_valid74),
        // .brvalid75_i(bram_valid75),
        // .brvalid76_i(bram_valid76),
        // .brvalid77_i(bram_valid77),
        // .brvalid78_i(bram_valid78),
        // .brvalid79_i(bram_valid79),
        .brdata0_i(bram_rdata0),
        .brdata1_i(bram_rdata1),
        .brdata2_i(bram_rdata2),
        .brdata3_i(bram_rdata3),
        .brdata4_i(bram_rdata4),
        .brdata5_i(bram_rdata5),
        .brdata6_i(bram_rdata6),
        .brdata7_i(bram_rdata7),
        .brdata8_i(bram_rdata8),
        .brdata9_i(bram_rdata9),
        .brdata10_i(bram_rdata10),
        .brdata11_i(bram_rdata11),
        .brdata12_i(bram_rdata12),
        .brdata13_i(bram_rdata13),
        .brdata14_i(bram_rdata14),
        .brdata15_i(bram_rdata15),
        .brdata16_i(bram_rdata16),
        .brdata17_i(bram_rdata17),
        .brdata18_i(bram_rdata18),
        .brdata19_i(bram_rdata19),
        .brdata20_i(bram_rdata20),
        .brdata21_i(bram_rdata21),
        .brdata22_i(bram_rdata22),
        .brdata23_i(bram_rdata23),
        .brdata24_i(bram_rdata24),
        .brdata25_i(bram_rdata25),
        .brdata26_i(bram_rdata26),
        .brdata27_i(bram_rdata27),
        .brdata28_i(bram_rdata28),
        .brdata29_i(bram_rdata29),
        .brdata30_i(bram_rdata30),
        .brdata31_i(bram_rdata31),
        .brdata32_i(bram_rdata32),
        .brdata33_i(bram_rdata33),
        .brdata34_i(bram_rdata34),
        .brdata35_i(bram_rdata35),
        .brdata36_i(bram_rdata36),
        .brdata37_i(bram_rdata37),
        .brdata38_i(bram_rdata38),
        .brdata39_i(bram_rdata39),
        .brdata40_i(bram_rdata40),
        .brdata41_i(bram_rdata41),
        .brdata42_i(bram_rdata42),
        .brdata43_i(bram_rdata43),
        .brdata44_i(bram_rdata44),
        .brdata45_i(bram_rdata45),
        .brdata46_i(bram_rdata46),
        .brdata47_i(bram_rdata47),
        .brdata48_i(bram_rdata48),
        .brdata49_i(bram_rdata49),
        .brdata50_i(bram_rdata50),
        .brdata51_i(bram_rdata51),
        .brdata52_i(bram_rdata52),
        .brdata53_i(bram_rdata53),
        .brdata54_i(bram_rdata54),
        .brdata55_i(bram_rdata55),
        .brdata56_i(bram_rdata56),
        .brdata57_i(bram_rdata57),
        .brdata58_i(bram_rdata58),
        .brdata59_i(bram_rdata59),
        .brdata60_i(bram_rdata60),
        .brdata61_i(bram_rdata61),
        .brdata62_i(bram_rdata62),
        .brdata63_i(bram_rdata63),
        .brdata64_i(bram_rdata64),
        .brdata65_i(bram_rdata65),
        .brdata66_i(bram_rdata66),
        .brdata67_i(bram_rdata67),
        .brdata68_i(bram_rdata68),
        .brdata69_i(bram_rdata69),
        .brdata70_i(bram_rdata70),
        .brdata71_i(bram_rdata71),
        .brdata72_i(bram_rdata72),
        .brdata73_i(bram_rdata73),
        .brdata74_i(bram_rdata74),
        .brdata75_i(bram_rdata75),
        .brdata76_i(bram_rdata76),
        .brdata77_i(bram_rdata77),
        .brdata78_i(bram_rdata78),
        .brdata79_i(bram_rdata79),

        .brdata96_i(bram_rdata96),
        .brdata97_i(bram_rdata97),
        .brdata98_i(bram_rdata98),
        .brdata99_i(bram_rdata99),
        .brdata100_i(bram_rdata100),
        .brdata101_i(bram_rdata101),
        .brdata102_i(bram_rdata102),
        .brdata103_i(bram_rdata103),
        .brdata104_i(bram_rdata104),
        .brdata105_i(bram_rdata105),
        .brdata106_i(bram_rdata106),
        .brdata107_i(bram_rdata107),
        .brdata108_i(bram_rdata108),
        .brdata109_i(bram_rdata109),
        .brdata110_i(bram_rdata110),
        .brdata111_i(bram_rdata111),
        // Signals from PE
        .pe_finish_mul_i(pe_mul_finish),
        .pe_finish_add_i(pe_add_finish),
        .pe_result0_mul_i(pe_result0),
        .pe_result1_mul_i(pe_result1),
        .pe_result2_mul_i(pe_result2),
        .pe_result3_mul_i(pe_result3),
        .pe_result4_mul_i(pe_result4),
        .pe_result5_mul_i(pe_result5),
        .pe_result6_mul_i(pe_result6),
        .pe_result7_mul_i(pe_result7),
        .pe_result8_mul_i(pe_result8),
        .pe_result9_mul_i(pe_result9),
        .pe_result10_mul_i(pe_result10),
        .pe_result11_mul_i(pe_result11),
        .pe_result12_mul_i(pe_result12),
        .pe_result13_mul_i(pe_result13),
        .pe_result14_mul_i(pe_result14),
        .pe_result15_mul_i(pe_result15),
        .pe_result16_mul_i(pe_result16),
        .pe_result17_mul_i(pe_result17),
        .pe_result18_mul_i(pe_result18),
        .pe_result19_mul_i(pe_result19),
        .pe_result20_mul_i(pe_result20),
        .pe_result21_mul_i(pe_result21),
        .pe_result22_mul_i(pe_result22),
        .pe_result23_mul_i(pe_result23),
        .pe_result24_mul_i(pe_result24),
        .pe_result25_mul_i(pe_result25),
        .pe_result26_mul_i(pe_result26),
        .pe_result27_mul_i(pe_result27),
        .pe_result28_mul_i(pe_result28),
        .pe_result29_mul_i(pe_result29),
        .pe_result30_mul_i(pe_result30),
        .pe_result31_mul_i(pe_result31),
        .pe_result0_add_i(adder_result0),
        .pe_result1_add_i(adder_result1),
        .pe_result2_add_i(adder_result2),
        .pe_result3_add_i(adder_result3),
        .pe_result4_add_i(adder_result4),
        .pe_result5_add_i(adder_result5),
        .pe_result6_add_i(adder_result6),
        .pe_result7_add_i(adder_result7),
        .pe_result8_add_i(adder_result8),
        .pe_result9_add_i(adder_result9),
        .pe_result10_add_i(adder_result10),
        .pe_result11_add_i(adder_result11),
        .pe_result12_add_i(adder_result12),
        .pe_result13_add_i(adder_result13),
        .pe_result14_add_i(adder_result14),
        .pe_result15_add_i(adder_result15),
        // Signals to Sram (BRAM)
        .bce0_o(sto_to_bram_bce0),
        .bce1_o(sto_to_bram_bce1),
        .bce2_o(sto_to_bram_bce2),
        .bce3_o(sto_to_bram_bce3),
        .bce4_o(sto_to_bram_bce4),
        .bce5_o(sto_to_bram_bce5),
        .bce6_o(sto_to_bram_bce6),
        .bce7_o(sto_to_bram_bce7),
        .bce8_o(sto_to_bram_bce8),
        .bce9_o(sto_to_bram_bce9),
        .bce10_o(sto_to_bram_bce10),
        .bce11_o(sto_to_bram_bce11),
        .bce12_o(sto_to_bram_bce12),
        .bce13_o(sto_to_bram_bce13),
        .bce14_o(sto_to_bram_bce14),
        .bce15_o(sto_to_bram_bce15),
        .bce16_o(sto_to_bram_bce16),
        .bce17_o(sto_to_bram_bce17),
        .bce18_o(sto_to_bram_bce18),
        .bce19_o(sto_to_bram_bce19),
        .bce20_o(sto_to_bram_bce20),
        .bce21_o(sto_to_bram_bce21),
        .bce22_o(sto_to_bram_bce22),
        .bce23_o(sto_to_bram_bce23),
        .bce24_o(sto_to_bram_bce24),
        .bce25_o(sto_to_bram_bce25),
        .bce26_o(sto_to_bram_bce26),
        .bce27_o(sto_to_bram_bce27),
        .bce28_o(sto_to_bram_bce28),
        .bce29_o(sto_to_bram_bce29),
        .bce30_o(sto_to_bram_bce30),
        .bce31_o(sto_to_bram_bce31),
        .bce32_o(sto_to_bram_bce32),
        .bce33_o(sto_to_bram_bce33),
        .bce34_o(sto_to_bram_bce34),
        .bce35_o(sto_to_bram_bce35),
        .bce36_o(sto_to_bram_bce36),
        .bce37_o(sto_to_bram_bce37),
        .bce38_o(sto_to_bram_bce38),
        .bce39_o(sto_to_bram_bce39),
        .bce40_o(sto_to_bram_bce40),
        .bce41_o(sto_to_bram_bce41),
        .bce42_o(sto_to_bram_bce42),
        .bce43_o(sto_to_bram_bce43),
        .bce44_o(sto_to_bram_bce44),
        .bce45_o(sto_to_bram_bce45),
        .bce46_o(sto_to_bram_bce46),
        .bce47_o(sto_to_bram_bce47),
        .bce48_o(sto_to_bram_bce48),
        .bce49_o(sto_to_bram_bce49),
        .bce50_o(sto_to_bram_bce50),
        .bce51_o(sto_to_bram_bce51),
        .bce52_o(sto_to_bram_bce52),
        .bce53_o(sto_to_bram_bce53),
        .bce54_o(sto_to_bram_bce54),
        .bce55_o(sto_to_bram_bce55),
        .bce56_o(sto_to_bram_bce56),
        .bce57_o(sto_to_bram_bce57),
        .bce58_o(sto_to_bram_bce58),
        .bce59_o(sto_to_bram_bce59),
        .bce60_o(sto_to_bram_bce60),
        .bce61_o(sto_to_bram_bce61),
        .bce62_o(sto_to_bram_bce62),
        .bce63_o(sto_to_bram_bce63),
        .bce64_o(bram_bce64),
        .bce65_o(bram_bce65),
        .bce66_o(bram_bce66),
        .bce67_o(bram_bce67),
        .bce68_o(bram_bce68),
        .bce69_o(bram_bce69),
        .bce70_o(bram_bce70),
        .bce71_o(bram_bce71),
        .bce72_o(bram_bce72),
        .bce73_o(bram_bce73),
        .bce74_o(bram_bce74),
        .bce75_o(bram_bce75),
        .bce76_o(bram_bce76),
        .bce77_o(bram_bce77),
        .bce78_o(bram_bce78),
        .bce79_o(bram_bce79),
        // braddr
        .braddr0_o(sto_to_bram_raddr0),
        .braddr1_o(sto_to_bram_raddr1),
        .braddr2_o(sto_to_bram_raddr2),
        .braddr3_o(sto_to_bram_raddr3),
        .braddr4_o(sto_to_bram_raddr4),
        .braddr5_o(sto_to_bram_raddr5),
        .braddr6_o(sto_to_bram_raddr6),
        .braddr7_o(sto_to_bram_raddr7),
        .braddr8_o(sto_to_bram_raddr8),
        .braddr9_o(sto_to_bram_raddr9),
        .braddr10_o(sto_to_bram_raddr10),
        .braddr11_o(sto_to_bram_raddr11),
        .braddr12_o(sto_to_bram_raddr12),
        .braddr13_o(sto_to_bram_raddr13),
        .braddr14_o(sto_to_bram_raddr14),
        .braddr15_o(sto_to_bram_raddr15),
        .braddr16_o(sto_to_bram_raddr16),
        .braddr17_o(sto_to_bram_raddr17),
        .braddr18_o(sto_to_bram_raddr18),
        .braddr19_o(sto_to_bram_raddr19),
        .braddr20_o(sto_to_bram_raddr20),
        .braddr21_o(sto_to_bram_raddr21),
        .braddr22_o(sto_to_bram_raddr22),
        .braddr23_o(sto_to_bram_raddr23),
        .braddr24_o(sto_to_bram_raddr24),
        .braddr25_o(sto_to_bram_raddr25),
        .braddr26_o(sto_to_bram_raddr26),
        .braddr27_o(sto_to_bram_raddr27),
        .braddr28_o(sto_to_bram_raddr28),
        .braddr29_o(sto_to_bram_raddr29),
        .braddr30_o(sto_to_bram_raddr30),
        .braddr31_o(sto_to_bram_raddr31),
        .braddr32_o(sto_to_bram_raddr32),
        .braddr33_o(sto_to_bram_raddr33),
        .braddr34_o(sto_to_bram_raddr34),
        .braddr35_o(sto_to_bram_raddr35),
        .braddr36_o(sto_to_bram_raddr36),
        .braddr37_o(sto_to_bram_raddr37),
        .braddr38_o(sto_to_bram_raddr38),
        .braddr39_o(sto_to_bram_raddr39),
        .braddr40_o(sto_to_bram_raddr40),
        .braddr41_o(sto_to_bram_raddr41),
        .braddr42_o(sto_to_bram_raddr42),
        .braddr43_o(sto_to_bram_raddr43),
        .braddr44_o(sto_to_bram_raddr44),
        .braddr45_o(sto_to_bram_raddr45),
        .braddr46_o(sto_to_bram_raddr46),
        .braddr47_o(sto_to_bram_raddr47),
        .braddr48_o(sto_to_bram_raddr48),
        .braddr49_o(sto_to_bram_raddr49),
        .braddr50_o(sto_to_bram_raddr50),
        .braddr51_o(sto_to_bram_raddr51),
        .braddr52_o(sto_to_bram_raddr52),
        .braddr53_o(sto_to_bram_raddr53),
        .braddr54_o(sto_to_bram_raddr54),
        .braddr55_o(sto_to_bram_raddr55),
        .braddr56_o(sto_to_bram_raddr56),
        .braddr57_o(sto_to_bram_raddr57),
        .braddr58_o(sto_to_bram_raddr58),
        .braddr59_o(sto_to_bram_raddr59),
        .braddr60_o(sto_to_bram_raddr60),
        .braddr61_o(sto_to_bram_raddr61),
        .braddr62_o(sto_to_bram_raddr62),
        .braddr63_o(sto_to_bram_raddr63),
        .braddr64_o(sto_to_bram_raddr64),
        .braddr65_o(sto_to_bram_raddr65),
        .braddr66_o(sto_to_bram_raddr66),
        .braddr67_o(sto_to_bram_raddr67),
        .braddr68_o(sto_to_bram_raddr68),
        .braddr69_o(sto_to_bram_raddr69),
        .braddr70_o(sto_to_bram_raddr70),
        .braddr71_o(sto_to_bram_raddr71),
        .braddr72_o(sto_to_bram_raddr72),
        .braddr73_o(sto_to_bram_raddr73),
        .braddr74_o(sto_to_bram_raddr74),
        .braddr75_o(sto_to_bram_raddr75),
        .braddr76_o(sto_to_bram_raddr76),
        .braddr77_o(sto_to_bram_raddr77),
        .braddr78_o(sto_to_bram_raddr78),
        .braddr79_o(sto_to_bram_raddr79),
        .braddr64_o(sto_to_bram_raddr64),
        .braddr65_o(sto_to_bram_raddr65),
        .braddr66_o(sto_to_bram_raddr66),
        .braddr67_o(sto_to_bram_raddr67),
        .braddr68_o(sto_to_bram_raddr68),
        .braddr69_o(sto_to_bram_raddr69),
        .braddr70_o(sto_to_bram_raddr70),
        .braddr71_o(sto_to_bram_raddr71),
        .braddr72_o(sto_to_bram_raddr72),
        .braddr73_o(sto_to_bram_raddr73),
        .braddr74_o(sto_to_bram_raddr74),
        .braddr75_o(sto_to_bram_raddr75),
        .braddr76_o(sto_to_bram_raddr76),
        .braddr77_o(sto_to_bram_raddr77),
        .braddr78_o(sto_to_bram_raddr78),
        .braddr79_o(sto_to_bram_raddr79),

        .braddr96_o(sto_to_bram_raddr96),
        .braddr97_o(sto_to_bram_raddr97),
        .braddr98_o(sto_to_bram_raddr98),
        .braddr99_o(sto_to_bram_raddr99),
        .braddr100_o(sto_to_bram_raddr100),
        .braddr101_o(sto_to_bram_raddr101),
        .braddr102_o(sto_to_bram_raddr102),
        .braddr103_o(sto_to_bram_raddr103),
        .braddr104_o(sto_to_bram_raddr104),
        .braddr105_o(sto_to_bram_raddr105),
        .braddr106_o(sto_to_bram_raddr106),
        .braddr107_o(sto_to_bram_raddr107),
        .braddr108_o(sto_to_bram_raddr108),
        .braddr109_o(sto_to_bram_raddr109),
        .braddr110_o(sto_to_bram_raddr110),
        .braddr111_o(sto_to_bram_raddr111),
        // mid result
        .bwdata64_o(bram_wdata64),
        .bwdata65_o(bram_wdata65),
        .bwdata66_o(bram_wdata66),
        .bwdata67_o(bram_wdata67),
        .bwdata68_o(bram_wdata68),
        .bwdata69_o(bram_wdata69),
        .bwdata70_o(bram_wdata70),
        .bwdata71_o(bram_wdata71),
        .bwdata72_o(bram_wdata72),
        .bwdata73_o(bram_wdata73),
        .bwdata74_o(bram_wdata74),
        .bwdata75_o(bram_wdata75),
        .bwdata76_o(bram_wdata76),
        .bwdata77_o(bram_wdata77),
        .bwdata78_o(bram_wdata78),
        .bwdata79_o(bram_wdata79),
        .bwaddr64_o(sto_to_bram_waddr64),
        .bwaddr65_o(sto_to_bram_waddr65),
        .bwaddr66_o(sto_to_bram_waddr66),
        .bwaddr67_o(sto_to_bram_waddr67),
        .bwaddr68_o(sto_to_bram_waddr68),
        .bwaddr69_o(sto_to_bram_waddr69),
        .bwaddr70_o(sto_to_bram_waddr70),
        .bwaddr71_o(sto_to_bram_waddr71),
        .bwaddr72_o(sto_to_bram_waddr72),
        .bwaddr73_o(sto_to_bram_waddr73),
        .bwaddr74_o(sto_to_bram_waddr74),
        .bwaddr75_o(sto_to_bram_waddr75),
        .bwaddr76_o(sto_to_bram_waddr76),
        .bwaddr77_o(sto_to_bram_waddr77),
        .bwaddr78_o(sto_to_bram_waddr78),
        .bwaddr79_o(sto_to_bram_waddr79),
        .bwren_mid_ping_o(bram_bwren64), // Only one, connect as needed
        .bwren_mid_pong_o(bram_bwren72), // Only one, connect as needed
        //.bwren_res_o(bram_bwren80), // Only one, connect as needed
        //wlf
        .bwren_res0_o(sto_to_bram_bwren80),
        .bwren_res1_o(sto_to_bram_bwren88),
        .bwren_res2_o(sto_to_bram_bwren96),
        .bwren_res3_o(sto_to_bram_bwren104),
        // result
        .bce80_o(sto_to_bram_bce80),
        .bce81_o(sto_to_bram_bce81),
        .bce82_o(sto_to_bram_bce82),
        .bce83_o(sto_to_bram_bce83),
        .bce84_o(sto_to_bram_bce84),
        .bce85_o(sto_to_bram_bce85),
        .bce86_o(sto_to_bram_bce86),
        .bce87_o(sto_to_bram_bce87),
        .bce88_o(sto_to_bram_bce88),
        .bce89_o(sto_to_bram_bce89),
        .bce90_o(sto_to_bram_bce90),
        .bce91_o(sto_to_bram_bce91),
        .bce92_o(sto_to_bram_bce92),
        .bce93_o(sto_to_bram_bce93),
        .bce94_o(sto_to_bram_bce94),
        .bce95_o(sto_to_bram_bce95),
        .bce96_o(sto_to_bram_bce96),
        .bce97_o(sto_to_bram_bce97),
        .bce98_o(sto_to_bram_bce98),
        .bce99_o(sto_to_bram_bce99),
        .bce100_o(sto_to_bram_bce100),
        .bce101_o(sto_to_bram_bce101),
        .bce102_o(sto_to_bram_bce102),
        .bce103_o(sto_to_bram_bce103),
        .bce104_o(sto_to_bram_bce104),
        .bce105_o(sto_to_bram_bce105),
        .bce106_o(sto_to_bram_bce106),
        .bce107_o(sto_to_bram_bce107),
        .bce108_o(sto_to_bram_bce108),
        .bce109_o(sto_to_bram_bce109),
        .bce110_o(sto_to_bram_bce110),
        .bce111_o(sto_to_bram_bce111),
        .bwaddr80_o(sto_to_bram_waddr80),
        .bwaddr81_o(sto_to_bram_waddr81),
        .bwaddr82_o(sto_to_bram_waddr82),
        .bwaddr83_o(sto_to_bram_waddr83),
        .bwaddr84_o(sto_to_bram_waddr84),
        .bwaddr85_o(sto_to_bram_waddr85),
        .bwaddr86_o(sto_to_bram_waddr86),
        .bwaddr87_o(sto_to_bram_waddr87),
        .bwaddr88_o(sto_to_bram_waddr88),
        .bwaddr89_o(sto_to_bram_waddr89),
        .bwaddr90_o(sto_to_bram_waddr90),
        .bwaddr91_o(sto_to_bram_waddr91),
        .bwaddr92_o(sto_to_bram_waddr92),
        .bwaddr93_o(sto_to_bram_waddr93),
        .bwaddr94_o(sto_to_bram_waddr94),
        .bwaddr95_o(sto_to_bram_waddr95),
        .bwaddr96_o(sto_to_bram_waddr96),
        .bwaddr97_o(sto_to_bram_waddr97),
        .bwaddr98_o(sto_to_bram_waddr98),
        .bwaddr99_o(sto_to_bram_waddr99),
        .bwaddr100_o(sto_to_bram_waddr100),
        .bwaddr101_o(sto_to_bram_waddr101),
        .bwaddr102_o(sto_to_bram_waddr102),
        .bwaddr103_o(sto_to_bram_waddr103),
        .bwaddr104_o(sto_to_bram_waddr104),
        .bwaddr105_o(sto_to_bram_waddr105),
        .bwaddr106_o(sto_to_bram_waddr106),
        .bwaddr107_o(sto_to_bram_waddr107),
        .bwaddr108_o(sto_to_bram_waddr108),
        .bwaddr109_o(sto_to_bram_waddr109),
        .bwaddr110_o(sto_to_bram_waddr110),
        .bwaddr111_o(sto_to_bram_waddr111),
        .bwdata80_o(bram_wdata80),
        .bwdata81_o(bram_wdata81),
        .bwdata82_o(bram_wdata82),
        .bwdata83_o(bram_wdata83),
        .bwdata84_o(bram_wdata84),
        .bwdata85_o(bram_wdata85),
        .bwdata86_o(bram_wdata86),
        .bwdata87_o(bram_wdata87),
        .bwdata88_o(bram_wdata88),
        .bwdata89_o(bram_wdata89),
        .bwdata90_o(bram_wdata90),
        .bwdata91_o(bram_wdata91),
        .bwdata92_o(bram_wdata92),
        .bwdata93_o(bram_wdata93),
        .bwdata94_o(bram_wdata94),
        .bwdata95_o(bram_wdata95),
        .bwdata96_o (sto_to_bram_wdata96 ),
        .bwdata97_o (sto_to_bram_wdata97 ),
        .bwdata98_o (sto_to_bram_wdata98 ),
        .bwdata99_o (sto_to_bram_wdata99 ),
        .bwdata100_o(sto_to_bram_wdata100),
        .bwdata101_o(sto_to_bram_wdata101),
        .bwdata102_o(sto_to_bram_wdata102),
        .bwdata103_o(sto_to_bram_wdata103),
        .bwdata104_o(sto_to_bram_wdata104),
        .bwdata105_o(sto_to_bram_wdata105),
        .bwdata106_o(sto_to_bram_wdata106),
        .bwdata107_o(sto_to_bram_wdata107),
        .bwdata108_o(sto_to_bram_wdata108),
        .bwdata109_o(sto_to_bram_wdata109),
        .bwdata110_o(sto_to_bram_wdata110),
        .bwdata111_o(sto_to_bram_wdata111),
        // Signals to PE
        .pe_req_mul_o(pe_req_mul),
        .pe_req_add_o(pe_req_add),
        .sto2pe_src1_0_o(sto2pe_src1_0),
        .sto2pe_src1_1_o(sto2pe_src1_1),
        .sto2pe_src1_2_o(sto2pe_src1_2),
        .sto2pe_src1_3_o(sto2pe_src1_3),
        .sto2pe_src1_4_o(sto2pe_src1_4),
        .sto2pe_src1_5_o(sto2pe_src1_5),
        .sto2pe_src1_6_o(sto2pe_src1_6),
        .sto2pe_src1_7_o(sto2pe_src1_7),
        .sto2pe_src1_8_o(sto2pe_src1_8),
        .sto2pe_src1_9_o(sto2pe_src1_9),
        .sto2pe_src1_10_o(sto2pe_src1_10),
        .sto2pe_src1_11_o(sto2pe_src1_11),
        .sto2pe_src1_12_o(sto2pe_src1_12),
        .sto2pe_src1_13_o(sto2pe_src1_13),
        .sto2pe_src1_14_o(sto2pe_src1_14),
        .sto2pe_src1_15_o(sto2pe_src1_15),
        .sto2pe_src1_16_o(sto2pe_src1_16),
        .sto2pe_src1_17_o(sto2pe_src1_17),
        .sto2pe_src1_18_o(sto2pe_src1_18),
        .sto2pe_src1_19_o(sto2pe_src1_19),
        .sto2pe_src1_20_o(sto2pe_src1_20),
        .sto2pe_src1_21_o(sto2pe_src1_21),
        .sto2pe_src1_22_o(sto2pe_src1_22),
        .sto2pe_src1_23_o(sto2pe_src1_23),
        .sto2pe_src1_24_o(sto2pe_src1_24),
        .sto2pe_src1_25_o(sto2pe_src1_25),
        .sto2pe_src1_26_o(sto2pe_src1_26),
        .sto2pe_src1_27_o(sto2pe_src1_27),
        .sto2pe_src1_28_o(sto2pe_src1_28),
        .sto2pe_src1_29_o(sto2pe_src1_29),
        .sto2pe_src1_30_o(sto2pe_src1_30),
        .sto2pe_src1_31_o(sto2pe_src1_31),
        .sto2pe_src2_0_o(sto2pe_src2_0),
        .sto2pe_src2_1_o(sto2pe_src2_1),
        .sto2pe_src2_2_o(sto2pe_src2_2),
        .sto2pe_src2_3_o(sto2pe_src2_3),
        .sto2pe_src2_4_o(sto2pe_src2_4),
        .sto2pe_src2_5_o(sto2pe_src2_5),
        .sto2pe_src2_6_o(sto2pe_src2_6),
        .sto2pe_src2_7_o(sto2pe_src2_7),
        .sto2pe_src2_8_o(sto2pe_src2_8),
        .sto2pe_src2_9_o(sto2pe_src2_9),
        .sto2pe_src2_10_o(sto2pe_src2_10),
        .sto2pe_src2_11_o(sto2pe_src2_11),
        .sto2pe_src2_12_o(sto2pe_src2_12),
        .sto2pe_src2_13_o(sto2pe_src2_13),
        .sto2pe_src2_14_o(sto2pe_src2_14),
        .sto2pe_src2_15_o(sto2pe_src2_15),
        .sto2pe_src2_16_o(sto2pe_src2_16),
        .sto2pe_src2_17_o(sto2pe_src2_17),
        .sto2pe_src2_18_o(sto2pe_src2_18),
        .sto2pe_src2_19_o(sto2pe_src2_19),
        .sto2pe_src2_20_o(sto2pe_src2_20),
        .sto2pe_src2_21_o(sto2pe_src2_21),
        .sto2pe_src2_22_o(sto2pe_src2_22),
        .sto2pe_src2_23_o(sto2pe_src2_23),
        .sto2pe_src2_24_o(sto2pe_src2_24),
        .sto2pe_src2_25_o(sto2pe_src2_25),
        .sto2pe_src2_26_o(sto2pe_src2_26),
        .sto2pe_src2_27_o(sto2pe_src2_27),
        .sto2pe_src2_28_o(sto2pe_src2_28),
        .sto2pe_src2_29_o(sto2pe_src2_29),
        .sto2pe_src2_30_o(sto2pe_src2_30),
        .sto2pe_src2_31_o(sto2pe_src2_31),
        .sto2pe_src3_0_o(sto2pe_src3_0),
        .sto2pe_src3_1_o(sto2pe_src3_1),
        .sto2pe_src3_2_o(sto2pe_src3_2),
        .sto2pe_src3_3_o(sto2pe_src3_3),
        .sto2pe_src3_4_o(sto2pe_src3_4),
        .sto2pe_src3_5_o(sto2pe_src3_5),
        .sto2pe_src3_6_o(sto2pe_src3_6),
        .sto2pe_src3_7_o(sto2pe_src3_7),
        .sto2pe_src3_8_o(sto2pe_src3_8),
        .sto2pe_src3_9_o(sto2pe_src3_9),
        .sto2pe_src3_10_o(sto2pe_src3_10),
        .sto2pe_src3_11_o(sto2pe_src3_11),
        .sto2pe_src3_12_o(sto2pe_src3_12),
        .sto2pe_src3_13_o(sto2pe_src3_13),
        .sto2pe_src3_14_o(sto2pe_src3_14),
        .sto2pe_src3_15_o(sto2pe_src3_15),
        .sto2pe_src4_0_o(sto2pe_src4_0),
        .sto2pe_src4_1_o(sto2pe_src4_1),
        .sto2pe_src4_2_o(sto2pe_src4_2),
        .sto2pe_src4_3_o(sto2pe_src4_3),
        .sto2pe_src4_4_o(sto2pe_src4_4),
        .sto2pe_src4_5_o(sto2pe_src4_5),
        .sto2pe_src4_6_o(sto2pe_src4_6),
        .sto2pe_src4_7_o(sto2pe_src4_7),
        .sto2pe_src4_8_o(sto2pe_src4_8),
        .sto2pe_src4_9_o(sto2pe_src4_9),
        .sto2pe_src4_10_o(sto2pe_src4_10),
        .sto2pe_src4_11_o(sto2pe_src4_11),
        .sto2pe_src4_12_o(sto2pe_src4_12),
        .sto2pe_src4_13_o(sto2pe_src4_13),
        .sto2pe_src4_14_o(sto2pe_src4_14),
        .sto2pe_src4_15_o(sto2pe_src4_15),
        .bwmode_src1_ping_o(sto_to_bram_mod_src1),
	.bwmode_src1_pang_o(sto_to_bram_mod_src1_pang),
        .bwmode_src2_o(sto_to_bram_mod_src2),
        .bwmode_src3_o(),
        .bwmode_src4_ping_o(bram_mod_middle_ping),
        .bwmode_src4_pong_o(bram_mod_middle_pong),
        .bwmode_res_o(),
        // Signals to Memory Controller
        .sto_src_ack_o(sto_ack_o),
        .sto_src_finish_o(sto_finish_o),
        .sto_res_ack_o(sto_res_ack_o),    
        .sto_res_finish_o(sto_res_finish_o), 
        .last_mul_o(last_mul),
	//.mac_start_o(mac_start),
        .mid_res_out_finish_o(src3_mix)
);


dma_top u_dma_top(
        .clk                   (clk),
        .rst_n                 (rst_n),

        .src1_pingpang_sto_o   (A_pingpong),
        .src2_pingpang_sto_o   (B_pingpong),
	.src1_pingpang_port_o  (src1_pingpang),
	.src2_pingpang_port_o  (src2_pingpang),
	.src3_pingpang_port_o  (src3_pingpang),
        .res_pingpang_sto_o    (res_pingpong),
        .res_pingpang_port_o   (res_pingpang),

        .start_i               (dma_trans_start_r),
        .array_i               (cfg_matrix_dim_r),
        .prec_i                (mode_dma_sto),
        .mix_i                 (mixed_precision_r),
 	.sparse_i	       (cfg_is_sparse_r),
        .res_trans_cnt         (res_trans_cnt),
        .src1_addr_i           (cfg_addr_a_r),
        .src2_addr_i           (cfg_addr_b_r),
        .src3_addr_i           (cfg_addr_c_r),
	.sparse_addr_i	       (cfg_addr_mask_r),
        .res_addr_i            (cfg_addr_out_r),

        .dma_ack_o             (dma_ack),
        .dma_finish_o          (dma_finish),
        .res_dma_ack_o         (res_dma_ack),
        .res_dma_finish_o      (res_dma_finish),
        .first_start           (first_start),
        .sto_ack_i             (sto_ack_o),
        .sto_finish_i          (sto_finish_o),
        .res_sto_ack_i         (sto_res_ack_o),
        .res_sto_finish_i      (sto_res_finish_o),
        .src3_mix_i            (src3_mix),

        .src_trans_start_ff3   (src_trans_start),
        .res_trans_start       (res_trans_start),
        .src_state             (src_state),
        .res_last_o            (res_finish_all),
        .src_dma_trans_valid_o (src_dma_trans_valid),
        .src_finish_i          (src_finish),
        .res_finish_i          (res_finish),
        .sto_mask_o1           (sparse_mask1),
        .sto_mask_o2           (sparse_mask2),
        .mask_o                (dma_port_mask),
        .sparse_bwaddr_i       (to_dma_sparse_bwaddr),
        .arid                  (arid),
        .araddr                (araddr),
        .arlen                 (arlen),
        .arsize                (arsize),
        .arburst               (arburst),
        .arvalid               (arvalid),
        .arready               (arready),
        .rid                   (rid),
        .rdata                 (rdata),
        .rresp                 (rresp),
        .rlast                 (rlast),
        .rvalid                (rvalid),
        .rready                (rready),

        .awid                  (awid),
        .awaddr                (awaddr),
        .awlen                 (awlen),
        .awsize                (awsize),
        .awburst               (awburst),
        .awvalid               (awvalid),
        .awready               (awready),
        .wdata                 (wdata),
        .wstrb                 (wstrb),
        .wlast                 (wlast),
        .wvalid                (wvalid),
        .wready                (wready),

        .bid                   (bid),
        .bresp                 (bresp),
        .bvalid                (bvalid),
        .bready                (bready),

        .read_data             (src_data),
        .write_data            (fifo_dout),
        .fifo_rd_en            (fifo_rd_en),
        .fifo_empty            (fifo_empty),
        .axi_wr_finish         (axi_wr_finish)
);


dma_port_top u_port_top(
        .clk                      (clk                         ),
        .rst_n                    (rst_n                       ),
    
        //INPUT
        .sparse_i                 (cfg_is_sparse_r             ),
        .mask_i                   (dma_port_mask               ),
        .res_en_i                 (res_en),
        .src_start_i              (src_trans_start),
        .res_start_i              (res_trans_start),
        .src1_pingpang_i          (src1_pingpang),
        .src2_pingpang_i          (src2_pingpang),
        .src3_pingpang_i          (src3_pingpang),
        .res_pingpang_i           (res_pingpang),
        .src_dma_trans_valid_i    (src_dma_trans_valid),
        .src_data_i               (src_data),
        .array_i                  (cfg_matrix_dim_r),
        .prec_i                   (mode_dma_sto),
        .mix_i                    (mixed_precision_r),
        .res_trans_cnt            (res_trans_cnt),
        .src_state_i              (src_state),
        .dma_data_mem_brvalid80_i (bram_valid80),
        .dma_data_mem_brvalid88_i (bram_valid88),
        .dma_data_mem_brvalid96_i (bram_valid96),
        .dma_data_mem_brvalid104_i(bram_valid104),
        .dma_data_mem_brdata80_i  (bram_rdata80),
        .dma_data_mem_brdata81_i  (bram_rdata81),
        .dma_data_mem_brdata82_i  (bram_rdata82),
        .dma_data_mem_brdata83_i  (bram_rdata83),
        .dma_data_mem_brdata84_i  (bram_rdata84),
        .dma_data_mem_brdata85_i  (bram_rdata85),
        .dma_data_mem_brdata86_i  (bram_rdata86),
        .dma_data_mem_brdata87_i  (bram_rdata87),
        .dma_data_mem_brdata88_i  (bram_rdata88),
        .dma_data_mem_brdata89_i  (bram_rdata89),
        .dma_data_mem_brdata90_i  (bram_rdata90),
        .dma_data_mem_brdata91_i  (bram_rdata91),
        .dma_data_mem_brdata92_i  (bram_rdata92),
        .dma_data_mem_brdata93_i  (bram_rdata93),
        .dma_data_mem_brdata94_i  (bram_rdata94),
        .dma_data_mem_brdata95_i  (bram_rdata95),
        .dma_data_mem_brdata96_i  (bram_rdata96),
        .dma_data_mem_brdata97_i  (bram_rdata97),
        .dma_data_mem_brdata98_i  (bram_rdata98),
        .dma_data_mem_brdata99_i  (bram_rdata99),
        .dma_data_mem_brdata100_i (bram_rdata100),
        .dma_data_mem_brdata101_i (bram_rdata101),
        .dma_data_mem_brdata102_i (bram_rdata102),
        .dma_data_mem_brdata103_i (bram_rdata103),
        .dma_data_mem_brdata104_i (bram_rdata104),
        .dma_data_mem_brdata105_i (bram_rdata105),
        .dma_data_mem_brdata106_i (bram_rdata106),
        .dma_data_mem_brdata107_i (bram_rdata107),
        .dma_data_mem_brdata108_i (bram_rdata108),
        .dma_data_mem_brdata109_i (bram_rdata109),
        .dma_data_mem_brdata110_i (bram_rdata110),
        .dma_data_mem_brdata111_i (bram_rdata111),
    
        //OUTPUT
        .src_finish_o            (src_finish),
        .res_finish_o            (res_finish),
        .fifo_wr_en_o            (fifo_wr_en),
        .res_data_o              (fifo_din),
        .sparse_bwaddr_o         (to_dma_sparse_bwaddr),
        //brwen
        .dma_data_mem_bwren00_o  (bram_bwren0),
        .dma_data_mem_bwren01_o  (bram_bwren1),
        .dma_data_mem_bwren02_o  (bram_bwren2),
        .dma_data_mem_bwren03_o  (bram_bwren3),
        .dma_data_mem_bwren04_o  (bram_bwren4),
        .dma_data_mem_bwren05_o  (bram_bwren5),     
        .dma_data_mem_bwren06_o  (bram_bwren6),
        .dma_data_mem_bwren07_o  (bram_bwren7),
        .dma_data_mem_bwren08_o  (bram_bwren8),
        .dma_data_mem_bwren09_o  (bram_bwren9),
        .dma_data_mem_bwren10_o  (bram_bwren10),
        .dma_data_mem_bwren11_o  (bram_bwren11),
        .dma_data_mem_bwren12_o  (bram_bwren12),
        .dma_data_mem_bwren13_o  (bram_bwren13),
        .dma_data_mem_bwren14_o  (bram_bwren14),
        .dma_data_mem_bwren15_o  (bram_bwren15),
        .dma_data_mem_bwren16_o  (bram_bwren16),
        .dma_data_mem_bwren17_o  (bram_bwren17),
        .dma_data_mem_bwren18_o  (bram_bwren18),
        .dma_data_mem_bwren19_o  (bram_bwren19),
        .dma_data_mem_bwren20_o  (bram_bwren20),
        .dma_data_mem_bwren21_o  (bram_bwren21),
        .dma_data_mem_bwren22_o  (bram_bwren22),
        .dma_data_mem_bwren23_o  (bram_bwren23),
        .dma_data_mem_bwren24_o  (bram_bwren24),
        .dma_data_mem_bwren25_o  (bram_bwren25),
        .dma_data_mem_bwren26_o  (bram_bwren26),
        .dma_data_mem_bwren27_o  (bram_bwren27),
        .dma_data_mem_bwren28_o  (bram_bwren28),
        .dma_data_mem_bwren29_o  (bram_bwren29),
        .dma_data_mem_bwren30_o  (bram_bwren30),
        .dma_data_mem_bwren31_o  (bram_bwren31),
        .dma_data_mem_bwren32_o  (bram_bwren32),
        .dma_data_mem_bwren33_o  (bram_bwren33),
        .dma_data_mem_bwren34_o  (bram_bwren34),
        .dma_data_mem_bwren35_o  (bram_bwren35),
        .dma_data_mem_bwren36_o  (bram_bwren36),
        .dma_data_mem_bwren37_o  (bram_bwren37),
        .dma_data_mem_bwren38_o  (bram_bwren38),
        .dma_data_mem_bwren39_o  (bram_bwren39),
        .dma_data_mem_bwren40_o  (bram_bwren40),
        .dma_data_mem_bwren41_o  (bram_bwren41),
        .dma_data_mem_bwren42_o  (bram_bwren42),
        .dma_data_mem_bwren43_o  (bram_bwren43),
        .dma_data_mem_bwren44_o  (bram_bwren44),
        .dma_data_mem_bwren45_o  (bram_bwren45),
        .dma_data_mem_bwren46_o  (bram_bwren46),
        .dma_data_mem_bwren47_o  (bram_bwren47),
        .dma_data_mem_bwren48_o  (bram_bwren48),
        .dma_data_mem_bwren49_o  (bram_bwren49),
        .dma_data_mem_bwren50_o  (bram_bwren50),
        .dma_data_mem_bwren51_o  (bram_bwren51),
        .dma_data_mem_bwren52_o  (bram_bwren52),
        .dma_data_mem_bwren53_o  (bram_bwren53),
        .dma_data_mem_bwren54_o  (bram_bwren54),
        .dma_data_mem_bwren55_o  (bram_bwren55),
        .dma_data_mem_bwren56_o  (bram_bwren56),
        .dma_data_mem_bwren57_o  (bram_bwren57),
        .dma_data_mem_bwren58_o  (bram_bwren58),
        .dma_data_mem_bwren59_o  (bram_bwren59),
        .dma_data_mem_bwren60_o  (bram_bwren60),
        .dma_data_mem_bwren61_o  (bram_bwren61),
        .dma_data_mem_bwren62_o  (bram_bwren62),
        .dma_data_mem_bwren63_o  (bram_bwren63),
        .dma_data_mem_bwren80_o  (),
        .dma_data_mem_bwren81_o  (),
        .dma_data_mem_bwren82_o  (),
        .dma_data_mem_bwren83_o  (),
        .dma_data_mem_bwren84_o  (),
        .dma_data_mem_bwren85_o  (),
        .dma_data_mem_bwren86_o  (),
        .dma_data_mem_bwren87_o  (),
        .dma_data_mem_bwren88_o  (),
        .dma_data_mem_bwren89_o  (),
        .dma_data_mem_bwren90_o  (),
        .dma_data_mem_bwren91_o  (),
        .dma_data_mem_bwren92_o  (),
        .dma_data_mem_bwren93_o  (),
        .dma_data_mem_bwren94_o  (),
        .dma_data_mem_bwren95_o  (),
        .dma_data_mem_bwren96_o  (dma_to_bram_bwren96),
        .dma_data_mem_bwren97_o  (dma_to_bram_bwren97),
        .dma_data_mem_bwren98_o  (dma_to_bram_bwren98),
        .dma_data_mem_bwren99_o  (dma_to_bram_bwren99),
        .dma_data_mem_bwren100_o (dma_to_bram_bwren100),
        .dma_data_mem_bwren101_o (dma_to_bram_bwren101),
        .dma_data_mem_bwren102_o (dma_to_bram_bwren102),
        .dma_data_mem_bwren103_o (dma_to_bram_bwren103),
        .dma_data_mem_bwren104_o (dma_to_bram_bwren104),
        .dma_data_mem_bwren105_o (dma_to_bram_bwren105),
        .dma_data_mem_bwren106_o (dma_to_bram_bwren106),
        .dma_data_mem_bwren107_o (dma_to_bram_bwren107),
        .dma_data_mem_bwren108_o (dma_to_bram_bwren108),
        .dma_data_mem_bwren109_o (dma_to_bram_bwren109),
        .dma_data_mem_bwren110_o (dma_to_bram_bwren110),
        .dma_data_mem_bwren111_o (dma_to_bram_bwren111),
    
        //bwmod
        .dma_data_mem_bwmod00_o  (dma_to_bram_mod_src),
        .dma_data_mem_bwmod01_o  (),
        .dma_data_mem_bwmod02_o  (),
        .dma_data_mem_bwmod03_o  (),
        .dma_data_mem_bwmod04_o  (),
        .dma_data_mem_bwmod05_o  (),
        .dma_data_mem_bwmod06_o  (),
        .dma_data_mem_bwmod07_o  (),
        .dma_data_mem_bwmod08_o  (),
        .dma_data_mem_bwmod09_o  (),
        .dma_data_mem_bwmod10_o  (),
        .dma_data_mem_bwmod11_o  (),
        .dma_data_mem_bwmod12_o  (),
        .dma_data_mem_bwmod13_o  (),
        .dma_data_mem_bwmod14_o  (),
        .dma_data_mem_bwmod15_o  (),
        .dma_data_mem_bwmod16_o  (dma_to_bram_mod_src_pang),
        .dma_data_mem_bwmod17_o  (),
        .dma_data_mem_bwmod18_o  (),
        .dma_data_mem_bwmod19_o  (),
        .dma_data_mem_bwmod20_o  (),
        .dma_data_mem_bwmod21_o  (),
        .dma_data_mem_bwmod22_o  (),
        .dma_data_mem_bwmod23_o  (),
        .dma_data_mem_bwmod24_o  (),
        .dma_data_mem_bwmod25_o  (),
        .dma_data_mem_bwmod26_o  (),
        .dma_data_mem_bwmod27_o  (),
        .dma_data_mem_bwmod28_o  (),
        .dma_data_mem_bwmod29_o  (),
        .dma_data_mem_bwmod30_o  (),
        .dma_data_mem_bwmod31_o  (),
        .dma_data_mem_bwmod32_o  (dma_to_bram_mod_src2_0),
        .dma_data_mem_bwmod33_o  (dma_to_bram_mod_src2_1),
        .dma_data_mem_bwmod34_o  (dma_to_bram_mod_src2_2),
        .dma_data_mem_bwmod35_o  (dma_to_bram_mod_src2_3),
        .dma_data_mem_bwmod36_o  (dma_to_bram_mod_src2_4),
        .dma_data_mem_bwmod37_o  (dma_to_bram_mod_src2_5),
        .dma_data_mem_bwmod38_o  (dma_to_bram_mod_src2_6),
        .dma_data_mem_bwmod39_o  (dma_to_bram_mod_src2_7),


    
        //bce
        .dma_data_mem_bce00_o    (dma_to_bram_bce0),
        .dma_data_mem_bce01_o    (dma_to_bram_bce1),
        .dma_data_mem_bce02_o    (dma_to_bram_bce2),
        .dma_data_mem_bce03_o    (dma_to_bram_bce3),
        .dma_data_mem_bce04_o    (dma_to_bram_bce4),
        .dma_data_mem_bce05_o    (dma_to_bram_bce5),
        .dma_data_mem_bce06_o    (dma_to_bram_bce6),
        .dma_data_mem_bce07_o    (dma_to_bram_bce7),
        .dma_data_mem_bce08_o    (dma_to_bram_bce8),
        .dma_data_mem_bce09_o    (dma_to_bram_bce9),
        .dma_data_mem_bce10_o    (dma_to_bram_bce10),
        .dma_data_mem_bce11_o    (dma_to_bram_bce11),
        .dma_data_mem_bce12_o    (dma_to_bram_bce12),
        .dma_data_mem_bce13_o    (dma_to_bram_bce13),
        .dma_data_mem_bce14_o    (dma_to_bram_bce14),
        .dma_data_mem_bce15_o    (dma_to_bram_bce15),
        .dma_data_mem_bce16_o    (dma_to_bram_bce16),
        .dma_data_mem_bce17_o    (dma_to_bram_bce17),
        .dma_data_mem_bce18_o    (dma_to_bram_bce18),
        .dma_data_mem_bce19_o    (dma_to_bram_bce19),
        .dma_data_mem_bce20_o    (dma_to_bram_bce20),
        .dma_data_mem_bce21_o    (dma_to_bram_bce21),
        .dma_data_mem_bce22_o    (dma_to_bram_bce22),
        .dma_data_mem_bce23_o    (dma_to_bram_bce23),
        .dma_data_mem_bce24_o    (dma_to_bram_bce24),
        .dma_data_mem_bce25_o    (dma_to_bram_bce25),
        .dma_data_mem_bce26_o    (dma_to_bram_bce26),
        .dma_data_mem_bce27_o    (dma_to_bram_bce27),
        .dma_data_mem_bce28_o    (dma_to_bram_bce28),
        .dma_data_mem_bce29_o    (dma_to_bram_bce29),
        .dma_data_mem_bce30_o    (dma_to_bram_bce30),
        .dma_data_mem_bce31_o    (dma_to_bram_bce31),
        .dma_data_mem_bce32_o    (dma_to_bram_bce32),
        .dma_data_mem_bce33_o    (dma_to_bram_bce33),
        .dma_data_mem_bce34_o    (dma_to_bram_bce34),
        .dma_data_mem_bce35_o    (dma_to_bram_bce35),
        .dma_data_mem_bce36_o    (dma_to_bram_bce36),
        .dma_data_mem_bce37_o    (dma_to_bram_bce37),
        .dma_data_mem_bce38_o    (dma_to_bram_bce38),
        .dma_data_mem_bce39_o    (dma_to_bram_bce39),
        .dma_data_mem_bce40_o    (dma_to_bram_bce40),
        .dma_data_mem_bce41_o    (dma_to_bram_bce41),
        .dma_data_mem_bce42_o    (dma_to_bram_bce42),
        .dma_data_mem_bce43_o    (dma_to_bram_bce43),
        .dma_data_mem_bce44_o    (dma_to_bram_bce44),
        .dma_data_mem_bce45_o    (dma_to_bram_bce45),
        .dma_data_mem_bce46_o    (dma_to_bram_bce46),
        .dma_data_mem_bce47_o    (dma_to_bram_bce47),
        .dma_data_mem_bce48_o    (dma_to_bram_bce48),
        .dma_data_mem_bce49_o    (dma_to_bram_bce49),
        .dma_data_mem_bce50_o    (dma_to_bram_bce50),
        .dma_data_mem_bce51_o    (dma_to_bram_bce51),
        .dma_data_mem_bce52_o    (dma_to_bram_bce52),
        .dma_data_mem_bce53_o    (dma_to_bram_bce53),
        .dma_data_mem_bce54_o    (dma_to_bram_bce54),
        .dma_data_mem_bce55_o    (dma_to_bram_bce55),
        .dma_data_mem_bce56_o    (dma_to_bram_bce56),
        .dma_data_mem_bce57_o    (dma_to_bram_bce57),
        .dma_data_mem_bce58_o    (dma_to_bram_bce58),
        .dma_data_mem_bce59_o    (dma_to_bram_bce59),
        .dma_data_mem_bce60_o    (dma_to_bram_bce60),
        .dma_data_mem_bce61_o    (dma_to_bram_bce61),
        .dma_data_mem_bce62_o    (dma_to_bram_bce62),
        .dma_data_mem_bce63_o    (dma_to_bram_bce63),
        .dma_data_mem_bce80_o    (dma_to_bram_bce80),
        .dma_data_mem_bce81_o    (dma_to_bram_bce81),
        .dma_data_mem_bce82_o    (dma_to_bram_bce82),
        .dma_data_mem_bce83_o    (dma_to_bram_bce83),
        .dma_data_mem_bce84_o    (dma_to_bram_bce84),
        .dma_data_mem_bce85_o    (dma_to_bram_bce85),
        .dma_data_mem_bce86_o    (dma_to_bram_bce86),
        .dma_data_mem_bce87_o    (dma_to_bram_bce87),
        .dma_data_mem_bce88_o    (dma_to_bram_bce88),
        .dma_data_mem_bce89_o    (dma_to_bram_bce89),
        .dma_data_mem_bce90_o    (dma_to_bram_bce90),
        .dma_data_mem_bce91_o    (dma_to_bram_bce91),
        .dma_data_mem_bce92_o    (dma_to_bram_bce92),
        .dma_data_mem_bce93_o    (dma_to_bram_bce93),
        .dma_data_mem_bce94_o    (dma_to_bram_bce94),
        .dma_data_mem_bce95_o    (dma_to_bram_bce95),
        .dma_data_mem_bce96_o    (dma_to_bram_bce96),
        .dma_data_mem_bce97_o    (dma_to_bram_bce97),
        .dma_data_mem_bce98_o    (dma_to_bram_bce98),
        .dma_data_mem_bce99_o    (dma_to_bram_bce99),
        .dma_data_mem_bce100_o   (dma_to_bram_bce100),
        .dma_data_mem_bce101_o   (dma_to_bram_bce101),
        .dma_data_mem_bce102_o   (dma_to_bram_bce102),
        .dma_data_mem_bce103_o   (dma_to_bram_bce103),
        .dma_data_mem_bce104_o   (dma_to_bram_bce104),
        .dma_data_mem_bce105_o   (dma_to_bram_bce105),
        .dma_data_mem_bce106_o   (dma_to_bram_bce106),
        .dma_data_mem_bce107_o   (dma_to_bram_bce107),
        .dma_data_mem_bce108_o   (dma_to_bram_bce108),
        .dma_data_mem_bce109_o   (dma_to_bram_bce109),
        .dma_data_mem_bce110_o   (dma_to_bram_bce110),
        .dma_data_mem_bce111_o   (dma_to_bram_bce111),
    
        //bwaddr
        .dma_data_mem_bwaddr00_o (dma_to_bram_waddr0),
        .dma_data_mem_bwaddr01_o (dma_to_bram_waddr1),
        .dma_data_mem_bwaddr02_o (dma_to_bram_waddr2),
        .dma_data_mem_bwaddr03_o (dma_to_bram_waddr3),
        .dma_data_mem_bwaddr04_o (dma_to_bram_waddr4),
        .dma_data_mem_bwaddr05_o (dma_to_bram_waddr5),
        .dma_data_mem_bwaddr06_o (dma_to_bram_waddr6),
        .dma_data_mem_bwaddr07_o (dma_to_bram_waddr7),
        .dma_data_mem_bwaddr08_o (dma_to_bram_waddr8),
        .dma_data_mem_bwaddr09_o (dma_to_bram_waddr9),
        .dma_data_mem_bwaddr10_o (dma_to_bram_waddr10),
        .dma_data_mem_bwaddr11_o (dma_to_bram_waddr11),
        .dma_data_mem_bwaddr12_o (dma_to_bram_waddr12),
        .dma_data_mem_bwaddr13_o (dma_to_bram_waddr13),
        .dma_data_mem_bwaddr14_o (dma_to_bram_waddr14),
        .dma_data_mem_bwaddr15_o (dma_to_bram_waddr15),
        .dma_data_mem_bwaddr16_o (dma_to_bram_waddr16),
        .dma_data_mem_bwaddr17_o (dma_to_bram_waddr17),
        .dma_data_mem_bwaddr18_o (dma_to_bram_waddr18),
        .dma_data_mem_bwaddr19_o (dma_to_bram_waddr19),
        .dma_data_mem_bwaddr20_o (dma_to_bram_waddr20),
        .dma_data_mem_bwaddr21_o (dma_to_bram_waddr21),
        .dma_data_mem_bwaddr22_o (dma_to_bram_waddr22),
        .dma_data_mem_bwaddr23_o (dma_to_bram_waddr23),
        .dma_data_mem_bwaddr24_o (dma_to_bram_waddr24),
        .dma_data_mem_bwaddr25_o (dma_to_bram_waddr25),
        .dma_data_mem_bwaddr26_o (dma_to_bram_waddr26),
        .dma_data_mem_bwaddr27_o (dma_to_bram_waddr27),
        .dma_data_mem_bwaddr28_o (dma_to_bram_waddr28),
        .dma_data_mem_bwaddr29_o (dma_to_bram_waddr29),
        .dma_data_mem_bwaddr30_o (dma_to_bram_waddr30),
        .dma_data_mem_bwaddr31_o (dma_to_bram_waddr31),
        .dma_data_mem_bwaddr32_o (dma_to_bram_waddr32),
        .dma_data_mem_bwaddr33_o (dma_to_bram_waddr33),
        .dma_data_mem_bwaddr34_o (dma_to_bram_waddr34),
        .dma_data_mem_bwaddr35_o (dma_to_bram_waddr35),
        .dma_data_mem_bwaddr36_o (dma_to_bram_waddr36),
        .dma_data_mem_bwaddr37_o (dma_to_bram_waddr37),
        .dma_data_mem_bwaddr38_o (dma_to_bram_waddr38),
        .dma_data_mem_bwaddr39_o (dma_to_bram_waddr39),
        .dma_data_mem_bwaddr40_o (dma_to_bram_waddr40),
        .dma_data_mem_bwaddr41_o (dma_to_bram_waddr41),
        .dma_data_mem_bwaddr42_o (dma_to_bram_waddr42),
        .dma_data_mem_bwaddr43_o (dma_to_bram_waddr43),
        .dma_data_mem_bwaddr44_o (dma_to_bram_waddr44),
        .dma_data_mem_bwaddr45_o (dma_to_bram_waddr45),
        .dma_data_mem_bwaddr46_o (dma_to_bram_waddr46),
        .dma_data_mem_bwaddr47_o (dma_to_bram_waddr47),
        .dma_data_mem_bwaddr48_o (dma_to_bram_waddr48),
        .dma_data_mem_bwaddr49_o (dma_to_bram_waddr49),
        .dma_data_mem_bwaddr50_o (dma_to_bram_waddr50),
        .dma_data_mem_bwaddr51_o (dma_to_bram_waddr51),
        .dma_data_mem_bwaddr52_o (dma_to_bram_waddr52),
        .dma_data_mem_bwaddr53_o (dma_to_bram_waddr53),
        .dma_data_mem_bwaddr54_o (dma_to_bram_waddr54),
        .dma_data_mem_bwaddr55_o (dma_to_bram_waddr55),
        .dma_data_mem_bwaddr56_o (dma_to_bram_waddr56),
        .dma_data_mem_bwaddr57_o (dma_to_bram_waddr57),
        .dma_data_mem_bwaddr58_o (dma_to_bram_waddr58),
        .dma_data_mem_bwaddr59_o (dma_to_bram_waddr59),
        .dma_data_mem_bwaddr60_o (dma_to_bram_waddr60),
        .dma_data_mem_bwaddr61_o (dma_to_bram_waddr61),
        .dma_data_mem_bwaddr62_o (dma_to_bram_waddr62),
        .dma_data_mem_bwaddr63_o (dma_to_bram_waddr63),

        .dma_data_mem_bwaddr96_o (dma_to_bram_waddr96),
        .dma_data_mem_bwaddr97_o (dma_to_bram_waddr97),
        .dma_data_mem_bwaddr98_o (dma_to_bram_waddr98),
        .dma_data_mem_bwaddr99_o (dma_to_bram_waddr99),
        .dma_data_mem_bwaddr100_o (dma_to_bram_waddr100),
        .dma_data_mem_bwaddr101_o (dma_to_bram_waddr101),
        .dma_data_mem_bwaddr102_o (dma_to_bram_waddr102),
        .dma_data_mem_bwaddr103_o (dma_to_bram_waddr103),
        .dma_data_mem_bwaddr104_o (dma_to_bram_waddr104),
        .dma_data_mem_bwaddr105_o (dma_to_bram_waddr105),
        .dma_data_mem_bwaddr106_o (dma_to_bram_waddr106),
        .dma_data_mem_bwaddr107_o (dma_to_bram_waddr107),
        .dma_data_mem_bwaddr108_o (dma_to_bram_waddr108),
        .dma_data_mem_bwaddr109_o (dma_to_bram_waddr109),
        .dma_data_mem_bwaddr110_o (dma_to_bram_waddr110),
        .dma_data_mem_bwaddr111_o (dma_to_bram_waddr111),
 
        //braddr
        .dma_data_mem_braddr80_o  (dma_to_bram_raddr80),
        .dma_data_mem_braddr81_o  (dma_to_bram_raddr81),
        .dma_data_mem_braddr82_o  (dma_to_bram_raddr82),
        .dma_data_mem_braddr83_o  (dma_to_bram_raddr83),
        .dma_data_mem_braddr84_o  (dma_to_bram_raddr84),
        .dma_data_mem_braddr85_o  (dma_to_bram_raddr85),
        .dma_data_mem_braddr86_o  (dma_to_bram_raddr86),
        .dma_data_mem_braddr87_o  (dma_to_bram_raddr87),
        .dma_data_mem_braddr88_o  (dma_to_bram_raddr88),
        .dma_data_mem_braddr89_o  (dma_to_bram_raddr89),
        .dma_data_mem_braddr90_o  (dma_to_bram_raddr90),
        .dma_data_mem_braddr91_o  (dma_to_bram_raddr91),
        .dma_data_mem_braddr92_o  (dma_to_bram_raddr92),
        .dma_data_mem_braddr93_o  (dma_to_bram_raddr93),
        .dma_data_mem_braddr94_o  (dma_to_bram_raddr94),
        .dma_data_mem_braddr95_o  (dma_to_bram_raddr95),
        .dma_data_mem_braddr96_o  (dma_to_bram_raddr96),
        .dma_data_mem_braddr97_o  (dma_to_bram_raddr97),
        .dma_data_mem_braddr98_o  (dma_to_bram_raddr98),
        .dma_data_mem_braddr99_o  (dma_to_bram_raddr99),
        .dma_data_mem_braddr100_o (dma_to_bram_raddr100),
        .dma_data_mem_braddr101_o (dma_to_bram_raddr101),
        .dma_data_mem_braddr102_o (dma_to_bram_raddr102),
        .dma_data_mem_braddr103_o (dma_to_bram_raddr103),
        .dma_data_mem_braddr104_o (dma_to_bram_raddr104),
        .dma_data_mem_braddr105_o (dma_to_bram_raddr105),
        .dma_data_mem_braddr106_o (dma_to_bram_raddr106),
        .dma_data_mem_braddr107_o (dma_to_bram_raddr107),
        .dma_data_mem_braddr108_o (dma_to_bram_raddr108),
        .dma_data_mem_braddr109_o (dma_to_bram_raddr109),
        .dma_data_mem_braddr110_o (dma_to_bram_raddr110),
        .dma_data_mem_braddr111_o (dma_to_bram_raddr111),
    
        //bwdata
        .dma_data_mem_bwdata00_o (bram_wdata0),
        .dma_data_mem_bwdata01_o (bram_wdata1),
        .dma_data_mem_bwdata02_o (bram_wdata2),
        .dma_data_mem_bwdata03_o (bram_wdata3),
        .dma_data_mem_bwdata04_o (bram_wdata4),
        .dma_data_mem_bwdata05_o (bram_wdata5),
        .dma_data_mem_bwdata06_o (bram_wdata6),
        .dma_data_mem_bwdata07_o (bram_wdata7),
        .dma_data_mem_bwdata08_o (bram_wdata8),
        .dma_data_mem_bwdata09_o (bram_wdata9),
        .dma_data_mem_bwdata10_o (bram_wdata10),
        .dma_data_mem_bwdata11_o (bram_wdata11),
        .dma_data_mem_bwdata12_o (bram_wdata12),
        .dma_data_mem_bwdata13_o (bram_wdata13),
        .dma_data_mem_bwdata14_o (bram_wdata14),
        .dma_data_mem_bwdata15_o (bram_wdata15),
        .dma_data_mem_bwdata16_o (bram_wdata16),
        .dma_data_mem_bwdata17_o (bram_wdata17),
        .dma_data_mem_bwdata18_o (bram_wdata18),
        .dma_data_mem_bwdata19_o (bram_wdata19),
        .dma_data_mem_bwdata20_o (bram_wdata20),
        .dma_data_mem_bwdata21_o (bram_wdata21),
        .dma_data_mem_bwdata22_o (bram_wdata22),
        .dma_data_mem_bwdata23_o (bram_wdata23),
        .dma_data_mem_bwdata24_o (bram_wdata24),
        .dma_data_mem_bwdata25_o (bram_wdata25),
        .dma_data_mem_bwdata26_o (bram_wdata26),
        .dma_data_mem_bwdata27_o (bram_wdata27),
        .dma_data_mem_bwdata28_o (bram_wdata28),
        .dma_data_mem_bwdata29_o (bram_wdata29),
        .dma_data_mem_bwdata30_o (bram_wdata30),
        .dma_data_mem_bwdata31_o (bram_wdata31),
        .dma_data_mem_bwdata32_o (bram_wdata32),
        .dma_data_mem_bwdata33_o (bram_wdata33),
        .dma_data_mem_bwdata34_o (bram_wdata34),
        .dma_data_mem_bwdata35_o (bram_wdata35),
        .dma_data_mem_bwdata36_o (bram_wdata36),
        .dma_data_mem_bwdata37_o (bram_wdata37),
        .dma_data_mem_bwdata38_o (bram_wdata38),
        .dma_data_mem_bwdata39_o (bram_wdata39),
        .dma_data_mem_bwdata40_o (bram_wdata40),
        .dma_data_mem_bwdata41_o (bram_wdata41),
        .dma_data_mem_bwdata42_o (bram_wdata42),
        .dma_data_mem_bwdata43_o (bram_wdata43),
        .dma_data_mem_bwdata44_o (bram_wdata44),
        .dma_data_mem_bwdata45_o (bram_wdata45),
        .dma_data_mem_bwdata46_o (bram_wdata46),
        .dma_data_mem_bwdata47_o (bram_wdata47),
        .dma_data_mem_bwdata48_o (bram_wdata48),
        .dma_data_mem_bwdata49_o (bram_wdata49),
        .dma_data_mem_bwdata50_o (bram_wdata50),
        .dma_data_mem_bwdata51_o (bram_wdata51),
        .dma_data_mem_bwdata52_o (bram_wdata52),
        .dma_data_mem_bwdata53_o (bram_wdata53),
        .dma_data_mem_bwdata54_o (bram_wdata54),
        .dma_data_mem_bwdata55_o (bram_wdata55),
        .dma_data_mem_bwdata56_o (bram_wdata56),
        .dma_data_mem_bwdata57_o (bram_wdata57),
        .dma_data_mem_bwdata58_o (bram_wdata58),
        .dma_data_mem_bwdata59_o (bram_wdata59),
        .dma_data_mem_bwdata60_o (bram_wdata60),
        .dma_data_mem_bwdata61_o (bram_wdata61),
        .dma_data_mem_bwdata62_o (bram_wdata62),
        .dma_data_mem_bwdata63_o (bram_wdata63),

        .dma_data_mem_bwdata96_o (dma_to_bram_wdata96),
        .dma_data_mem_bwdata97_o (dma_to_bram_wdata97),
        .dma_data_mem_bwdata98_o (dma_to_bram_wdata98),
        .dma_data_mem_bwdata99_o (dma_to_bram_wdata99),
        .dma_data_mem_bwdata100_o (dma_to_bram_wdata100),
        .dma_data_mem_bwdata101_o (dma_to_bram_wdata101),
        .dma_data_mem_bwdata102_o (dma_to_bram_wdata102),
        .dma_data_mem_bwdata103_o (dma_to_bram_wdata103),
        .dma_data_mem_bwdata104_o (dma_to_bram_wdata104),
        .dma_data_mem_bwdata105_o (dma_to_bram_wdata105),
        .dma_data_mem_bwdata106_o (dma_to_bram_wdata106),
        .dma_data_mem_bwdata107_o (dma_to_bram_wdata107),
        .dma_data_mem_bwdata108_o (dma_to_bram_wdata108),
        .dma_data_mem_bwdata109_o (dma_to_bram_wdata109),
        .dma_data_mem_bwdata110_o (dma_to_bram_wdata110),
        .dma_data_mem_bwdata111_o (dma_to_bram_wdata111)

);
BRAM_wrapper_src1 bram_src1(
        .clk(clk),
        .rst_n(rst_n),
        .bce0(bram_bce0),
        .bce1(bram_bce1),
        .bce2(bram_bce2),
        .bce3(bram_bce3),
        .bce4(bram_bce4),
        .bce5(bram_bce5),
        .bce6(bram_bce6),
        .bce7(bram_bce7),
        .bce8(bram_bce8),
        .bce9(bram_bce9),
        .bce10(bram_bce10),
        .bce11(bram_bce11),
        .bce12(bram_bce12),
        .bce13(bram_bce13),
        .bce14(bram_bce14),
        .bce15(bram_bce15),
        .bce16(bram_bce16),
        .bce17(bram_bce17),
        .bce18(bram_bce18),
        .bce19(bram_bce19),
        .bce20(bram_bce20),
        .bce21(bram_bce21),
        .bce22(bram_bce22),
        .bce23(bram_bce23),
        .bce24(bram_bce24),
        .bce25(bram_bce25),
        .bce26(bram_bce26),
        .bce27(bram_bce27),
        .bce28(bram_bce28),
        .bce29(bram_bce29),
        .bce30(bram_bce30),
        .bce31(bram_bce31),
        .mod0(bram_mod_src1),
        .mod1(bram_mod_src1),
        .mod2(bram_mod_src1),
        .mod3(bram_mod_src1),
        .mod4(bram_mod_src1),
        .mod5(bram_mod_src1),
        .mod6(bram_mod_src1),
        .mod7(bram_mod_src1),
        .mod8(bram_mod_src1),
        .mod9(bram_mod_src1),
        .mod10(bram_mod_src1),
        .mod11(bram_mod_src1),
        .mod12(bram_mod_src1),
        .mod13(bram_mod_src1),
        .mod14(bram_mod_src1),
        .mod15(bram_mod_src1),
        .mod16(bram_mod_src1_pang),
        .mod17(bram_mod_src1_pang),
        .mod18(bram_mod_src1_pang),
        .mod19(bram_mod_src1_pang),
        .mod20(bram_mod_src1_pang),
        .mod21(bram_mod_src1_pang),
        .mod22(bram_mod_src1_pang),
        .mod23(bram_mod_src1_pang),
        .mod24(bram_mod_src1_pang),
        .mod25(bram_mod_src1_pang),
        .mod26(bram_mod_src1_pang),
        .mod27(bram_mod_src1_pang),
        .mod28(bram_mod_src1_pang),
        .mod29(bram_mod_src1_pang),
        .mod30(bram_mod_src1_pang),
        .mod31(bram_mod_src1_pang),
        .bwren0(bram_bwren0),
        .bwren1(bram_bwren1),
        .bwren2(bram_bwren2),
        .bwren3(bram_bwren3),
        .bwren4(bram_bwren4),
        .bwren5(bram_bwren5),
        .bwren6(bram_bwren6),
        .bwren7(bram_bwren7),
        .bwren8(bram_bwren8),
        .bwren9(bram_bwren9),
        .bwren10(bram_bwren10),
        .bwren11(bram_bwren11),
        .bwren12(bram_bwren12),
        .bwren13(bram_bwren13),
        .bwren14(bram_bwren14),
        .bwren15(bram_bwren15),
        .bwren16(bram_bwren16),
        .bwren17(bram_bwren17),
        .bwren18(bram_bwren18),
        .bwren19(bram_bwren19),
        .bwren20(bram_bwren20),
        .bwren21(bram_bwren21),
        .bwren22(bram_bwren22),
        .bwren23(bram_bwren23),
        .bwren24(bram_bwren24),
        .bwren25(bram_bwren25),
        .bwren26(bram_bwren26),
        .bwren27(bram_bwren27),
        .bwren28(bram_bwren28),
        .bwren29(bram_bwren29),
        .bwren30(bram_bwren30),
        .bwren31(bram_bwren31),
        .addr0(bram_addr0),
        .addr1(bram_addr1),
        .addr2(bram_addr2),
        .addr3(bram_addr3),
        .addr4(bram_addr4),
        .addr5(bram_addr5),
        .addr6(bram_addr6),
        .addr7(bram_addr7),
        .addr8(bram_addr8),
        .addr9(bram_addr9),
        .addr10(bram_addr10),
        .addr11(bram_addr11),
        .addr12(bram_addr12),
        .addr13(bram_addr13),
        .addr14(bram_addr14),
        .addr15(bram_addr15),
        .addr16(bram_addr16),
        .addr17(bram_addr17),
        .addr18(bram_addr18),
        .addr19(bram_addr19),
        .addr20(bram_addr20),
        .addr21(bram_addr21),
        .addr22(bram_addr22),
        .addr23(bram_addr23),
        .addr24(bram_addr24),
        .addr25(bram_addr25),
        .addr26(bram_addr26),
        .addr27(bram_addr27),
        .addr28(bram_addr28),
        .addr29(bram_addr29),
        .addr30(bram_addr30),
        .addr31(bram_addr31),
        .bwdata0(bram_wdata0),
        .bwdata1(bram_wdata1),
        .bwdata2(bram_wdata2),
        .bwdata3(bram_wdata3),
        .bwdata4(bram_wdata4),
        .bwdata5(bram_wdata5),
        .bwdata6(bram_wdata6),
        .bwdata7(bram_wdata7),
        .bwdata8(bram_wdata8),
        .bwdata9(bram_wdata9),
        .bwdata10(bram_wdata10),
        .bwdata11(bram_wdata11),
        .bwdata12(bram_wdata12),
        .bwdata13(bram_wdata13),
        .bwdata14(bram_wdata14),
        .bwdata15(bram_wdata15),
        .bwdata16(bram_wdata16),
        .bwdata17(bram_wdata17),
        .bwdata18(bram_wdata18),
        .bwdata19(bram_wdata19),
        .bwdata20(bram_wdata20),
        .bwdata21(bram_wdata21),
        .bwdata22(bram_wdata22),
        .bwdata23(bram_wdata23),
        .bwdata24(bram_wdata24),
        .bwdata25(bram_wdata25),
        .bwdata26(bram_wdata26),
        .bwdata27(bram_wdata27),
        .bwdata28(bram_wdata28),
        .bwdata29(bram_wdata29),
        .bwdata30(bram_wdata30),
        .bwdata31(bram_wdata31),
        .brdata0(bram_rdata0),
        .brdata1(bram_rdata1),
        .brdata2(bram_rdata2),
        .brdata3(bram_rdata3),
        .brdata4(bram_rdata4),
        .brdata5(bram_rdata5),
        .brdata6(bram_rdata6),
        .brdata7(bram_rdata7),
        .brdata8(bram_rdata8),
        .brdata9(bram_rdata9),
        .brdata10(bram_rdata10),
        .brdata11(bram_rdata11),
        .brdata12(bram_rdata12),
        .brdata13(bram_rdata13),
        .brdata14(bram_rdata14),
        .brdata15(bram_rdata15),
        .brdata16(bram_rdata16),
        .brdata17(bram_rdata17),
        .brdata18(bram_rdata18),
        .brdata19(bram_rdata19),
        .brdata20(bram_rdata20),
        .brdata21(bram_rdata21),
        .brdata22(bram_rdata22),
        .brdata23(bram_rdata23),
        .brdata24(bram_rdata24),
        .brdata25(bram_rdata25),
        .brdata26(bram_rdata26),
        .brdata27(bram_rdata27),
        .brdata28(bram_rdata28),
        .brdata29(bram_rdata29),
        .brdata30(bram_rdata30),
        .brdata31(bram_rdata31),
        .brvalid0(bram_valid0),
        .brvalid1(bram_valid1),
        .brvalid2(bram_valid2),
        .brvalid3(bram_valid3),
        .brvalid4(bram_valid4),
        .brvalid5(bram_valid5),
        .brvalid6(bram_valid6),
        .brvalid7(bram_valid7),
        .brvalid8(bram_valid8),
        .brvalid9(bram_valid9),
        .brvalid10(bram_valid10),
        .brvalid11(bram_valid11),
        .brvalid12(bram_valid12),
        .brvalid13(bram_valid13),
        .brvalid14(bram_valid14),
        .brvalid15(bram_valid15),
        .brvalid16(bram_valid16),
        .brvalid17(bram_valid17),
        .brvalid18(bram_valid18),
        .brvalid19(bram_valid19),
        .brvalid20(bram_valid20),
        .brvalid21(bram_valid21),
        .brvalid22(bram_valid22),
        .brvalid23(bram_valid23),
        .brvalid24(bram_valid24),
        .brvalid25(bram_valid25),
        .brvalid26(bram_valid26),
        .brvalid27(bram_valid27),
        .brvalid28(bram_valid28),
        .brvalid29(bram_valid29),
        .brvalid30(bram_valid30),
        .brvalid31(bram_valid31)
);

BRAM_wrapper_src2 bram_src2(
        .clk(clk),
        .rst_n(rst_n),
        .mod0(mode_src2_0),
        .mod1(mode_src2_1),
        .mod2(mode_src2_2),
        .mod3(mode_src2_3),
        .mod4(mode_src2_4),
        .mod5(mode_src2_5),
        .mod6(mode_src2_6),
        .mod7(mode_src2_7),

        .bce0(bram_bce32),
        .bce1(bram_bce33),
        .bce2(bram_bce34),
        .bce3(bram_bce35),
        .bce4(bram_bce36),
        .bce5(bram_bce37),
        .bce6(bram_bce38),
        .bce7(bram_bce39),
        .bce8(bram_bce40),
        .bce9(bram_bce41),
        .bce10(bram_bce42),
        .bce11(bram_bce43),
        .bce12(bram_bce44),
        .bce13(bram_bce45),
        .bce14(bram_bce46),
        .bce15(bram_bce47),
        .bwren0(bram_bwren32),
        .bwren1(bram_bwren33),
        .bwren2(bram_bwren34),
        .bwren3(bram_bwren35),
        .bwren4(bram_bwren36),
        .bwren5(bram_bwren37),
        .bwren6(bram_bwren38),
        .bwren7(bram_bwren39),
        .bwren8(bram_bwren40),
        .bwren9(bram_bwren41),
        .bwren10(bram_bwren42),
        .bwren11(bram_bwren43),
        .bwren12(bram_bwren44),
        .bwren13(bram_bwren45),
        .bwren14(bram_bwren46),
        .bwren15(bram_bwren47),
        .addr0(bram_addr32),
        .addr1(bram_addr33),
        .addr2(bram_addr34),
        .addr3(bram_addr35),
        .addr4(bram_addr36),
        .addr5(bram_addr37),
        .addr6(bram_addr38),
        .addr7(bram_addr39),
        .addr8(bram_addr40),
        .addr9(bram_addr41),
        .addr10(bram_addr42),
        .addr11(bram_addr43),
        .addr12(bram_addr44),
        .addr13(bram_addr45),
        .addr14(bram_addr46),
        .addr15(bram_addr47),
        .bwdata0(bram_wdata32),
        .bwdata1(bram_wdata33),
        .bwdata2(bram_wdata34),
        .bwdata3(bram_wdata35),
        .bwdata4(bram_wdata36),
        .bwdata5(bram_wdata37),
        .bwdata6(bram_wdata38),
        .bwdata7(bram_wdata39),
        .bwdata8(bram_wdata40),
        .bwdata9(bram_wdata41),
        .bwdata10(bram_wdata42),
        .bwdata11(bram_wdata43),
        .bwdata12(bram_wdata44),
        .bwdata13(bram_wdata45),
        .bwdata14(bram_wdata46),
        .bwdata15(bram_wdata47),
        .brdata0(bram_rdata32),
        .brdata1(bram_rdata33),
        .brdata2(bram_rdata34),
        .brdata3(bram_rdata35),
        .brdata4(bram_rdata36),
        .brdata5(bram_rdata37),
        .brdata6(bram_rdata38),
        .brdata7(bram_rdata39),
        .brdata8(bram_rdata40),
        .brdata9(bram_rdata41),
        .brdata10(bram_rdata42),
        .brdata11(bram_rdata43),
        .brdata12(bram_rdata44),
        .brdata13(bram_rdata45),
        .brdata14(bram_rdata46),
        .brdata15(bram_rdata47),
        .brvalid0(bram_valid32),
        .brvalid1(bram_valid33),
        .brvalid2(bram_valid34),
        .brvalid3(bram_valid35),
        .brvalid4(bram_valid36),
        .brvalid5(bram_valid37),
        .brvalid6(bram_valid38),
        .brvalid7(bram_valid39),
        .brvalid8(bram_valid40),
        .brvalid9(bram_valid41),
        .brvalid10(bram_valid42),
        .brvalid11(bram_valid43),
        .brvalid12(bram_valid44),
        .brvalid13(bram_valid45),
        .brvalid14(bram_valid46),
        .brvalid15(bram_valid47)
);

BRAM_wrapper_src3 bram_src3(
        .clk(clk),
        .rst_n(rst_n),
        .bce0(bram_bce48),
        .bce1(bram_bce49),
        .bce2(bram_bce50),
        .bce3(bram_bce51),
        .bce4(bram_bce52),
        .bce5(bram_bce53),
        .bce6(bram_bce54),
        .bce7(bram_bce55),
        .bce8(bram_bce56),
        .bce9(bram_bce57),
        .bce10(bram_bce58),
        .bce11(bram_bce59),
        .bce12(bram_bce60),
        .bce13(bram_bce61),
        .bce14(bram_bce62),
        .bce15(bram_bce63),
        .bwren0(bram_bwren48),
        .bwren1(bram_bwren49),
        .bwren2(bram_bwren50),
        .bwren3(bram_bwren51),
        .bwren4(bram_bwren52),
        .bwren5(bram_bwren53),
        .bwren6(bram_bwren54),
        .bwren7(bram_bwren55),
        .bwren8(bram_bwren56),
        .bwren9(bram_bwren57),
        .bwren10(bram_bwren58),
        .bwren11(bram_bwren59),
        .bwren12(bram_bwren60),
        .bwren13(bram_bwren61),
        .bwren14(bram_bwren62),
        .bwren15(bram_bwren63),
        .addr0(bram_addr48),
        .addr1(bram_addr49),
        .addr2(bram_addr50),
        .addr3(bram_addr51),
        .addr4(bram_addr52),
        .addr5(bram_addr53),
        .addr6(bram_addr54),
        .addr7(bram_addr55),
        .addr8(bram_addr56),
        .addr9(bram_addr57),
        .addr10(bram_addr58),
        .addr11(bram_addr59),
        .addr12(bram_addr60),
        .addr13(bram_addr61),
        .addr14(bram_addr62),
        .addr15(bram_addr63),
        .bwdata0(bram_wdata48),
        .bwdata1(bram_wdata49),
        .bwdata2(bram_wdata50),
        .bwdata3(bram_wdata51),
        .bwdata4(bram_wdata52),
        .bwdata5(bram_wdata53),
        .bwdata6(bram_wdata54),
        .bwdata7(bram_wdata55),
        .bwdata8(bram_wdata56),
        .bwdata9(bram_wdata57),
        .bwdata10(bram_wdata58),
        .bwdata11(bram_wdata59),
        .bwdata12(bram_wdata60),
        .bwdata13(bram_wdata61),
        .bwdata14(bram_wdata62),
        .bwdata15(bram_wdata63),
        .brdata0(bram_rdata48),
        .brdata1(bram_rdata49),
        .brdata2(bram_rdata50),
        .brdata3(bram_rdata51),
        .brdata4(bram_rdata52),
        .brdata5(bram_rdata53),
        .brdata6(bram_rdata54),
        .brdata7(bram_rdata55),
        .brdata8(bram_rdata56),
        .brdata9(bram_rdata57),
        .brdata10(bram_rdata58),
        .brdata11(bram_rdata59),
        .brdata12(bram_rdata60),
        .brdata13(bram_rdata61),
        .brdata14(bram_rdata62),
        .brdata15(bram_rdata63),
        .brvalid0(bram_valid48),
        .brvalid1(bram_valid49),
        .brvalid2(bram_valid50),
        .brvalid3(bram_valid51),
        .brvalid4(bram_valid52),
        .brvalid5(bram_valid53),
        .brvalid6(bram_valid54),
        .brvalid7(bram_valid55),
        .brvalid8(bram_valid56),
        .brvalid9(bram_valid57),
        .brvalid10(bram_valid58),
        .brvalid11(bram_valid59),
        .brvalid12(bram_valid60),
        .brvalid13(bram_valid61),
        .brvalid14(bram_valid62),
        .brvalid15(bram_valid63)
);

BRAM_wrapper_middle bank_middle(
        .clk(clk),
        .rst_n(rst_n),
        .bce0(bram_bce64),
        .bce1(bram_bce65),
        .bce2(bram_bce66),
        .bce3(bram_bce67),
        .bce4(bram_bce68),
        .bce5(bram_bce69),
        .bce6(bram_bce70),
        .bce7(bram_bce71),
        .bce8(bram_bce72),
        .bce9(bram_bce73),
        .bce10(bram_bce74),
        .bce11(bram_bce75),
        .bce12(bram_bce76),
        .bce13(bram_bce77),
        .bce14(bram_bce78),
        .bce15(bram_bce79),
        .mod0(bram_mod_middle_ping),
        .mod1(bram_mod_middle_ping),
        .mod2(bram_mod_middle_ping),
        .mod3(bram_mod_middle_ping),
        .mod4(bram_mod_middle_ping),
        .mod5(bram_mod_middle_ping),
        .mod6(bram_mod_middle_ping),
        .mod7(bram_mod_middle_ping),
        .mod8(bram_mod_middle_pong),
        .mod9(bram_mod_middle_pong),
        .mod10(bram_mod_middle_pong),
        .mod11(bram_mod_middle_pong),
        .mod12(bram_mod_middle_pong),
        .mod13(bram_mod_middle_pong),
        .mod14(bram_mod_middle_pong),
        .mod15(bram_mod_middle_pong),
        .bwren0(bram_bwren64),
        .bwren1(bram_bwren64),
        .bwren2(bram_bwren64),
        .bwren3(bram_bwren64),
        .bwren4(bram_bwren64),
        .bwren5(bram_bwren64),
        .bwren6(bram_bwren64),
        .bwren7(bram_bwren64),
        .bwren8(bram_bwren72),
        .bwren9(bram_bwren72),
        .bwren10(bram_bwren72),
        .bwren11(bram_bwren72),
        .bwren12(bram_bwren72),
        .bwren13(bram_bwren72),
        .bwren14(bram_bwren72),
        .bwren15(bram_bwren72),
        .addr0(bram_addr64),
        .addr1(bram_addr65),
        .addr2(bram_addr66),
        .addr3(bram_addr67),
        .addr4(bram_addr68),
        .addr5(bram_addr69),
        .addr6(bram_addr70),
        .addr7(bram_addr71),
        .addr8(bram_addr72),
        .addr9(bram_addr73),
        .addr10(bram_addr74),
        .addr11(bram_addr75),
        .addr12(bram_addr76),
        .addr13(bram_addr77),
        .addr14(bram_addr78),
        .addr15(bram_addr79),
        .bwdata0(bram_wdata64),
        .bwdata1(bram_wdata65),
        .bwdata2(bram_wdata66),
        .bwdata3(bram_wdata67),
        .bwdata4(bram_wdata68),
        .bwdata5(bram_wdata69),
        .bwdata6(bram_wdata70),
        .bwdata7(bram_wdata71),
        .bwdata8(bram_wdata72),
        .bwdata9(bram_wdata73),
        .bwdata10(bram_wdata74),
        .bwdata11(bram_wdata75),
        .bwdata12(bram_wdata76),
        .bwdata13(bram_wdata77),
        .bwdata14(bram_wdata78),
        .bwdata15(bram_wdata79),
        .brdata0(bram_rdata64),
        .brdata1(bram_rdata65),
        .brdata2(bram_rdata66),
        .brdata3(bram_rdata67),
        .brdata4(bram_rdata68),
        .brdata5(bram_rdata69),
        .brdata6(bram_rdata70),
        .brdata7(bram_rdata71),
        .brdata8(bram_rdata72),
        .brdata9(bram_rdata73),
        .brdata10(bram_rdata74),
        .brdata11(bram_rdata75),
        .brdata12(bram_rdata76),
        .brdata13(bram_rdata77),
        .brdata14(bram_rdata78),
        .brdata15(bram_rdata79),
        .brvalid0(bram_valid64),
        .brvalid1(bram_valid65),
        .brvalid2(bram_valid66),
        .brvalid3(bram_valid67),
        .brvalid4(bram_valid68),
        .brvalid5(bram_valid69),
        .brvalid6(bram_valid70),
        .brvalid7(bram_valid71),
        .brvalid8(bram_valid72),
        .brvalid9(bram_valid73),
        .brvalid10(bram_valid74),
        .brvalid11(bram_valid75),
        .brvalid12(bram_valid76),
        .brvalid13(bram_valid77),
        .brvalid14(bram_valid78),
        .brvalid15(bram_valid79)
);

BRAM_wrapper_res bank_res(
        .clk(clk),
        .rst_n(rst_n),
        .bce0(bram_bce80),
        .bce1(bram_bce81),
        .bce2(bram_bce82),
        .bce3(bram_bce83),
        .bce4(bram_bce84),
        .bce5(bram_bce85),
        .bce6(bram_bce86),
        .bce7(bram_bce87),
        .bce8(bram_bce88),
        .bce9(bram_bce89),
        .bce10(bram_bce90),
        .bce11(bram_bce91),
        .bce12(bram_bce92),
        .bce13(bram_bce93),
        .bce14(bram_bce94),
        .bce15(bram_bce95),
        .bce16(bram_bce96),
        .bce17(bram_bce97),
        .bce18(bram_bce98),
        .bce19(bram_bce99),
        .bce20(bram_bce100),
        .bce21(bram_bce101),
        .bce22(bram_bce102),
        .bce23(bram_bce103),
        .bce24(bram_bce104),
        .bce25(bram_bce105),
        .bce26(bram_bce106),
        .bce27(bram_bce107),
        .bce28(bram_bce108),
        .bce29(bram_bce109),
        .bce30(bram_bce110),
        .bce31(bram_bce111),
        .bwren0(bram_bwren80),
        .bwren1(bram_bwren80),
        .bwren2(bram_bwren80),
        .bwren3(bram_bwren80),
        .bwren4(bram_bwren80),
        .bwren5(bram_bwren80),
        .bwren6(bram_bwren80),
        .bwren7(bram_bwren80),
        .bwren8(bram_bwren88),
        .bwren9(bram_bwren88),
        .bwren10(bram_bwren88),
        .bwren11(bram_bwren88),
        .bwren12(bram_bwren88),
        .bwren13(bram_bwren88),
        .bwren14(bram_bwren88),
        .bwren15(bram_bwren88),
        .bwren16(bram_bwren96),
        .bwren17(bram_bwren97),
        .bwren18(bram_bwren98),
        .bwren19(bram_bwren99),
        .bwren20(bram_bwren100),
        .bwren21(bram_bwren101),
        .bwren22(bram_bwren102),
        .bwren23(bram_bwren103),
        .bwren24(bram_bwren104),
        .bwren25(bram_bwren105),
        .bwren26(bram_bwren106),
        .bwren27(bram_bwren107),
        .bwren28(bram_bwren108),
        .bwren29(bram_bwren109),
        .bwren30(bram_bwren110),
        .bwren31(bram_bwren111),
        .addr0(bram_addr80),
        .addr1(bram_addr81),
        .addr2(bram_addr82),
        .addr3(bram_addr83),
        .addr4(bram_addr84),
        .addr5(bram_addr85),
        .addr6(bram_addr86),
        .addr7(bram_addr87),
        .addr8(bram_addr88),
        .addr9(bram_addr89),
        .addr10(bram_addr90),
        .addr11(bram_addr91),
        .addr12(bram_addr92),
        .addr13(bram_addr93),
        .addr14(bram_addr94),
        .addr15(bram_addr95),
        .addr16(bram_addr96),
        .addr17(bram_addr97),
        .addr18(bram_addr98),
        .addr19(bram_addr99),
        .addr20(bram_addr100),
        .addr21(bram_addr101),
        .addr22(bram_addr102),
        .addr23(bram_addr103),
        .addr24(bram_addr104),
        .addr25(bram_addr105),
        .addr26(bram_addr106),
        .addr27(bram_addr107),
        .addr28(bram_addr108),
        .addr29(bram_addr109),
        .addr30(bram_addr110),
        .addr31(bram_addr111),
        .bwdata0(bram_wdata80),
        .bwdata1(bram_wdata81),
        .bwdata2(bram_wdata82),
        .bwdata3(bram_wdata83),
        .bwdata4(bram_wdata84),
        .bwdata5(bram_wdata85),
        .bwdata6(bram_wdata86),
        .bwdata7(bram_wdata87),
        .bwdata8(bram_wdata88),
        .bwdata9(bram_wdata89),
        .bwdata10(bram_wdata90),
        .bwdata11(bram_wdata91),
        .bwdata12(bram_wdata92),
        .bwdata13(bram_wdata93),
        .bwdata14(bram_wdata94),
        .bwdata15(bram_wdata95),
        .bwdata16(bram_wdata96),
        .bwdata17(bram_wdata97),
        .bwdata18(bram_wdata98),
        .bwdata19(bram_wdata99),
        .bwdata20(bram_wdata100),
        .bwdata21(bram_wdata101),
        .bwdata22(bram_wdata102),
        .bwdata23(bram_wdata103),
        .bwdata24(bram_wdata104),
        .bwdata25(bram_wdata105),
        .bwdata26(bram_wdata106),
        .bwdata27(bram_wdata107),
        .bwdata28(bram_wdata108),
        .bwdata29(bram_wdata109),
        .bwdata30(bram_wdata110),
        .bwdata31(bram_wdata111),
        .brdata0(bram_rdata80),
        .brdata1(bram_rdata81),
        .brdata2(bram_rdata82),
        .brdata3(bram_rdata83),
        .brdata4(bram_rdata84),
        .brdata5(bram_rdata85),
        .brdata6(bram_rdata86),
        .brdata7(bram_rdata87),
        .brdata8(bram_rdata88),
        .brdata9(bram_rdata89),
        .brdata10(bram_rdata90),
        .brdata11(bram_rdata91),
        .brdata12(bram_rdata92),
        .brdata13(bram_rdata93),
        .brdata14(bram_rdata94),
        .brdata15(bram_rdata95),
        .brdata16(bram_rdata96),
        .brdata17(bram_rdata97),
        .brdata18(bram_rdata98),
        .brdata19(bram_rdata99),
        .brdata20(bram_rdata100),
        .brdata21(bram_rdata101),
        .brdata22(bram_rdata102),
        .brdata23(bram_rdata103),
        .brdata24(bram_rdata104),
        .brdata25(bram_rdata105),
        .brdata26(bram_rdata106),
        .brdata27(bram_rdata107),
        .brdata28(bram_rdata108),
        .brdata29(bram_rdata109),
        .brdata30(bram_rdata110),
        .brdata31(bram_rdata111),
        .brvalid0(bram_valid80),
        .brvalid1(bram_valid81),
        .brvalid2(bram_valid82),
        .brvalid3(bram_valid83),
        .brvalid4(bram_valid84),
        .brvalid5(bram_valid85),
        .brvalid6(bram_valid86),
        .brvalid7(bram_valid87),
        .brvalid8(bram_valid88),
        .brvalid9(bram_valid89),
        .brvalid10(bram_valid90),
        .brvalid11(bram_valid91),
        .brvalid12(bram_valid92),
        .brvalid13(bram_valid93),
        .brvalid14(bram_valid94),
        .brvalid15(bram_valid95),
        .brvalid16(bram_valid96),
        .brvalid17(bram_valid97),
        .brvalid18(bram_valid98),
        .brvalid19(bram_valid99),
        .brvalid20(bram_valid100),
        .brvalid21(bram_valid101),
        .brvalid22(bram_valid102),
        .brvalid23(bram_valid103),
        .brvalid24(bram_valid104),
        .brvalid25(bram_valid105),
        .brvalid26(bram_valid106),
        .brvalid27(bram_valid107),
        .brvalid28(bram_valid108),
        .brvalid29(bram_valid109),
        .brvalid30(bram_valid110),
        .brvalid31(bram_valid111)
);

//instantiate the pe_array
pe_array u_mul_array(
        .clk(clk),
        .rst_n(rst_n),
        .valid_i(pe_req_mul),
        .start_i(dma_trans_start_r),
        .mode_i(mode_pe), 
        .clear_acc_i(last_mul), 
	.mac_start_i(1'b0),
        .A0_i(sto2pe_src1_0),
        .A1_i(sto2pe_src1_1),
        .A2_i(sto2pe_src1_2),
        .A3_i(sto2pe_src1_3),
        .A4_i(sto2pe_src1_4),
        .A5_i(sto2pe_src1_5),
        .A6_i(sto2pe_src1_6),
        .A7_i(sto2pe_src1_7),
        .A8_i(sto2pe_src1_8),
        .A9_i(sto2pe_src1_9),
        .A10_i(sto2pe_src1_10),
        .A11_i(sto2pe_src1_11),
        .A12_i(sto2pe_src1_12),
        .A13_i(sto2pe_src1_13),
        .A14_i(sto2pe_src1_14),
        .A15_i(sto2pe_src1_15),
        .A16_i(sto2pe_src1_16),
        .A17_i(sto2pe_src1_17),
        .A18_i(sto2pe_src1_18),
        .A19_i(sto2pe_src1_19),
        .A20_i(sto2pe_src1_20),
        .A21_i(sto2pe_src1_21),
        .A22_i(sto2pe_src1_22),
        .A23_i(sto2pe_src1_23),
        .A24_i(sto2pe_src1_24),
        .A25_i(sto2pe_src1_25),
        .A26_i(sto2pe_src1_26),
        .A27_i(sto2pe_src1_27),
        .A28_i(sto2pe_src1_28),
        .A29_i(sto2pe_src1_29),
        .A30_i(sto2pe_src1_30),
        .A31_i(sto2pe_src1_31),

        .B0_i(sto2pe_src2_0),
        .B1_i(sto2pe_src2_1),
        .B2_i(sto2pe_src2_2),
        .B3_i(sto2pe_src2_3),
        .B4_i(sto2pe_src2_4),
        .B5_i(sto2pe_src2_5),
        .B6_i(sto2pe_src2_6),
        .B7_i(sto2pe_src2_7),
        .B8_i(sto2pe_src2_8),
        .B9_i(sto2pe_src2_9),
        .B10_i(sto2pe_src2_10),
        .B11_i(sto2pe_src2_11),
        .B12_i(sto2pe_src2_12),
        .B13_i(sto2pe_src2_13),
        .B14_i(sto2pe_src2_14),
        .B15_i(sto2pe_src2_15),
        .B16_i(sto2pe_src2_16),
        .B17_i(sto2pe_src2_17),
        .B18_i(sto2pe_src2_18),
        .B19_i(sto2pe_src2_19),
        .B20_i(sto2pe_src2_20),
        .B21_i(sto2pe_src2_21),
        .B22_i(sto2pe_src2_22),
        .B23_i(sto2pe_src2_23),
        .B24_i(sto2pe_src2_24),
        .B25_i(sto2pe_src2_25),
        .B26_i(sto2pe_src2_26),
        .B27_i(sto2pe_src2_27),
        .B28_i(sto2pe_src2_28),
        .B29_i(sto2pe_src2_29),
        .B30_i(sto2pe_src2_30),
        .B31_i(sto2pe_src2_31),

        .result0_o(pe_result0),
        .result1_o(pe_result1),
        .result2_o(pe_result2),
        .result3_o(pe_result3),
        .result4_o(pe_result4),
        .result5_o(pe_result5),
        .result6_o(pe_result6),
        .result7_o(pe_result7),
        .result8_o(pe_result8),
        .result9_o(pe_result9),
        .result10_o(pe_result10),
        .result11_o(pe_result11),
        .result12_o(pe_result12),
        .result13_o(pe_result13),
        .result14_o(pe_result14),
        .result15_o(pe_result15),
        .result16_o(pe_result16),
        .result17_o(pe_result17),
        .result18_o(pe_result18),
        .result19_o(pe_result19),
        .result20_o(pe_result20),
        .result21_o(pe_result21),
        .result22_o(pe_result22),
        .result23_o(pe_result23),
        .result24_o(pe_result24),
        .result25_o(pe_result25),
        .result26_o(pe_result26),
        .result27_o(pe_result27),
        .result28_o(pe_result28),
        .result29_o(pe_result29),
        .result30_o(pe_result30),
        .result31_o(pe_result31),

        .valid_o(pe_mul_finish)
);

adder_array u_adder_array(
        .clk(clk),
        .rst_n(rst_n),
        .valid_i(pe_req_add),
	.mixed_precision(mixed_mode),
        .A0_i(sto2pe_src3_0),
        .A1_i(sto2pe_src3_1),
        .A2_i(sto2pe_src3_2),
        .A3_i(sto2pe_src3_3),
        .A4_i(sto2pe_src3_4),
        .A5_i(sto2pe_src3_5),
        .A6_i(sto2pe_src3_6),
        .A7_i(sto2pe_src3_7),
        .A8_i(sto2pe_src3_8),
        .A9_i(sto2pe_src3_9),
        .A10_i(sto2pe_src3_10),
        .A11_i(sto2pe_src3_11),
        .A12_i(sto2pe_src3_12),
        .A13_i(sto2pe_src3_13),
        .A14_i(sto2pe_src3_14),
        .A15_i(sto2pe_src3_15),
        .B0_i(sto2pe_src4_0),
        .B1_i(sto2pe_src4_1),
        .B2_i(sto2pe_src4_2),
        .B3_i(sto2pe_src4_3),
        .B4_i(sto2pe_src4_4),
        .B5_i(sto2pe_src4_5),
        .B6_i(sto2pe_src4_6),
        .B7_i(sto2pe_src4_7),
        .B8_i(sto2pe_src4_8),
        .B9_i(sto2pe_src4_9),
        .B10_i(sto2pe_src4_10),
        .B11_i(sto2pe_src4_11),
        .B12_i(sto2pe_src4_12),
        .B13_i(sto2pe_src4_13),
        .B14_i(sto2pe_src4_14),
        .B15_i(sto2pe_src4_15),
        .mode_i(mode_pe),
        .Z0_o(adder_result0),
        .Z1_o(adder_result1),
        .Z2_o(adder_result2),
        .Z3_o(adder_result3),
        .Z4_o(adder_result4),
        .Z5_o(adder_result5),
        .Z6_o(adder_result6),
        .Z7_o(adder_result7),
        .Z8_o(adder_result8),
        .Z9_o(adder_result9),
        .Z10_o(adder_result10),
        .Z11_o(adder_result11),
        .Z12_o(adder_result12),
        .Z13_o(adder_result13),
        .Z14_o(adder_result14),
        .Z15_o(adder_result15),
        .valid_o(pe_add_finish),
        .overflow_o(overflow_adder),
        .underflow_o(underflow_adder),
        .exception_flag(exception_flag_wire),
        .exception_type(exception_type_wire)
);


fifo u_fifo(
        .clk       (clk),
        .rst_n     (rst_n),
        .wr_en     (fifo_wr_en),
        .rd_en     (fifo_rd_en),
        .din       (fifo_din),
        .dout      (fifo_dout),
        .empty     (fifo_empty),
        .axi_wr_finish (axi_wr_finish),
        .en_port   (res_en)
);


endmodule
