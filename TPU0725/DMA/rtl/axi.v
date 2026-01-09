module axi4_master (
    input  wire         clk, 
    input  wire         rst_n,

    output wire[3:0]    arid, 
    output reg [31:0]   araddr, 
    output reg [7:0]    arlen,
    output reg [2:0]    arsize, 
    output reg [1:0]    arburst, 
    output reg          arvalid,
    input  wire         arready,
    input  wire [3:0]   rid, 
    input  wire [255:0] rdata, 
    input  wire [1:0]   rresp,
    input  wire         rlast, 
    input  wire         rvalid, 
    output wire         rready,

    output wire[3:0]    awid, 
    output reg [31:0]   awaddr, 
    output reg [7:0]    awlen,
    output reg [2:0]    awsize, 
    output reg [1:0]    awburst,
    output reg          awvalid,
    input  wire         awready,
    output wire [255:0] wdata, 
    output reg [31:0]   wstrb, 
    output wire         wlast,
    output reg          wvalid, 
    input wire          wready,

    input  wire [3:0]   bid, 
    input  wire  [1:0]  bresp, 
    input  wire         bvalid,
    output reg          bready,

    output reg  [255:0] read_data, 
    output reg          src_dma_trans_valid_o,
    input  wire [31:0]  read_addr, 
    input  wire         axi_read_start,
    input  wire         rd_outstanding,
    input  wire [3:0]   rd_out_times,
    input  wire [7:0]   read_len,
    input  wire [31:0]  rd_out_size_bytes,
    output wire         read_done,

    input  wire         wr_outstanding,
    input  wire [3:0]   wr_out_times,
    input  wire [31:0]  wr_out_size_bytes,
    input  wire [31:0]  write_addr, 
    input  wire         axi_write_start,
    input  wire [7:0]   write_len,
    input  wire [255:0] write_data,
    input  wire         fifo_empty,
    input  wire         axi_wr_finish,
    output wire         wnext,
    output reg          write_done
);



    //wire
    wire         wlast_w;
    wire         rnext;
    wire         rpage;
    wire         wpage;

    //reg
    reg       wlast_r;
    reg       wr_start;
    reg [7:0] write_index;
    reg [7:0] wlen;
    reg [3:0] rd_out_index;
    reg [3:0] rd_out_index_data;
    reg [3:0] wr_out_index;
    reg [3:0] wr_out_index_data;
    reg [3:0] wr_out_index_b;
    reg       rpage_ready;
    reg       rpage_data;
    reg       wpage_ready;
    reg       wpage_data;


    //wire
    assign wnext   = wvalid && wready;
    assign wlast_w = ((write_index == wlen) || (wlen == 'b0)) && wnext;
    assign wlast   = (wr_outstanding || (~wr_outstanding && (wlast_r == 1'b0))) && (wlast_w == 1'b1);
    assign rnext   = rvalid && rready;
    assign wdata   = wnext ? write_data : 256'b0;
    assign rready  = 1'b1;
    assign read_done = rvalid && rready && rlast && ((~rd_outstanding && (~rpage || (rpage && rpage_data))) || (rd_outstanding && (rd_out_index_data == rd_out_times)));
    assign rpage   = ((~read_addr[11:5]) < read_len[6:0]);
    assign wpage   = ((~write_addr[11:5]) < write_len[6:0]);
    assign arid    = 4'b0;
    assign awid    = 4'b0;
   // assign wvalid  = axi_wr_finish ? 1'b0 : (fifo_empty ? 1'b0 : ((awvalid && awready) ? 1'b1 : 1'b0));
    
//////////////////////////////////////////////////////////////////////////////
    //wr_start
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            wr_start <= 1'b0;
        end else if(axi_write_start) begin
            wr_start <= 1'b1;
        end else if(awready && awvalid && ((~wr_outstanding && (~wpage || (wpage && wpage_ready))) || ((wr_out_index == wr_out_times) && wr_outstanding))) begin
            wr_start <= 1'b0;
        end
    end

    //awvalid信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            awvalid <= 1'b0;
            wr_out_index <= 4'b0;
            wpage_ready <= 1'b0;
        end else if (~awvalid && wr_start && !fifo_empty) begin
            awvalid <= 1'b1;
            wr_out_index <= 4'b0;
            wpage_ready <= 1'b0;
	//end else if (write_done) begin
       //     wr_out_index <= 4'b0;
        end else if (awready && awvalid && ((~wr_outstanding && (~wpage || (wpage && wpage_ready))) || ((wr_out_index == wr_out_times) && wr_outstanding))) begin
            awvalid <= 1'b0;
            wr_out_index <= 4'b0;
            wpage_ready <= 1'b0;
        end else if(awready && awvalid && wpage && !wpage_ready) begin
            wpage_ready <= 1'b1;
        end else if(awvalid && awready && wr_outstanding && (wr_out_index != wr_out_times)) begin
            awvalid <= awvalid;
            wr_out_index <= wr_out_index + 4'b1;
        end
    end

    //awaddr信号的生成
    // Next address after AWREADY indicates previous address acceptance
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            awaddr <= 32'b0;
        end else if(write_done) begin
            awaddr <= 32'b0;
        end else if(axi_write_start) begin
            awaddr <= write_addr;
        end else if (awready && awvalid) begin
            if(wr_outstanding) begin
                awaddr <= awaddr + wr_out_size_bytes;
            end else if(wpage) begin
                awaddr <= (write_addr + 32'h1000) & 32'hfffff000;
            end
        end
    end

    //wvalid信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            wvalid <= 1'b0;
        end else if(axi_wr_finish) begin
            wvalid <= 1'b0;
        //end else if(!(awready && awvalid) && wr_outstanding && wnext && wlast && (wr_out_index_data == wr_out_index - 4'd1) && (wr_out_index != wr_out_times)) begin
        //    wvalid <= 1'b0;
	    end else if (!fifo_empty) begin
            if((awready && awvalid && wlast) || (!wlast)) begin
                wvalid <= 1'b1;
            end else begin
                wvalid <= 1'b0;
            end
        end
    end

    //wlast_r信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            wlast_r <= 1'b0;
        end else begin
            wlast_r <= wlast_w;
        end
    end

    //write_index信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            write_index <= 8'b0;
        end else if((wnext && wlast) || axi_write_start) begin
            write_index <= 8'b0;
        end else if (wnext && (write_index != wlen)) begin
            write_index <= write_index + 1'b1;
        end
    end

    //bready信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            bready <= 1'b0;
            wr_out_index_b <= 4'b0;
        end else if (wlast && ~bready) begin
            bready <= 1'b1;
        end else if (bvalid && bready && (~wr_outstanding || (wr_outstanding && (wr_out_index_b == wr_out_times)))) begin
            bready <= 1'b0;
            wr_out_index_b <= 4'b0;
        end else if(bvalid && bready && wr_outstanding) begin
            wr_out_index_b <= wr_out_index_b + 4'b1;
        end
    end

    //awlen信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            awlen <= 8'b0;
        end else if (wr_start && !fifo_empty) begin
            if(wpage) begin
                awlen <= {1'b0, ~write_addr[11:5]};
            end else begin
                awlen <= write_len;
            end
        end else if(wpage && awvalid && awready) begin
            awlen <= write_len - {1'b0, ~write_addr[11:5]} - 8'b1;
        end
    end

    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            wlen <= 8'b0;
        end else if (wr_start && !fifo_empty) begin
            if(wpage) begin
                wlen <= {1'b0, ~write_addr[11:5]};
            end else begin
                wlen <= write_len;
            end
        end else if(wnext && wlast) begin
            wlen <= awlen;
        end
    end

    //awsize信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            awsize <= 3'b0;
        end else if (wr_start && !fifo_empty) begin
            awsize <= 3'b101;
        end
    end

    //awburst信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            awburst <= 2'b0;
        end else if (wr_start && !fifo_empty) begin
            awburst <= 2'b01; // INCR burst type
        end
    end

    //wstrb信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            wstrb <= 32'b0;
        end else if (wr_start && !fifo_empty) begin
            wstrb <= 32'hffffffff; // 256 bits data, all bytes are valid
        end
    end

    //write_done信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            write_done <= 1'b0;
        end else if (write_done) begin
            write_done <= 1'b0;
        end
	else if (bvalid && bready && (~wpage || (wpage && wpage_data)) && (~wr_outstanding || (wr_outstanding && (wr_out_index_b == wr_out_times)))) begin
            write_done <= 1'b1;
        end
    end

    

//////////////////////////////////////////////////////////////////////////////
    //arvalid信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            arvalid <= 1'b0;
            rd_out_index <= 4'b0;
            rpage_ready <= 1'b0;
        end else if (~arvalid && axi_read_start) begin
            arvalid <= 1'b1;
            rd_out_index <= 4'b0;
            rpage_ready <= 1'b0;
        end else if (arready && arvalid && ((~rd_outstanding && (~rpage || (rpage && rpage_ready))) || ((rd_out_index == rd_out_times) && rd_outstanding))) begin
            arvalid <= 1'b0;
            rd_out_index <= 4'b0;
            rpage_ready <= 1'b0;
        end else if(arready && arvalid && ~rd_outstanding && rpage && ~rpage_ready) begin
            rpage_ready <= 1'b1;
        end else if(arvalid && arready && rd_outstanding && (rd_out_index != rd_out_times)) begin
            arvalid <= arvalid;
            rd_out_index <= rd_out_index + 4'b1;
        end
    end

    //araddr信号的生成
    // Next address after ARREADY indicates previous address acceptance
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            araddr <= 32'b0;
        end else if(read_done) begin
            araddr <= 32'b0;
        end else if(axi_read_start) begin
            araddr <= read_addr;
        end else if (arready && arvalid) begin
            if(rd_outstanding) begin
                araddr <= araddr + rd_out_size_bytes;
            end else if(rpage) begin
                araddr <= (read_addr + 32'h1000) & 32'hfffff000;
            end
        end
    end

    //rd_out_index_ff1信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            rd_out_index_data <= 4'b0;
	    end else if(rready && rvalid && rlast && rd_outstanding && (rd_out_index_data == rd_out_times)) begin
            rd_out_index_data <= 4'b0;
        end else if(rready && rvalid && rlast && rd_outstanding) begin
	        rd_out_index_data <= rd_out_index_data + 4'd1;
        end
    end


    //read_data信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            read_data <= 256'b0;
            src_dma_trans_valid_o <= 1'b0;
        end else if (rnext) begin
            read_data <= rdata;
            src_dma_trans_valid_o <= 1'b1;
        end else begin
	        read_data <= 256'b0;
            src_dma_trans_valid_o <= 1'b0;
	    end
    end



    //arlen信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            arlen <= 8'b0;
        end else if (axi_read_start) begin
            if(rpage) begin
                arlen <= {1'b0, ~read_addr[11:5]};
            end else begin
                arlen <= read_len;
            end
        end else if(rpage && arvalid && arready) begin
            arlen <= read_len - {1'b0, ~read_addr[11:5]} - 8'b1;
        end
    end

    //arsize信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n) begin
            arsize <= 3'b0;
        end else if(axi_read_start) begin
            arsize <= 3'b101;
        end
    end

    //arburst信号的生成
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            arburst <= 2'b0;
        end else if (axi_read_start) begin
            arburst <= 2'b01; // INCR burst type
        end
    end


    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            rpage_data <= 1'b0;
        end else if (read_done) begin
            rpage_data <= 1'b0; // INCR burst type
        end else if(rpage && rlast) begin
            rpage_data <= 1'b1;
        end
    end

    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            wpage_data <= 1'b0;
        end else if (write_done) begin
            wpage_data <= 1'b0; // INCR burst type
        end else if(wpage && bvalid && bready) begin
            wpage_data <= 1'b1;
        end
    end



endmodule
