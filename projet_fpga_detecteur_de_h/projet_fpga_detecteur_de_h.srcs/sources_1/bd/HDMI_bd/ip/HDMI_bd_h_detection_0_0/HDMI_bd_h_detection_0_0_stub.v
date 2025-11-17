// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Nov 17 14:12:47 2025
// Host        : pcetu-197 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top HDMI_bd_h_detection_0_0 -prefix
//               HDMI_bd_h_detection_0_0_ HDMI_bd_h_detection_0_0_stub.v
// Design      : HDMI_bd_h_detection_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "h_detection,Vivado 2023.1" *)
module HDMI_bd_h_detection_0_0(pixelClk, vid_pHSync, vid_pVSync, vid_pVDE, 
  vid_pData, LED_R, LED_G, LED_B, LED_TEST, x, y, h_found)
/* synthesis syn_black_box black_box_pad_pin="vid_pVSync,vid_pVDE,vid_pData[23:0],LED_R[1:0],LED_G[1:0],LED_B[1:0],LED_TEST[3:0],x[10:0],y[10:0],h_found" */
/* synthesis syn_force_seq_prim="pixelClk" */
/* synthesis syn_force_seq_prim="vid_pHSync" */;
  input pixelClk /* synthesis syn_isclock = 1 */;
  input vid_pHSync /* synthesis syn_isclock = 1 */;
  input vid_pVSync;
  input vid_pVDE;
  input [23:0]vid_pData;
  output [1:0]LED_R;
  output [1:0]LED_G;
  output [1:0]LED_B;
  output [3:0]LED_TEST;
  output [10:0]x;
  output [10:0]y;
  output h_found;
endmodule
