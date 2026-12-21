

module millisoc_fpga_wrapper(

    input  wire [1:0]       OSCCLK,
    input  wire             CB_nPOR,
    // User QSPI Flash
    inout  wire             QSPI_D0,
    inout  wire             QSPI_D1,
    inout  wire             QSPI_D2,
    inout  wire             QSPI_D3,
    output wire             QSPI_nCS,
    output wire             QSPI_SCLK,

    // UART
    input  wire [3:0]       UART_RX_F,
    output wire [3:0]       UART_TX_F,

    // LEDs
    output wire [9:0]       USER_nLED,

    // DAP-LITE external signals
    input  wire             CS_nTRST,
    input  wire             CS_TCK,
    inout  wire             CS_TMS, // TMS SWDIO
    input  wire             CS_TDI,
    output wire             CS_TDO,

    // M85 ITM trace output through the CoreSight TPIU
    output wire             CS_T_CLK,
    output wire [15:0]      CS_T_D,
    output wire             CS_T_CTL,

    // DDR 
    input  wire             c0_sys_clk_n,
    input  wire             c0_sys_clk_p,

    output wire             c0_ddr4_act_n,
    output wire [16:0]      c0_ddr4_adr,
    output wire [1:0]       c0_ddr4_ba,
    output wire [0:0]       c0_ddr4_bg,
    output wire             c0_ddr4_ck_c,
    output wire             c0_ddr4_ck_t,
    output wire             c0_ddr4_cke,
    output wire             c0_ddr4_cs_n,
    inout wire [7:0]        c0_ddr4_dm_dbi_n,
    inout wire [63:0]       c0_ddr4_dq,
    inout wire [7:0]        c0_ddr4_dqs_c,
    inout wire [7:0]        c0_ddr4_dqs_t,
    output wire             c0_ddr4_odt,
    output wire             c0_ddr4_reset_n,

    // User SD
    output wire             USD_CLK,
    inout  wire             USD_CMD,
    inout  wire [3:0]       USD_DAT,
    input  wire             USD_NCD,

    // FPGA Tie offs
    output wire             MMB_IDCLK,
    output wire             EMMC_CLK,
    output wire             IOFPGA_SYSWDT,
    output wire             WDOG_RREQ,
    output wire             SMBM_nWAIT,
    output wire             CFG_DATAOUT
);

// Wire defs
wire EXT_CLK;


// Tie off
assign MMB_IDCLK = 1'b0;
assign EMMC_CLK = 1'b0;
assign IOFPGA_SYSWDT = 1'b0;
assign WDOG_RREQ = 1'b0;
assign SMBM_nWAIT = 1'b1;
assign CFG_DATAOUT = 1'b0; 

// Attach QSPI To PMOD0
wire [3:0]  QSPI_IO_o;
wire [3:0]  QSPI_IO_i;
wire [3:0]  QSPI_IO_e;

assign QSPI_D0  = QSPI_IO_e[0] ? QSPI_IO_o[0] : 1'bz;
assign QSPI_D1  = QSPI_IO_e[1] ? QSPI_IO_o[1] : 1'bz;
assign QSPI_D2 = QSPI_IO_e[2] ? QSPI_IO_o[2] : 1'bz;
assign QSPI_D3 = QSPI_IO_e[3] ? QSPI_IO_o[3] : 1'bz;

assign QSPI_IO_i[0] = QSPI_D0;
assign QSPI_IO_i[1] = QSPI_D1;
assign QSPI_IO_i[2] = QSPI_D2;
assign QSPI_IO_i[3] = QSPI_D3;

// assign SH0_IO[6] = CB_nPOR; // Reset for flash chip

wire SWDITMS;
wire SWDO;
wire SWDOEN;

assign SWDITMS = CS_TMS;
assign CS_TMS = SWDOEN ? SWDO : 1'bz;


// Reset Synchronizer
wire  DDR_nrst;
wire  millisoc_nrst;
reg [1:0]   millisoc_sync_nrst;
reg [1:0]   ddr_sync_nrst;

