// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Nov 17 15:19:22 2025
// Host        : pcetu-197 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/MATR058/Desktop/projet-fpga/projet_fpga_detecteur_de_h/projet_fpga_detecteur_de_h.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_h_filter_0_0/HDMI_bd_h_filter_0_0_stub.v
// Design      : HDMI_bd_h_filter_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "h_filter,Vivado 2023.1" *)
module HDMI_bd_h_filter_0_0(pixelClk, vid_pVSync, x_in, y_in, h_found_in, 
  x_out, y_out, h_found_out)
/* synthesis syn_black_box black_box_pad_pin="vid_pVSync,x_in[10:0],y_in[10:0],h_found_in,x_out[10:0],y_out[10:0],h_found_out" */
/* synthesis syn_force_seq_prim="pixelClk" */;
  input pixelClk /* synthesis syn_isclock = 1 */;
  input vid_pVSync;
  input [10:0]x_in;
  input [10:0]y_in;
  input h_found_in;
  output [10:0]x_out;
  output [10:0]y_out;
  output h_found_out;
endmodule
