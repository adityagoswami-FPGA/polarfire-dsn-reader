//////////////////////////////////////////////////////////////////////
// Created by SmartDesign Mon Dec  7 15:10:48 2026
// Version: 2025.1 2025.1.0.14
//////////////////////////////////////////////////////////////////////

`timescale 1ns / 100ps

// dsn_top
module dsn_top(
    // Inputs
    start,
    // Outputs
    done,
    pass
);

//--------------------------------------------------------------------
// Input
//--------------------------------------------------------------------
input  start;
//--------------------------------------------------------------------
// Output
//--------------------------------------------------------------------
output done;
output pass;
//--------------------------------------------------------------------
// Nets
//--------------------------------------------------------------------
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PADDR;
wire          CoreAPB3_C0_0_APBmslave0_PENABLE;
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PRDATA;
wire          CoreAPB3_C0_0_APBmslave0_PREADY;
wire          CoreAPB3_C0_0_APBmslave0_PSELx;
wire          CoreAPB3_C0_0_APBmslave0_PSLVERR;
wire   [31:0] CoreAPB3_C0_0_APBmslave0_PWDATA;
wire          CoreAPB3_C0_0_APBmslave0_PWRITE;
wire          CORERESET_PF_C0_0_FABRIC_RESET_N;
wire          done_net_0;
wire   [31:0] dsn_reader_0_APBMaster_PADDR;
wire          dsn_reader_0_APBMaster_PENABLE;
wire   [31:0] dsn_reader_0_APBMaster_PRDATA;
wire          dsn_reader_0_APBMaster_PREADY;
wire          dsn_reader_0_APBMaster_PSELx;
wire          dsn_reader_0_APBMaster_PSLVERR;
wire   [31:0] dsn_reader_0_APBMaster_PWDATA;
wire          dsn_reader_0_APBMaster_PWRITE;
wire          pass_net_0;
wire          PF_CLK_DIV_C0_0_CLK_OUT;
wire          PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE;
wire          PF_INIT_MONITOR_C0_0_FABRIC_POR_N;
wire          PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV;
wire          start;
wire          start_sync_0_start_out;
wire          done_net_1;
wire          pass_net_1;
//--------------------------------------------------------------------
// TiedOff Nets
//--------------------------------------------------------------------
wire          VCC_net;
wire          GND_net;
//--------------------------------------------------------------------
// Constant assignments
//--------------------------------------------------------------------
assign VCC_net = 1'b1;
assign GND_net = 1'b0;
//--------------------------------------------------------------------
// Top level output port assignments
//--------------------------------------------------------------------
assign done_net_1 = done_net_0;
assign done       = done_net_1;
assign pass_net_1 = pass_net_0;
assign pass       = pass_net_1;
//--------------------------------------------------------------------
// Component instances
//--------------------------------------------------------------------
//--------CoreAPB3_C0
CoreAPB3_C0 CoreAPB3_C0_0(
        // Inputs
        .PADDR     ( dsn_reader_0_APBMaster_PADDR ),
        .PSEL      ( dsn_reader_0_APBMaster_PSELx ),
        .PENABLE   ( dsn_reader_0_APBMaster_PENABLE ),
        .PWRITE    ( dsn_reader_0_APBMaster_PWRITE ),
        .PWDATA    ( dsn_reader_0_APBMaster_PWDATA ),
        .PRDATAS0  ( CoreAPB3_C0_0_APBmslave0_PRDATA ),
        .PREADYS0  ( CoreAPB3_C0_0_APBmslave0_PREADY ),
        .PSLVERRS0 ( CoreAPB3_C0_0_APBmslave0_PSLVERR ),
        // Outputs
        .PRDATA    ( dsn_reader_0_APBMaster_PRDATA ),
        .PREADY    ( dsn_reader_0_APBMaster_PREADY ),
        .PSLVERR   ( dsn_reader_0_APBMaster_PSLVERR ),
        .PADDRS    ( CoreAPB3_C0_0_APBmslave0_PADDR ),
        .PSELS0    ( CoreAPB3_C0_0_APBmslave0_PSELx ),
        .PENABLES  ( CoreAPB3_C0_0_APBmslave0_PENABLE ),
        .PWRITES   ( CoreAPB3_C0_0_APBmslave0_PWRITE ),
        .PWDATAS   ( CoreAPB3_C0_0_APBmslave0_PWDATA ) 
        );

//--------CORERESET_PF_C0
CORERESET_PF_C0 CORERESET_PF_C0_0(
        // Inputs
        .CLK                ( PF_CLK_DIV_C0_0_CLK_OUT ),
        .EXT_RST_N          ( PF_INIT_MONITOR_C0_0_FABRIC_POR_N ),
        .BANK_x_VDDI_STATUS ( VCC_net ),
        .BANK_y_VDDI_STATUS ( VCC_net ),
        .PLL_LOCK           ( VCC_net ),
        .SS_BUSY            ( GND_net ),
        .INIT_DONE          ( PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE ),
        .FF_US_RESTORE      ( GND_net ),
        .FPGA_POR_N         ( PF_INIT_MONITOR_C0_0_FABRIC_POR_N ),
        // Outputs
        .PLL_POWERDOWN_B    (  ),
        .FABRIC_RESET_N     ( CORERESET_PF_C0_0_FABRIC_RESET_N ) 
        );

//--------dsn_reader
dsn_reader #( 
        .MAX_APB_WAIT_CYCLES ( 40000000 ),
        .MAX_POLLS           ( 5000000 ) )
dsn_reader_0(
        // Inputs
        .clk            ( PF_CLK_DIV_C0_0_CLK_OUT ),
        .resetn         ( CORERESET_PF_C0_0_FABRIC_RESET_N ),
        .start          ( start_sync_0_start_out ),
        .APBS_PRDATA    ( dsn_reader_0_APBMaster_PRDATA ),
        .APBS_PREADY    ( dsn_reader_0_APBMaster_PREADY ),
        .APBS_PSLVERR   ( dsn_reader_0_APBMaster_PSLVERR ),
        // Outputs
        .busy           (  ),
        .done           ( done_net_0 ),
        .pass           ( pass_net_0 ),
        .fail           (  ),
        .dsn            (  ),
        .service_status (  ),
        .error_code     (  ),
        .APBS_PSEL      ( dsn_reader_0_APBMaster_PSELx ),
        .APBS_PENABLE   ( dsn_reader_0_APBMaster_PENABLE ),
        .APBS_PWRITE    ( dsn_reader_0_APBMaster_PWRITE ),
        .APBS_PADDR     ( dsn_reader_0_APBMaster_PADDR ),
        .APBS_PWDATA    ( dsn_reader_0_APBMaster_PWDATA ) 
        );

//--------PF_CLK_DIV_C0
PF_CLK_DIV_C0 PF_CLK_DIV_C0_0(
        // Inputs
        .CLK_IN  ( PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV ),
        // Outputs
        .CLK_OUT ( PF_CLK_DIV_C0_0_CLK_OUT ) 
        );

//--------PF_INIT_MONITOR_C0
PF_INIT_MONITOR_C0 PF_INIT_MONITOR_C0_0(
        // Outputs
        .FABRIC_POR_N               ( PF_INIT_MONITOR_C0_0_FABRIC_POR_N ),
        .PCIE_INIT_DONE             (  ),
        .USRAM_INIT_DONE            (  ),
        .SRAM_INIT_DONE             (  ),
        .DEVICE_INIT_DONE           ( PF_INIT_MONITOR_C0_0_DEVICE_INIT_DONE ),
        .BANK_0_CALIB_STATUS        (  ),
        .BANK_1_CALIB_STATUS        (  ),
        .BANK_2_CALIB_STATUS        (  ),
        .BANK_4_CALIB_STATUS        (  ),
        .BANK_5_CALIB_STATUS        (  ),
        .BANK_6_CALIB_STATUS        (  ),
        .BANK_7_CALIB_STATUS        (  ),
        .XCVR_INIT_DONE             (  ),
        .USRAM_INIT_FROM_SNVM_DONE  (  ),
        .USRAM_INIT_FROM_UPROM_DONE (  ),
        .USRAM_INIT_FROM_SPI_DONE   (  ),
        .SRAM_INIT_FROM_SNVM_DONE   (  ),
        .SRAM_INIT_FROM_UPROM_DONE  (  ),
        .SRAM_INIT_FROM_SPI_DONE    (  ),
        .AUTOCALIB_DONE             (  ) 
        );

//--------PF_OSC_C0
PF_OSC_C0 PF_OSC_C0_0(
        // Outputs
        .RCOSC_160MHZ_CLK_DIV ( PF_OSC_C0_0_RCOSC_160MHZ_CLK_DIV ) 
        );

//--------PF_SYSTEM_SERVICES_C0
PF_SYSTEM_SERVICES_C0 PF_SYSTEM_SERVICES_C0_0(
        // Inputs
        .CLK              ( PF_CLK_DIV_C0_0_CLK_OUT ),
        .RESETN           ( CORERESET_PF_C0_0_FABRIC_RESET_N ),
        .APBS_PADDR       ( CoreAPB3_C0_0_APBmslave0_PADDR ),
        .APBS_PSEL        ( CoreAPB3_C0_0_APBmslave0_PSELx ),
        .APBS_PENABLE     ( CoreAPB3_C0_0_APBmslave0_PENABLE ),
        .APBS_PWRITE      ( CoreAPB3_C0_0_APBmslave0_PWRITE ),
        .APBS_PWDATA      ( CoreAPB3_C0_0_APBmslave0_PWDATA ),
        // Outputs
        .USR_CMD_ERROR    (  ),
        .USR_BUSY         (  ),
        .SS_BUSY          (  ),
        .USR_RDVLD        (  ),
        .SYSSERV_INIT_REQ (  ),
        .APBS_PRDATA      ( CoreAPB3_C0_0_APBmslave0_PRDATA ),
        .APBS_PREADY      ( CoreAPB3_C0_0_APBmslave0_PREADY ),
        .APBS_PSLVERR     ( CoreAPB3_C0_0_APBmslave0_PSLVERR ) 
        );

//--------start_sync
start_sync start_sync_0(
        // Inputs
        .clk       ( PF_CLK_DIV_C0_0_CLK_OUT ),
        .resetn    ( CORERESET_PF_C0_0_FABRIC_RESET_N ),
        .start_in  ( start ),
        // Outputs
        .start_out ( start_sync_0_start_out ) 
        );


endmodule
