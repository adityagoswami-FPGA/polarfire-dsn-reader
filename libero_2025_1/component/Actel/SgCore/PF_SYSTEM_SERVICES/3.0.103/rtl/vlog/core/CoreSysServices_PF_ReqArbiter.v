// ****************************************************************************/    
// Actel Corporation Proprietary and Confidential    
// Copyright 2010 Actel Corporation.  All rights reserved.    
//    
// ANY USE OR REDISTRIBUTION IN PART OR IN WHOLE MUST BE HANDLED IN    
// ACCORDANCE WITH THE ACTEL LICENSE AGREEMENT AND MUST BE APPROVED    
// IN ADVANCE IN WRITING.    
//    
// Description: CoreSysServices_PF_ReqArbite - Arbiter between AMBA-FF requests
//    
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
// 86863  08/Feb/2017  IP  Resolved unrecognized service issue in ucvalid_cmd
//                         logic.  
//                         ca_unrecog_cmd not required.
//
// Notes:    
// 1. v2.1.6 08/Feb/2017  ca_unrecog_cmd not used to move the arbitration FSM
//                        to Idle.
//                        sysserv_req_inprog logic changed and not dependent on
//                        ca_unrecog_cmd since the service request needs to go
//                        to System Controller.
//                        
// ****************************************************************************/    
`timescale 1 ns/10 ps    
 
 
module CoreSysServices_PF_ReqArbiter (    
                                           CLK
                                          ,RESETN
                                          // Request from AMBA interface
                                          ,ARB_SYSSERV_REQ
                                          // Request from non-AMBA FF interface
                                          ,ARB_FFNONTIMED_REQ
                                          ,ARB_FFTIMED_REQ  
                                          ,ARB_SYSSERV_BUSY
                                          ,ARB_FF_BUSY  
                                          ,ARB_SYSSERVREQ_INPROG
                                          ,ARB_FFNONTIMEDREQ_INPROG
                                          ,ARB_FFTIMEDREQ_INPROG
                                          
                                          ,FAULT_DET_FSM_REQARBITER
                                          );
   


   //------------------------------------------------------------------------------    
   // Parameter declarations    
   //------------------------------------------------------------------------------    
   parameter FAMILY                 = 26;
   parameter SNSERVICE              = 0;
   parameter UCSERVICE              = 0;
   parameter DVSERVICE              = 0;
   parameter DCSERVICE              = 0;
   parameter RDDIGEST               = 0;
   parameter QUERYSECSERVICE        = 0; 
   parameter RDDEBUGINFO            = 0;
   parameter AUTHBITSTREAM          = 0;
   parameter AUTHIAPIMG             = 0;
   
   parameter DIGSIGSERVICE          = 0;
   parameter SECNVMWR               = 0;
   parameter SECNVMRD               = 0;
   parameter PUFEMSERVICE           = 0;
   parameter NONCESERVICE           = 0;
    
   parameter FFSERVICE              = 0;
   parameter DIGESTCHECK            = 0;
   parameter IAPSERVICE             = 0;
   parameter IAPAUTOUPD             = 0;
   
   parameter HI_REL                 = 0;

   // Local parameters - FSM   
   localparam ARB_IDLE_ST           = 3'b000;
   localparam ARB_FFNONTIMED_ST     = 3'b001;
   localparam ARB_FFTIMED_ST        = 3'b010;
   localparam ARB_SYSSERV_ST        = 3'b011;
   localparam ARB_DONE_ST           = 3'b100;
   
   localparam ARB_IDLE_ST_H3_0            = 9'b100000011;
   localparam ARB_IDLE_ST_H3_1            = 9'b000000011;
   localparam ARB_IDLE_ST_H3_2            = 9'b100000001;
   localparam ARB_IDLE_ST_H3_3            = 9'b100000010;
   localparam ARB_IDLE_ST_H3_4            = 9'b100000111;
   localparam ARB_IDLE_ST_H3_5            = 9'b100001011;
   localparam ARB_IDLE_ST_H3_6            = 9'b100010011;
   localparam ARB_IDLE_ST_H3_7            = 9'b100100011;
   localparam ARB_IDLE_ST_H3_8            = 9'b101000011;
   localparam ARB_IDLE_ST_H3_9            = 9'b110000011;

   localparam ARB_FFNONTIMED_ST_H3_0            = 9'b110100100;
   localparam ARB_FFNONTIMED_ST_H3_1            = 9'b010100100;
   localparam ARB_FFNONTIMED_ST_H3_2            = 9'b100100100;
   localparam ARB_FFNONTIMED_ST_H3_3            = 9'b110000100;
   localparam ARB_FFNONTIMED_ST_H3_4            = 9'b110100000;
   localparam ARB_FFNONTIMED_ST_H3_5            = 9'b110100101;
   localparam ARB_FFNONTIMED_ST_H3_6            = 9'b110100110;
   localparam ARB_FFNONTIMED_ST_H3_7            = 9'b110101100;
   localparam ARB_FFNONTIMED_ST_H3_8            = 9'b110110100;
   localparam ARB_FFNONTIMED_ST_H3_9            = 9'b111100100;
   
   localparam ARB_FFTIMED_ST_H3_0            = 9'b010101000;
   localparam ARB_FFTIMED_ST_H3_1            = 9'b000101000;
   localparam ARB_FFTIMED_ST_H3_2            = 9'b010001000;
   localparam ARB_FFTIMED_ST_H3_3            = 9'b010100000;
   localparam ARB_FFTIMED_ST_H3_4            = 9'b010101001;
   localparam ARB_FFTIMED_ST_H3_5            = 9'b010101010;
   localparam ARB_FFTIMED_ST_H3_6            = 9'b010101100;
   localparam ARB_FFTIMED_ST_H3_7            = 9'b010111000;
   localparam ARB_FFTIMED_ST_H3_8            = 9'b011101000;
   localparam ARB_FFTIMED_ST_H3_9            = 9'b110101000;
   
   localparam ARB_SYSSERV_ST_H3_0            = 9'b100110000;
   localparam ARB_SYSSERV_ST_H3_1            = 9'b000110000;
   localparam ARB_SYSSERV_ST_H3_2            = 9'b100010000;
   localparam ARB_SYSSERV_ST_H3_3            = 9'b100100000;
   localparam ARB_SYSSERV_ST_H3_4            = 9'b100110001;
   localparam ARB_SYSSERV_ST_H3_5            = 9'b100110010;
   localparam ARB_SYSSERV_ST_H3_6            = 9'b100110100;
   localparam ARB_SYSSERV_ST_H3_7            = 9'b100111000;
   localparam ARB_SYSSERV_ST_H3_8            = 9'b101110000;
   localparam ARB_SYSSERV_ST_H3_9            = 9'b110110000;
   
   localparam ARB_DONE_ST_H3_0            = 9'b111000000;
   localparam ARB_DONE_ST_H3_1            = 9'b011000000;
   localparam ARB_DONE_ST_H3_2            = 9'b101000000;
   localparam ARB_DONE_ST_H3_3            = 9'b110000000;
   localparam ARB_DONE_ST_H3_4            = 9'b111000001;
   localparam ARB_DONE_ST_H3_5            = 9'b111000010;
   localparam ARB_DONE_ST_H3_6            = 9'b111000100;
   localparam ARB_DONE_ST_H3_7            = 9'b111001000;
   localparam ARB_DONE_ST_H3_8            = 9'b111010000;
   localparam ARB_DONE_ST_H3_9            = 9'b111100000;
   

   //------------------------------------------------------------------------------    
   // Port declarations    
   //------------------------------------------------------------------------------    
    
   // -----------    
   // Inputs    
   // -----------    
   input      CLK;    
   input      RESETN;  

   input      ARB_SYSSERV_BUSY;   
   input      ARB_FF_BUSY;
   input      ARB_SYSSERV_REQ;
   input      ARB_FFNONTIMED_REQ;
   input      ARB_FFTIMED_REQ;
   
   // -----------   
   // Outputs   
   // -----------   
   output     ARB_SYSSERVREQ_INPROG;
   output     ARB_FFNONTIMEDREQ_INPROG;
   output     ARB_FFTIMEDREQ_INPROG;

   output reg FAULT_DET_FSM_REQARBITER;

   //------------------------------------------------------------------------------    
   // Internal Signals
   //------------------------------------------------------------------------------    
  // reg [2:0]  arb_curr_state;
 //  reg [2:0]  arb_next_state;

   reg        sysserv_req_inprog;
   reg        ffnontimed_req_inprog;
   reg        fftimed_req_inprog;
   reg        ARB_SYSSERV_BUSY_r;
   reg        ARB_FF_BUSY_r;
   reg        ARB_SYSSERVREQ_INPROG;
   reg        ARB_FFNONTIMEDREQ_INPROG;
   reg        ARB_FFTIMEDREQ_INPROG;

   //////////////////////////////////////////////////////////////////////////////   
   //                           Start-of-Code                                  //   
   //////////////////////////////////////////////////////////////////////////////   

   localparam OPTIMIZE   = (HI_REL > 0) ? 0 : 1; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3
   localparam arb_curr_state_width = (HI_REL > 0) ? 9 : 3; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3 
   localparam arb_next_state_width = (HI_REL > 0) ? 9 : 3; //FSM encoding : 1 - one-Hot ; 0 - Hamming-3    
   
generate 
    if(OPTIMIZE == 1)
    begin : FSM_WITH_ONEHOT
    reg [arb_curr_state_width -1:0] arb_curr_state /* synthesis syn_preserve=1 */;
    reg [arb_next_state_width -1:0] arb_next_state /* synthesis syn_preserve=1 */;
       
   always @(posedge CLK or negedge RESETN) begin
      if(!RESETN) begin
         arb_curr_state <= ARB_IDLE_ST;
      end
      else begin
         arb_curr_state <= arb_next_state;         
      end
   end

   always @(*) begin
      sysserv_req_inprog    = 1'b0;
      ffnontimed_req_inprog = 1'b0;
      fftimed_req_inprog    = 1'b0;
      arb_next_state        = arb_curr_state;
      
      case(arb_curr_state)
        ARB_IDLE_ST: begin
           if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_FFNONTIMED_REQ) begin
              arb_next_state        = ARB_FFNONTIMED_ST;
              ffnontimed_req_inprog = 1'b1;
              fftimed_req_inprog    = 1'b0;
           end
           else if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_FFTIMED_REQ) begin
              arb_next_state        = ARB_FFTIMED_ST;
              ffnontimed_req_inprog = 1'b0;
              fftimed_req_inprog    = 1'b1;
           end
           else if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_SYSSERV_REQ) begin
              arb_next_state     = ARB_SYSSERV_ST;
              sysserv_req_inprog = 1'b1;
           end
        end

        ARB_FFNONTIMED_ST: begin
           sysserv_req_inprog    = 1'b0;
           ffnontimed_req_inprog = 1'b1;           

           if(!ARB_FF_BUSY && ARB_FF_BUSY_r) begin
              arb_next_state = ARB_DONE_ST;
           end
        end

        ARB_FFTIMED_ST: begin
           sysserv_req_inprog = 1'b0;
           fftimed_req_inprog = 1'b1;           

           if(!ARB_FF_BUSY && ARB_FF_BUSY_r) begin
              arb_next_state = ARB_DONE_ST;
           end
        end

        ARB_SYSSERV_ST: begin
           sysserv_req_inprog    = 1'b1;
           ffnontimed_req_inprog = 1'b0;
           fftimed_req_inprog    = 1'b0;

           if(!ARB_SYSSERV_BUSY && ARB_SYSSERV_BUSY_r) begin
              arb_next_state = ARB_DONE_ST;
           end
        end        
        
        ARB_DONE_ST: begin
           arb_next_state = ARB_IDLE_ST;
        end

        default: arb_next_state = ARB_IDLE_ST;
      endcase
   end // always @ (*)
   end
   
   else 
    begin : FSM_WITH_HAMMING3
    reg [arb_curr_state_width -1:0] arb_curr_state /* synthesis syn_safe_case=1 syn_encoding="original" syn_preserve=1 */;
    reg [arb_next_state_width -1:0] arb_next_state /* synthesis syn_safe_case=1 syn_encoding="original" syn_preserve=1 */;
       
   always @(posedge CLK or negedge RESETN) begin
      if(!RESETN) begin
         arb_curr_state <= ARB_IDLE_ST_H3_0;
      end
      else begin
         arb_curr_state <= arb_next_state;         
      end
   end

   always @(*) begin
      sysserv_req_inprog    = 1'b0;
      ffnontimed_req_inprog = 1'b0;
      fftimed_req_inprog    = 1'b0;
      arb_next_state        = arb_curr_state;
      FAULT_DET_FSM_REQARBITER = 1'b0;
      
      case(arb_curr_state)
      
      ARB_IDLE_ST_H3_0,
      ARB_IDLE_ST_H3_1,
      ARB_IDLE_ST_H3_2,
      ARB_IDLE_ST_H3_3,
      ARB_IDLE_ST_H3_4,
      ARB_IDLE_ST_H3_5,
      ARB_IDLE_ST_H3_6,
      ARB_IDLE_ST_H3_7,
      ARB_IDLE_ST_H3_8,
      ARB_IDLE_ST_H3_9: begin
           if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_FFNONTIMED_REQ) begin
              arb_next_state        = ARB_FFNONTIMED_ST_H3_0;
              ffnontimed_req_inprog = 1'b1;
              fftimed_req_inprog    = 1'b0;
           end
           else if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_FFTIMED_REQ) begin
              arb_next_state        = ARB_FFTIMED_ST_H3_0;
              ffnontimed_req_inprog = 1'b0;
              fftimed_req_inprog    = 1'b1;
           end
           else if(!ARB_SYSSERV_BUSY && !ARB_FFTIMEDREQ_INPROG && !ARB_FFNONTIMEDREQ_INPROG && ARB_SYSSERV_REQ) begin
              arb_next_state     = ARB_SYSSERV_ST_H3_0;
              sysserv_req_inprog = 1'b1;
           end
        end
        
        ARB_FFNONTIMED_ST_H3_0,
        ARB_FFNONTIMED_ST_H3_1,
        ARB_FFNONTIMED_ST_H3_2,
        ARB_FFNONTIMED_ST_H3_3,
        ARB_FFNONTIMED_ST_H3_4,
        ARB_FFNONTIMED_ST_H3_5,
        ARB_FFNONTIMED_ST_H3_6,
        ARB_FFNONTIMED_ST_H3_7,
        ARB_FFNONTIMED_ST_H3_8,
        ARB_FFNONTIMED_ST_H3_9: begin
           sysserv_req_inprog    = 1'b0;
           ffnontimed_req_inprog = 1'b1;           

           if(!ARB_FF_BUSY && ARB_FF_BUSY_r) begin
              arb_next_state = ARB_DONE_ST_H3_0;
           end
        end

        ARB_FFTIMED_ST_H3_0,
        ARB_FFTIMED_ST_H3_1,
        ARB_FFTIMED_ST_H3_2,
        ARB_FFTIMED_ST_H3_3,
        ARB_FFTIMED_ST_H3_4,
        ARB_FFTIMED_ST_H3_5,
        ARB_FFTIMED_ST_H3_6,
        ARB_FFTIMED_ST_H3_7,
        ARB_FFTIMED_ST_H3_8,
        ARB_FFTIMED_ST_H3_9: begin
           sysserv_req_inprog = 1'b0;
           fftimed_req_inprog = 1'b1;           

           if(!ARB_FF_BUSY && ARB_FF_BUSY_r) begin
              arb_next_state = ARB_DONE_ST_H3_0;
           end
        end

        ARB_SYSSERV_ST_H3_0,
        ARB_SYSSERV_ST_H3_1,
        ARB_SYSSERV_ST_H3_2,
        ARB_SYSSERV_ST_H3_3,
        ARB_SYSSERV_ST_H3_4,
        ARB_SYSSERV_ST_H3_5,
        ARB_SYSSERV_ST_H3_6,
        ARB_SYSSERV_ST_H3_7,
        ARB_SYSSERV_ST_H3_8,
        ARB_SYSSERV_ST_H3_9: begin
           sysserv_req_inprog    = 1'b1;
           ffnontimed_req_inprog = 1'b0;
           fftimed_req_inprog    = 1'b0;

           if(!ARB_SYSSERV_BUSY && ARB_SYSSERV_BUSY_r) begin
              arb_next_state = ARB_DONE_ST_H3_0;
           end
        end        
        
        ARB_DONE_ST_H3_0,
        ARB_DONE_ST_H3_1,
        ARB_DONE_ST_H3_2,
        ARB_DONE_ST_H3_3,
        ARB_DONE_ST_H3_4,
        ARB_DONE_ST_H3_5,
        ARB_DONE_ST_H3_6,
        ARB_DONE_ST_H3_7,
        ARB_DONE_ST_H3_8,
        ARB_DONE_ST_H3_9: begin
           arb_next_state = ARB_IDLE_ST_H3_0;
        end

        default: 
        begin
        arb_next_state = ARB_IDLE_ST_H3_0;
        FAULT_DET_FSM_REQARBITER = 1'b1;
        end
      endcase
   end // always @ (*)

   end
    
endgenerate
    
   // Registered signals
   always @(posedge CLK or negedge RESETN) begin
      if(!RESETN) begin
         ARB_SYSSERV_BUSY_r <= 1'b0;
         ARB_FF_BUSY_r      <= 1'b0;
      end
      else begin
         ARB_SYSSERV_BUSY_r <= ARB_SYSSERV_BUSY;
         ARB_FF_BUSY_r      <= ARB_FF_BUSY;
      end
   end

   // Registered grant outputs
   always @(posedge CLK or negedge RESETN) begin
      if(!RESETN) begin
         ARB_SYSSERVREQ_INPROG    <= 1'b0;
         ARB_FFNONTIMEDREQ_INPROG <= 1'b0;
         ARB_FFTIMEDREQ_INPROG    <= 1'b0;
      end
      else begin
         ARB_SYSSERVREQ_INPROG    <= sysserv_req_inprog;
         ARB_FFNONTIMEDREQ_INPROG <= ffnontimed_req_inprog;
         ARB_FFTIMEDREQ_INPROG    <= fftimed_req_inprog;
      end
   end

endmodule // CoreSysServices_PF_ReqArbiter