always @(posedge OSCCLK[1] or negedge CB_nPOR) begin
    if(!CB_nPOR) begin
        millisoc_sync_nrst <= 2'b00;
    end else begin
        millisoc_sync_nrst <= {millisoc_sync_nrst[0],1'b1}; 
    end
end

assign millisoc_nrst = millisoc_sync_nrst[1];

always @(posedge EXT_CLK or negedge CB_nPOR) begin
    if(!CB_nPOR) begin
        ddr_sync_nrst <= 2'b00;
    end else begin
        ddr_sync_nrst <= {ddr_sync_nrst[0],1'b1}; 
    end
end

assign DDR_nrst = ddr_sync_nrst[1];

// EXT AXI bus

wire [9:0]      AWID_EXT;
wire [31:0]     AWADDR_EXT;
wire [7:0]      AWLEN_EXT;
wire [2:0]      AWSIZE_EXT;
wire [1:0]      AWBURST_EXT;
wire            AWLOCK_EXT;
wire [3:0]      AWCACHE_EXT;
wire [2:0]      AWPROT_EXT;
wire            AWVALID_EXT;
wire            AWREADY_EXT;
wire [63:0]     WDATA_EXT;
wire [7:0]      WSTRB_EXT;
wire            WLAST_EXT;
wire            WVALID_EXT;
wire            WREADY_EXT;
wire  [9:0]     BID_EXT;
wire  [1:0]     BRESP_EXT;
wire            BVALID_EXT;
wire            BREADY_EXT;
wire [9:0]      ARID_EXT;
wire [31:0]     ARADDR_EXT;
wire [7:0]      ARLEN_EXT;
wire [2:0]      ARSIZE_EXT;
wire [1:0]      ARBURST_EXT;
wire            ARLOCK_EXT;
wire [3:0]      ARCACHE_EXT;
wire [2:0]      ARPROT_EXT;
wire            ARVALID_EXT;
wire            ARREADY_EXT;
wire  [9:0]     RID_EXT;
wire  [63:0]    RDATA_EXT;
wire  [1:0]     RRESP_EXT;
wire            RLAST_EXT;
wire            RVALID_EXT;
wire            RREADY_EXT;


// SDIO PHY to MAC Signals
wire             SDIO_o_cfg_ddr;
wire             SDIO_o_cfg_ds;
wire             SDIO_o_cfg_dscmd;
wire [4:0]       SDIO_o_cfg_sample_shift;
wire [7:0]       SDIO_o_sdclk;
wire             SDIO_o_cmd_en;
wire             SDIO_o_cmd_tristate;
wire [1:0]       SDIO_o_cmd_data;
wire             SDIO_o_data_en;
wire             SDIO_o_data_tristate;
wire             SDIO_o_rx_en;
wire [31:0]      SDIO_o_tx_data;
wire [1:0]       SDIO_i_cmd_strb;
wire [1:0]       SDIO_i_cmd_data;
wire             SDIO_i_cmd_collision;
wire             SDIO_i_card_busy;
wire [1:0]       SDIO_i_rx_strb;
wire [15:0]      SDIO_i_rx_data;
wire             SDIO_i_crcack;
wire             SDIO_i_crcnak;
wire             SD_O_1P8V;
wire             SDIO_AC_VALID;
wire [1:0]       SDIO_AC_DATA;
wire             SDIO_AD_VALID;
wire [31:0]      SDIO_AD_DATA;

// SDIO
wire         SDIO_CMD_tri;
wire         SDIO_CMD_o;
wire         SDIO_CMD_i;
wire [3:0]   SDIO_DAT_tri;
wire [3:0]   SDIO_DAT_o;
wire [3:0]   SDIO_DAT_i;

assign USD_CMD = SDIO_CMD_tri ? 1'bz : SDIO_CMD_o;
assign SDIO_CMD_i = USD_CMD;

assign USD_DAT[0] = SDIO_DAT_tri[0] ? 1'bz: SDIO_DAT_o[0] ;
assign USD_DAT[1] = SDIO_DAT_tri[1] ? 1'bz: SDIO_DAT_o[1] ;
assign USD_DAT[2] = SDIO_DAT_tri[2] ? 1'bz: SDIO_DAT_o[2] ;
assign USD_DAT[3] = SDIO_DAT_tri[3] ? 1'bz: SDIO_DAT_o[3] ;

assign SDIO_DAT_i[0] = USD_DAT[0];
assign SDIO_DAT_i[1] = USD_DAT[1];
assign SDIO_DAT_i[2] = USD_DAT[2];
assign SDIO_DAT_i[3] = USD_DAT[3];

millisoc_system u_millisoc(
    .FCLK(OSCCLK[1]),
    .RT_CLK(OSCCLK[0]), // 24 MHz fixed clock for RT peripherals
    .EXT_CLK(EXT_CLK),
    .nPORESET(millisoc_nrst),
    .QSPI_SCLK(QSPI_SCLK),
    .QSPI_nCS(QSPI_nCS),
    .QSPI_IO_o(QSPI_IO_o),
    .QSPI_IO_i(QSPI_IO_i),
    .QSPI_IO_e(QSPI_IO_e),

    .UARTRXD0(UART_RX_F[2]),
    .UARTTXD0(UART_TX_F[2]),
    .UARTTXEN0(),
    .UARTRXD1(),
    .UARTTXD1(),
    .UARTTXEN1(),
    .UARTRXD0_RT(UART_RX_F[3]),
    .UARTTXD0_RT(UART_TX_F[3]),
    .UARTTXEN0_RT(),
    .UARTRXD1_RT(),
    .UARTTXD1_RT(),
    .UARTTXEN1_RT(),

    .nTRST(CS_nTRST),
    .SWCLKTCK(CS_TCK),
    .SWDITMS(SWDITMS),
    .TDI(CS_TDI),
    .TDO(CS_TDO),
    .nTDOEN(),
    .SWDO(SWDO),
    .SWDOEN(SWDOEN),

    .SPI_SSn(),
    .SPI_SCLK(),
    .SPI_MOSI(),
    .SPI_MISO(),
    .P0_IN(),
    .P0_OUT(),
    .P0_EN(),
    .P0_FUNC(),
    .P1_IN(),
    .P1_OUT(),
    .P1_EN(),
    .P1_FUNC(),

    .TRACECLK(CS_T_CLK),
    .TRACEDATA(CS_T_D[3:0]),
    .TRACECTL(CS_T_CTL),

    .AWID_EXT(AWID_EXT),
    .AWADDR_EXT(AWADDR_EXT),
    .AWLEN_EXT(AWLEN_EXT),
    .AWSIZE_EXT(AWSIZE_EXT),
    .AWBURST_EXT(AWBURST_EXT),
    .AWLOCK_EXT(AWLOCK_EXT),
    .AWCACHE_EXT(AWCACHE_EXT),
    .AWPROT_EXT(AWPROT_EXT),
    .AWVALID_EXT(AWVALID_EXT),
    .AWREADY_EXT(AWREADY_EXT),
    .WDATA_EXT(WDATA_EXT),
    .WSTRB_EXT(WSTRB_EXT),
    .WLAST_EXT(WLAST_EXT),
    .WVALID_EXT(WVALID_EXT),
    .WREADY_EXT(WREADY_EXT),
    .BID_EXT(BID_EXT),
    .BRESP_EXT(BRESP_EXT),
    .BVALID_EXT(BVALID_EXT),
    .BREADY_EXT(BREADY_EXT),
    .ARID_EXT(ARID_EXT),
    .ARADDR_EXT(ARADDR_EXT),
    .ARLEN_EXT(ARLEN_EXT),
    .ARSIZE_EXT(ARSIZE_EXT),
    .ARBURST_EXT(ARBURST_EXT),
    .ARLOCK_EXT(ARLOCK_EXT),
    .ARCACHE_EXT(ARCACHE_EXT),
    .ARPROT_EXT(ARPROT_EXT),
    .ARVALID_EXT(ARVALID_EXT),
    .ARREADY_EXT(ARREADY_EXT),
    .RID_EXT(RID_EXT),
    .RDATA_EXT(RDATA_EXT),
    .RRESP_EXT(RRESP_EXT),
    .RLAST_EXT(RLAST_EXT),
    .RVALID_EXT(RVALID_EXT),
    .RREADY_EXT(RREADY_EXT),

    .SDIO_o_cfg_ddr(SDIO_o_cfg_ddr),
    .SDIO_o_cfg_ds(SDIO_o_cfg_ds),
    .SDIO_o_cfg_dscmd(SDIO_o_cfg_dscmd),
    .SDIO_o_cfg_sample_shift(SDIO_o_cfg_sample_shift),
    .SDIO_o_sdclk(SDIO_o_sdclk),
    .SDIO_o_cmd_en(SDIO_o_cmd_en),
    .SDIO_o_cmd_tristate(SDIO_o_cmd_tristate),
    .SDIO_o_cmd_data(SDIO_o_cmd_data),
    .SDIO_o_data_en(SDIO_o_data_en),
    .SDIO_o_data_tristate(SDIO_o_data_tristate),
    .SDIO_o_rx_en(SDIO_o_rx_en),
    .SDIO_o_tx_data(SDIO_o_tx_data),
    .SDIO_i_cmd_strb(SDIO_i_cmd_strb),
    .SDIO_i_cmd_data(SDIO_i_cmd_data),
    .SDIO_i_cmd_collision(SDIO_i_cmd_collision),
    .SDIO_i_card_busy(SDIO_i_card_busy),
    .SDIO_i_rx_strb(SDIO_i_rx_strb),
    .SDIO_i_rx_data(SDIO_i_rx_data),
    .SDIO_i_crcack(SDIO_i_crcack),
    .SDIO_i_crcnak(SDIO_i_crcnak),
    .SD_O_1P8V(SD_O_1P8V),
    .SDIO_AC_VALID(SDIO_AC_VALID),
    .SDIO_AC_DATA(SDIO_AC_DATA),
    .SDIO_AD_VALID(SDIO_AD_VALID),
    .SDIO_AD_DATA(SDIO_AD_DATA)
);


ddr_design_wrapper u_ddr_wrapper(
    .C0_DDR4_0_act_n(c0_ddr4_act_n),
    .C0_DDR4_0_adr(c0_ddr4_adr),
    .C0_DDR4_0_ba(c0_ddr4_ba),
    .C0_DDR4_0_bg(c0_ddr4_bg),
    .C0_DDR4_0_ck_c(c0_ddr4_ck_c),
    .C0_DDR4_0_ck_t(c0_ddr4_ck_t),
    .C0_DDR4_0_cke(c0_ddr4_cke),
    .C0_DDR4_0_cs_n(c0_ddr4_cs_n),
    .C0_DDR4_0_dm_n(c0_ddr4_dm_dbi_n),
    .C0_DDR4_0_dq(c0_ddr4_dq),
    .C0_DDR4_0_dqs_c(c0_ddr4_dqs_c),
    .C0_DDR4_0_dqs_t(c0_ddr4_dqs_t),
    .C0_DDR4_0_odt(c0_ddr4_odt),
    .C0_DDR4_0_reset_n(c0_ddr4_reset_n),

    .C0_DDR4_S_AXI_0_araddr(ARADDR_EXT),
    .C0_DDR4_S_AXI_0_arburst(ARBURST_EXT),
    .C0_DDR4_S_AXI_0_arcache(ARCACHE_EXT),
    .C0_DDR4_S_AXI_0_arid(ARID_EXT),
    .C0_DDR4_S_AXI_0_arlen(ARLEN_EXT),
    .C0_DDR4_S_AXI_0_arlock(ARLOCK_EXT),
    .C0_DDR4_S_AXI_0_arprot(ARPROT_EXT),
    .C0_DDR4_S_AXI_0_arqos(4'hF),
    .C0_DDR4_S_AXI_0_arready(ARREADY_EXT),
    .C0_DDR4_S_AXI_0_arsize(ARSIZE_EXT),
    .C0_DDR4_S_AXI_0_arvalid(ARVALID_EXT),
    .C0_DDR4_S_AXI_0_awaddr(AWADDR_EXT),
    .C0_DDR4_S_AXI_0_awburst(AWBURST_EXT),
    .C0_DDR4_S_AXI_0_awcache(AWCACHE_EXT),
    .C0_DDR4_S_AXI_0_awid(AWID_EXT),
    .C0_DDR4_S_AXI_0_awlen(AWLEN_EXT),
    .C0_DDR4_S_AXI_0_awlock(AWLOCK_EXT),
    .C0_DDR4_S_AXI_0_awprot(AWPROT_EXT),
    .C0_DDR4_S_AXI_0_awqos(4'hF),
    .C0_DDR4_S_AXI_0_awready(AWREADY_EXT),
    .C0_DDR4_S_AXI_0_awsize(AWSIZE_EXT),
    .C0_DDR4_S_AXI_0_awvalid(AWVALID_EXT),
    .C0_DDR4_S_AXI_0_bid(BID_EXT),
    .C0_DDR4_S_AXI_0_bready(BREADY_EXT),
    .C0_DDR4_S_AXI_0_bresp(BRESP_EXT),
    .C0_DDR4_S_AXI_0_bvalid(BVALID_EXT),
    .C0_DDR4_S_AXI_0_rdata(RDATA_EXT),
    .C0_DDR4_S_AXI_0_rid(RID_EXT),
    .C0_DDR4_S_AXI_0_rlast(RLAST_EXT),
    .C0_DDR4_S_AXI_0_rready(RREADY_EXT),
    .C0_DDR4_S_AXI_0_rresp(RRESP_EXT),
    .C0_DDR4_S_AXI_0_rvalid(RVALID_EXT),
    .C0_DDR4_S_AXI_0_wdata(WDATA_EXT),
    .C0_DDR4_S_AXI_0_wlast(WLAST_EXT),
    .C0_DDR4_S_AXI_0_wready(WREADY_EXT),
    .C0_DDR4_S_AXI_0_wstrb(WSTRB_EXT),
    .C0_DDR4_S_AXI_0_wvalid(WVALID_EXT),

    .C0_SYS_CLK_0_clk_n(c0_sys_clk_n),
    .C0_SYS_CLK_0_clk_p(c0_sys_clk_p),
    .c0_ddr4_aresetn_0(DDR_nrst),
    .c0_ddr4_ui_clk_0(EXT_CLK),
    .c0_ddr4_ui_clk_sync_rst_0(),
    .c0_init_calib_complete_0(USER_nLED[0]),
    .dbg_bus_0(),
    .dbg_clk_0(),
    .sys_rst_0(~DDR_nrst)
);


`define VERILATOR
sdfrontend #(
    .OPT_SERDES(1'b0),
    .OPT_DDR(1'b0),
    .OPT_COLLISION(1'b0),
    .OPT_CRCTOKEN(1'b1),
    .BUSY_CLOCKS(16),
    .NUMIO(4)
) u_sdio_frontend (
    .i_clk(OSCCLK[1]),
    .i_hsclk(OSCCLK[1]),
    .i_reset(~millisoc_nrst),
    .i_cfg_ddr(SDIO_o_cfg_ddr),
    .i_cfg_ds(SDIO_o_cfg_ds),
    .i_cfg_dscmd(SDIO_o_cfg_dscmd),
    .i_sample_shift(SDIO_o_cfg_sample_shift),
    .i_sdclk(SDIO_o_sdclk),
    .i_cmd_en(SDIO_o_cmd_en),
    .i_cmd_tristate(SDIO_o_cmd_tristate),
    .i_cmd_data(SDIO_o_cmd_data),
    .i_data_en(SDIO_o_data_en),
    .i_rx_en(SDIO_o_rx_en),
    .i_data_tristate(SDIO_o_data_tristate),
    .i_tx_data(SDIO_o_tx_data),
    .o_data_busy(SDIO_i_card_busy),
    .o_cmd_strb(SDIO_i_cmd_strb),
    .o_cmd_data(SDIO_i_cmd_data),
    .o_cmd_collision(SDIO_i_cmd_collision),
    .o_crcack(SDIO_i_crcack),
    .o_crcnak(SDIO_i_crcnak),
    .o_rx_strb(SDIO_i_rx_strb),
    .o_rx_data(SDIO_i_rx_data),
    .MAC_VALID(SDIO_AC_VALID),
    .MAC_DATA(SDIO_AC_DATA),
    .MAD_VALID(SDIO_AD_VALID),
    .MAD_DATA(SDIO_AD_DATA),

    .o_ck(USD_CLK),
    .i_ds(1'b0), // could use USD_NCD
    .io_cmd_tristate(SDIO_CMD_tri),
    .o_cmd(SDIO_CMD_o),
    .i_cmd(SDIO_CMD_i),
    .io_dat_tristate(SDIO_DAT_tri),
    .o_dat(SDIO_DAT_o),
    .i_dat(SDIO_DAT_i),

    .o_debug()
);


endmodule
