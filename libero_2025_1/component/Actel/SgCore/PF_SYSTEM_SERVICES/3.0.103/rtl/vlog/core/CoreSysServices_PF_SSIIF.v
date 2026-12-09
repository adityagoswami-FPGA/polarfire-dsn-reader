// ****************************************************************************/    
// Actel Corporation Proprietary and Confidential    
// Copyright 2010 Actel Corporation.  All rights reserved.    
//    
// ANY USE OR REDISTRIBUTION IN PART OR IN WHOLE MUST BE HANDLED IN    
// ACCORDANCE WITH THE ACTEL LICENSE AGREEMENT AND MUST BE APPROVED    
// IN ADVANCE IN WRITING.    
//    
// Description: CoreSysServices_PF_SSIIF
//              This is an SSI Interface macro.
// Revision Information:    
// Date            Description    
// ----            -----------------------------------------    
// 16May13         Inital. Ports and Parameters declaration    
//    
// SVN Revision Information:    
// SVN $Revision: 42966 $    
// SVN $Date: 2023-05-29 16:18:35 +0530 (Mon, 29 May 2023) $    
//    
// Resolved SARs    
// SAR      Date     Who   Description    
//     
// Notes:    
// 1.    CLR_FF_TIMED_ENTRY_FLAG added for SAR#89098
//    
// ****************************************************************************/    
`timescale 1 ns/10 ps    

 
module CoreSysServices_PF_SSIIF (    
                                     CLK
                                     ,RESETN
                                     // Backend Input Signals
                                     ,BKIF_REQ
                                     ,BKIF_CMD
                                     ,BKIF_INIT
                                     // Optional Backend Output Signals, 
                                     // Required for System Services IP
                                     ,BKIF_REG_WEN
                                     ,BKIF_REG_STATUS
                                     ,BKIF_STATUS_WEN
                                     ,BKIF_REG_ACK
                                     ,BKIF_SSITRANS_DONE
                                     // Signals from SSI interface
                                     ,SS_ACK
                                     ,SS_BUSY
                                     ,SS_BUSY_SYNC 
                                     ,SS_STATUS
                                     // Signals to SSI interface
                                     ,SS_CMD
                                     ,SS_ABORT
                                     ,SS_REQ
                                     ,CLR_FF_TIMED_ENTRY_FLAG
                            
                                     ,FAULT_DET_FSM_SSIIF         
                                     );   

   //------------------------------------------------------------------------------    
   // Parameter declarations    
   //------------------------------------------------------------------------------  
   
   parameter HI_REL                 = 0;
 
   localparam SSI_IDLE       = 3'b000;
   localparam SSI_CMD_PHASE  = 3'b001;
   localparam SSI_REQ_PHASE  = 3'b010;
   localparam SSI_ACK_WAIT   = 3'b011;
   localparam SSI_RESP_PHASE = 3'b100;
   localparam SSI_RESP_WAIT  = 3'b101;
   
   localparam SSI_IDLE_H3_0       = 10'b0100000101;
   localparam SSI_IDLE_H3_1       = 10'b0000000101;
   localparam SSI_IDLE_H3_2       = 10'b0100000001;
   localparam SSI_IDLE_H3_3       = 10'b0100000100;
   localparam SSI_IDLE_H3_4       = 10'b0100000111;
   localparam SSI_IDLE_H3_5       = 10'b0100001101;
   localparam SSI_IDLE_H3_6       = 10'b0100010101;
   localparam SSI_IDLE_H3_7       = 10'b0100100101;
   localparam SSI_IDLE_H3_8       = 10'b0101000101;
   localparam SSI_IDLE_H3_9       = 10'b0110000101;
   localparam SSI_IDLE_H3_10      = 10'b1100000101;
   
   localparam SSI_CMD_PHASE_H3_0       = 10'b1000000110;
   localparam SSI_CMD_PHASE_H3_1       = 10'b0000000110;
   localparam SSI_CMD_PHASE_H3_2       = 10'b1000000010;
   localparam SSI_CMD_PHASE_H3_3       = 10'b1000000100;
   localparam SSI_CMD_PHASE_H3_4       = 10'b1000000111;
   localparam SSI_CMD_PHASE_H3_5       = 10'b1000001110;
   localparam SSI_CMD_PHASE_H3_6       = 10'b1000010110;
   localparam SSI_CMD_PHASE_H3_7       = 10'b1000100110;
   localparam SSI_CMD_PHASE_H3_8       = 10'b1001000110;
   localparam SSI_CMD_PHASE_H3_9       = 10'b1010000110;
   localparam SSI_CMD_PHASE_H3_10      = 10'b1100000110;
   
   localparam SSI_REQ_PHASE_H3_0       = 10'b1101001000;
   localparam SSI_REQ_PHASE_H3_1       = 10'b0101001000;
   localparam SSI_REQ_PHASE_H3_2       = 10'b1001001000;
   localparam SSI_REQ_PHASE_H3_3       = 10'b1100001000;
   localparam SSI_REQ_PHASE_H3_4       = 10'b1101000000;
   localparam SSI_REQ_PHASE_H3_5       = 10'b1101001001;
   localparam SSI_REQ_PHASE_H3_6       = 10'b1101001010;
   localparam SSI_REQ_PHASE_H3_7       = 10'b1101001100;
   localparam SSI_REQ_PHASE_H3_8       = 10'b1101011000;
   localparam SSI_REQ_PHASE_H3_9       = 10'b1101101000;
   localparam SSI_REQ_PHASE_H3_10      = 10'b1111001000;
   
   localparam SSI_ACK_WAIT_H3_0       = 10'b0101010000;
   localparam SSI_ACK_WAIT_H3_1       = 10'b0001010000;
   localparam SSI_ACK_WAIT_H3_2       = 10'b0100010000;
   localparam SSI_ACK_WAIT_H3_3       = 10'b0101000000;
   localparam SSI_ACK_WAIT_H3_4       = 10'b0101010001;
   localparam SSI_ACK_WAIT_H3_5       = 10'b0101010010;
   localparam SSI_ACK_WAIT_H3_6       = 10'b0101010100;
   localparam SSI_ACK_WAIT_H3_7       = 10'b0101011000;
   localparam SSI_ACK_WAIT_H3_8       = 10'b0101110000;
   localparam SSI_ACK_WAIT_H3_9       = 10'b0111010000;
   localparam SSI_ACK_WAIT_H3_10      = 10'b1101010000;
   
   localparam SSI_RESP_PHASE_H3_0       = 10'b1001100000;
   localparam SSI_RESP_PHASE_H3_1       = 10'b0001100000;
   localparam SSI_RESP_PHASE_H3_2       = 10'b1000100000;
   localparam SSI_RESP_PHASE_H3_3       = 10'b1001000000;
   localparam SSI_RESP_PHASE_H3_4       = 10'b1001100001;
   localparam SSI_RESP_PHASE_H3_5       = 10'b1001100010;
   localparam SSI_RESP_PHASE_H3_6       = 10'b1001100100;
   localparam SSI_RESP_PHASE_H3_7       = 10'b1001101000;
   localparam SSI_RESP_PHASE_H3_8       = 10'b1001110000;
   localparam SSI_RESP_PHASE_H3_9       = 10'b1011100000;
   localparam SSI_RESP_PHASE_H3_10      = 10'b1101100000;
   
   localparam SSI_RESP_WAIT_H3_0       = 10'b1110000000;
   localparam SSI_RESP_WAIT_H3_1       = 10'b0110000000;
   localparam SSI_RESP_WAIT_H3_2       = 10'b1010000000;
   localparam SSI_RESP_WAIT_H3_3       = 10'b1100000000;
   localparam SSI_RESP_WAIT_H3_4       = 10'b1110000001;
   localparam SSI_RESP_WAIT_H3_5       = 10'b1110000010;
   localparam SSI_RESP_WAIT_H3_6       = 10'b1110000100;
   localparam SSI_RESP_WAIT_H3_7       = 10'b1110001000;
   localparam SSI_RESP_WAIT_H3_8       = 10'b1110010000;
   localparam SSI_RESP_WAIT_H3_9       = 10'b1110100000;
   localparam SSI_RESP_WAIT_H3_10      = 10'b1111000000;
 

   //------------------------------------------------------------------------------    
   // Port declarations    
   //------------------------------------------------------------------------------    
    
   // -----------    
   // Inputs    
   // -----------    
   input      CLK;    
   input      RESETN;  
        
   // Signals from SSI interface
   input        BKIF_REQ;
   input [15:0] BKIF_CMD;   
   input        BKIF_INIT;

   // Signals from SSI interface
   input        SS_ACK;                // SSI::Service Request Ack
   input        SS_BUSY;               // SSI::Service Request Busy
                                       // Indicates controller is busy processing request.
   input        SS_BUSY_SYNC;          // SSI::Service Request Busy Synchronized// For SAR#89098
   input [15:0] SS_STATUS;             // SSI::Service Request Status

   // -----------    
   // Outputs    
   // -----------    
   // Signals to SSI interface (from SSI FSM)
   output [15:0] SS_CMD;                // SSI::Service Request Command/Data
   output        SS_ABORT;              // SSI::Service Request Abort
   output        SS_REQ;                // SSI::Service Request
   // Optionals but required for System Services IP
   output        BKIF_STATUS_WEN;
   output [15:0] BKIF_REG_STATUS;
   output        BKIF_REG_ACK;
   output        BKIF_REG_WEN;
   output        BKIF_SSITRANS_DONE;   
   output        CLR_FF_TIMED_ENTRY_FLAG;
   
   output reg FAULT_DET_FSM_SSIIF;

   //------------------------------------------------------------------------------    
   // Internal Signals
   //------------------------------------------------------------------------------    
  // reg [2:0]  ssi_curr_state;
  // reg [2:0]  ssi_next_state;

   reg        cs_req;
   reg [15:0] cs_cmd;
   reg        cs_abort;   
   reg [15:0] cs_cmd_r;
   reg        cs_req_r;   
   reg        BKIF_STATUS_WEN;   
   reg [15:0] BKIF_REG_STATUS;
   reg [15:0] BKIF_REG_STATUS_r;
   reg        BKIF_REG_ACK;
   reg        BKIF_REG_WEN;
   reg        BKIF_SSITRANS_DONE;
   reg        BKIF_INIT_r;
   reg        SS_BUSY_r;   
   reg [15:0] SS_CMD;  
   reg        SS_ABORT;
   reg        SS_REQ;  

   wire       BKIF_INIT_pulse;
   wire       SS_BUSY_falledge;   
   //wire       SS_BUSY_SYNC_falledge;   
   reg        SS_BUSY_SYNC_falledge;  // AP 28/07/21 - Change 1c 
   reg        SS_BUSY_SYNC_r;   
   wire       CLR_FF_TIMED_ENTRY_FLAG; 
   reg        clr_ff_timed_entry; 
   reg        clr_ff_timed_entry_r;

   //////////////////////////////////////////////////////////////////////////////   
   //                           Start-of-Code                                  //   
   //////////////////////////////////////////////////////////////////////////////   


   // --------------------------------------------------------------------------
   /////////////////////////////////////////////////////////////////////////////
   //                                                                         //
   //        |||||  |||||  ||||||          |||||| |||||| ||\  /||             //
   //        ||     ||       ||            ||     ||     ||\\//||             //
   //        |||||  |||||    ||     ==     ||||   |||||| || \/ ||             //
   //           ||     ||    ||            ||         || ||    ||             //
   //        |||||  |||||  ||||||          ||     |||||| ||    ||             //
   //                                                                         //
   /////////////////////////////////////////////////////////////////////////////
   // --------------------------------------------------------------------------    

   
  localparam OPTIMIZE   = (HI_REL > 0) ? 0 : 1; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3
   localparam ssi_curr_state_width = (HI_REL > 0) ? 10 : 3; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3 
   localparam ssi_next_state_width = (HI_REL > 0) ? 10 : 3; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3  
   
   
   // --------------------------------------------------------------------------
   // SSI State Machine
   // --------------------------------------------------------------------------
   
generate 
    if(OPTIMIZE == 1)
    begin : FSM_WITH_ONEHOT
    reg [ssi_curr_state_width -1:0] ssi_curr_state /* synthesis syn_preserve=1 */;
    reg [ssi_next_state_width -1:0] ssi_next_state /* synthesis syn_preserve=1 */;
    
   always @(posedge CLK or negedge RESETN) begin
      if(RESETN == 1'b0) begin
         ssi_curr_state <= SSI_IDLE;
      end
      else begin
         ssi_curr_state <= ssi_next_state;
      end
   end

   // --------------------------------------------------------------------------
   // Request Phase: Next state and output decoder
   // --------------------------------------------------------------------------
   // The Backend signals BKIF_REG_STATUS, BKIF_REG_WEN, BKIF_REG_ACK and
   // BKIF_STATUS_WEN are optional signals, but are MUST to be used when the
   // SSIIF macro is used with CoreSysServices_PF IP.
   // BKIF_REG_STATUS - Provides the status received from the System controller
   //                    on the SS_STATUS interface.
   // BKIF_STATUS_WEN - The status received is validated with the status write
   //                    enable signal.
   //                    It is used to provide write enable to the 
   //                    CoreSysServices_PF IP for writing the APB Status register.
   // BKIF_REG_WEN    - It is used to provide write enable to the
   //                    CoreSysServices_PF IP for writing the APB register.
   // BKIF_REG_ACK    - Provides the acknowledgement received on the SSI IF on
   //                    SS_ACK signal.
   // BKIF_SSITRANS_DONE - Indicates that the SSI transaction is done on the 
   //                       SSI IF.
   // --------------------------------------------------------------------------
   // --------------------------------------------------------------------------
   always @(*) begin
      ssi_next_state       = ssi_curr_state;
      cs_cmd               = cs_cmd_r;
      cs_req               = cs_req_r;
      cs_abort             = 1'b0;
      BKIF_REG_STATUS     = BKIF_REG_STATUS_r;
      BKIF_REG_WEN        = 1'b0;
      BKIF_REG_ACK        = 1'b0;
      BKIF_STATUS_WEN     = 1'b0;
      BKIF_SSITRANS_DONE  = 1'b0;
      clr_ff_timed_entry  = 1'b0;

      case(ssi_curr_state)
        SSI_IDLE: begin
           // Enable the SSI FSM
           if(BKIF_INIT_pulse) begin  
              ssi_next_state = SSI_CMD_PHASE;
           end
        end

        SSI_CMD_PHASE: begin
           // Check if the busy is low, that is,
           // check that there is no other service in progress.
           if(SS_BUSY_SYNC == 1'b0 && BKIF_REQ == 1'b1) begin
              cs_cmd         = BKIF_CMD[15:0];
              ssi_next_state = SSI_ACK_WAIT;
              cs_req         = 1'b1;
              
	      clr_ff_timed_entry = 1'b1;
           end           
        end

        SSI_ACK_WAIT: begin
           // Outputs
           // Maintain the SSI request until the ack is received 
           // from the System Controller.
           cs_req          = 1'b1;

           // Wait for acknowledgement from the System Controller
           // Upon reception of the ack, de-assert the SSI request.
           if(SS_ACK == 1'b1) begin
              ssi_next_state = SSI_RESP_PHASE;     

              // Drive request low on receiving the ack.
              cs_req         = 1'b0;

              BKIF_REG_WEN  = 1'b1;
              BKIF_REG_ACK  = 1'b1;              
           end

        end

        SSI_RESP_PHASE: begin
           // Generate the write enable to CoreSysServices IP
           // indicating that status is available.
           // Also, provide the status available on the ssi status
           // signal.
           
	   
           //// AP 23/07/21 - Commented for Change 1a and 1b below
           //if(SS_BUSY_falledge == 1'b1) begin
           //   BKIF_REG_STATUS   = SS_STATUS[15:0]; 
           //   BKIF_STATUS_WEN   = 1'b1;
           //end
	   
	   BKIF_REG_STATUS   = SS_STATUS[15:0];    // AP 23/07/21 - Change 1a :: Sample SS_STATUS always
           
	   if(SS_BUSY_SYNC_falledge == 1'b1) begin // AP 23/07/21 - Change 1b :: Generate the WEN validating signal which is synchronized.
              BKIF_STATUS_WEN   = 1'b1;
           end

   	   if(SS_BUSY_SYNC_falledge == 1'b1) begin
              ssi_next_state = SSI_RESP_WAIT;
           end
        end

        SSI_RESP_WAIT: begin

           ssi_next_state = SSI_IDLE;

           // Outputs
           // Indicates that the SSI transaction is done.
           BKIF_SSITRANS_DONE  = 1'b1;
        end

        default: ssi_next_state = SSI_IDLE;

      endcase // case (ssi_curr_state)
   end // always @ (*)

   end
   
   else
    begin : FSM_WITH_HAMMING3
    reg [ssi_curr_state_width -1:0] ssi_curr_state /* synthesis syn_safe_case=1 syn_encoding="original" syn_preserve=1 */;
    reg [ssi_next_state_width -1:0] ssi_next_state /* synthesis syn_safe_case=1 syn_encoding="original" syn_preserve=1 */;

    
   always @(posedge CLK or negedge RESETN) begin
      if(RESETN == 1'b0) begin
         ssi_curr_state <= SSI_IDLE_H3_0;
      end
      else begin
         ssi_curr_state <= ssi_next_state;
      end
   end

   always @(*) begin
      ssi_next_state       = ssi_curr_state;
      cs_cmd               = cs_cmd_r;
      cs_req               = cs_req_r;
      cs_abort             = 1'b0;
      BKIF_REG_STATUS     = BKIF_REG_STATUS_r;
      BKIF_REG_WEN        = 1'b0;
      BKIF_REG_ACK        = 1'b0;
      BKIF_STATUS_WEN     = 1'b0;
      BKIF_SSITRANS_DONE  = 1'b0;
      clr_ff_timed_entry  = 1'b0;
      FAULT_DET_FSM_SSIIF = 1'b0;

      case(ssi_curr_state)
      
      SSI_IDLE_H3_0, 
      SSI_IDLE_H3_1, 
      SSI_IDLE_H3_2, 
      SSI_IDLE_H3_3, 
      SSI_IDLE_H3_4, 
      SSI_IDLE_H3_5, 
      SSI_IDLE_H3_6,
      SSI_IDLE_H3_7, 
      SSI_IDLE_H3_8, 
      SSI_IDLE_H3_9, 
      SSI_IDLE_H3_10: begin
           // Enable the SSI FSM
           if(BKIF_INIT_pulse) begin  
              ssi_next_state = SSI_CMD_PHASE_H3_0;
           end
        end

       SSI_CMD_PHASE_H3_0,  
       SSI_CMD_PHASE_H3_1,  
       SSI_CMD_PHASE_H3_2,  
       SSI_CMD_PHASE_H3_3,  
       SSI_CMD_PHASE_H3_4,  
       SSI_CMD_PHASE_H3_5,  
       SSI_CMD_PHASE_H3_6,  
       SSI_CMD_PHASE_H3_7,  
       SSI_CMD_PHASE_H3_8,  
       SSI_CMD_PHASE_H3_9,  
       SSI_CMD_PHASE_H3_10: begin
           // Check if the busy is low, that is,
           // check that there is no other service in progress.
           if(SS_BUSY_SYNC == 1'b0 && BKIF_REQ == 1'b1) begin
              cs_cmd         = BKIF_CMD[15:0];
              ssi_next_state = SSI_ACK_WAIT_H3_0;
              cs_req         = 1'b1;
              
	      clr_ff_timed_entry = 1'b1;
           end           
        end

        SSI_ACK_WAIT_H3_0, 
        SSI_ACK_WAIT_H3_1, 
        SSI_ACK_WAIT_H3_2, 
        SSI_ACK_WAIT_H3_3, 
        SSI_ACK_WAIT_H3_4, 
        SSI_ACK_WAIT_H3_5, 
        SSI_ACK_WAIT_H3_6, 
        SSI_ACK_WAIT_H3_7, 
        SSI_ACK_WAIT_H3_8, 
        SSI_ACK_WAIT_H3_9, 
        SSI_ACK_WAIT_H3_10: begin
           // Outputs
           // Maintain the SSI request until the ack is received 
           // from the System Controller.
           cs_req          = 1'b1;

           // Wait for acknowledgement from the System Controller
           // Upon reception of the ack, de-assert the SSI request.
           if(SS_ACK == 1'b1) begin
              ssi_next_state = SSI_RESP_PHASE_H3_0;     

              // Drive request low on receiving the ack.
              cs_req         = 1'b0;

              BKIF_REG_WEN  = 1'b1;
              BKIF_REG_ACK  = 1'b1;              
           end

        end

        SSI_RESP_PHASE_H3_0, 
        SSI_RESP_PHASE_H3_1, 
        SSI_RESP_PHASE_H3_2, 
        SSI_RESP_PHASE_H3_3, 
        SSI_RESP_PHASE_H3_4, 
        SSI_RESP_PHASE_H3_5, 
        SSI_RESP_PHASE_H3_6, 
        SSI_RESP_PHASE_H3_7, 
        SSI_RESP_PHASE_H3_8, 
        SSI_RESP_PHASE_H3_9, 
        SSI_RESP_PHASE_H3_10: begin
           // Generate the write enable to CoreSysServices IP
           // indicating that status is available.
           // Also, provide the status available on the ssi status
           // signal.
           
	   
           //// AP 23/07/21 - Commented for Change 1a and 1b below
           //if(SS_BUSY_falledge == 1'b1) begin
           //   BKIF_REG_STATUS   = SS_STATUS[15:0]; 
           //   BKIF_STATUS_WEN   = 1'b1;
           //end
	   
	   BKIF_REG_STATUS   = SS_STATUS[15:0];    // AP 23/07/21 - Change 1a :: Sample SS_STATUS always
           
	   if(SS_BUSY_SYNC_falledge == 1'b1) begin // AP 23/07/21 - Change 1b :: Generate the WEN validating signal which is synchronized.
              BKIF_STATUS_WEN   = 1'b1;
           end

   	   if(SS_BUSY_SYNC_falledge == 1'b1) begin
              ssi_next_state = SSI_RESP_WAIT_H3_0;
           end
        end

        SSI_RESP_WAIT_H3_0, 
        SSI_RESP_WAIT_H3_1, 
        SSI_RESP_WAIT_H3_2, 
        SSI_RESP_WAIT_H3_3, 
        SSI_RESP_WAIT_H3_4, 
        SSI_RESP_WAIT_H3_5, 
        SSI_RESP_WAIT_H3_6, 
        SSI_RESP_WAIT_H3_7, 
        SSI_RESP_WAIT_H3_8, 
        SSI_RESP_WAIT_H3_9, 
        SSI_RESP_WAIT_H3_10: begin

           ssi_next_state = SSI_IDLE_H3_0;

           // Outputs
           // Indicates that the SSI transaction is done.
           BKIF_SSITRANS_DONE  = 1'b1;
        end

        default: 
        begin
        ssi_next_state = SSI_IDLE_H3_0;
        FAULT_DET_FSM_SSIIF = 1'b1;
        end

      endcase // case (ssi_curr_state)
   end // always @ (*)
   
  end 
endgenerate
   assign BKIF_INIT_pulse = BKIF_INIT & !BKIF_INIT_r;


   always @(posedge CLK or negedge RESETN) begin
      if(RESETN == 1'b0) begin
         cs_cmd_r          <= 'h0;
         cs_req_r          <= 1'b0;         
         SS_BUSY_r         <= 1'b0;
         SS_BUSY_SYNC_r    <= 1'b0;
         BKIF_INIT_r       <= 1'b0;
         BKIF_REG_STATUS_r <= 'h0;         
         clr_ff_timed_entry_r <= 1'b0;         
      end
      else begin
         cs_cmd_r          <= cs_cmd;
         cs_req_r          <= cs_req;         
         SS_BUSY_r         <= SS_BUSY;
         SS_BUSY_SYNC_r    <= SS_BUSY_SYNC;
         BKIF_INIT_r       <= BKIF_INIT;
         BKIF_REG_STATUS_r <= BKIF_REG_STATUS;         
         clr_ff_timed_entry_r <= clr_ff_timed_entry; 
      end
   end

   assign SS_BUSY_falledge = SS_BUSY_r & !SS_BUSY;
   //assign SS_BUSY_SYNC_falledge = SS_BUSY_SYNC_r & !SS_BUSY_SYNC; // AP 28/07/21 - Change 1c :: Commented
   // Register the edge detection // AP 28/07/21 - Change 1c
   always @(posedge CLK or negedge RESETN) begin
      if(RESETN == 1'b0) begin
         SS_BUSY_SYNC_falledge <= 1'b0;         
      end
      else begin
         SS_BUSY_SYNC_falledge <= SS_BUSY_SYNC_r & !SS_BUSY_SYNC; 
      end
   end


   assign CLR_FF_TIMED_ENTRY_FLAG = clr_ff_timed_entry_r; 

   // --------------------------------------------------------------------------
   // SSI Interface signal generation
   // Signals are driven from SSI Interface.
   // --------------------------------------------------------------------------
   always @(posedge CLK or negedge RESETN) begin
      if(RESETN == 1'b0) begin
         SS_REQ    <= 1'b0;
         SS_CMD    <= 'h0;         
         SS_ABORT  <= 'h0;         
      end
      else begin
         SS_REQ    <= cs_req;
         SS_CMD    <= cs_cmd;
         SS_ABORT  <= cs_abort;
      end
   end


endmodule // CoreSysServices_PF_SSIIF


   
