// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Nov 17 14:42:00 2025
// Host        : pcetu-197 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/MATR058/Desktop/ZYBO_HDMI_MGA_2018_2/project_1/project_1.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_module_marqueur_de_H_0_0/HDMI_bd_module_marqueur_de_H_0_0_stub.v
// Design      : HDMI_bd_module_marqueur_de_H_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "module_marqueur_de_H,Vivado 2023.1" *)
module HDMI_bd_module_marqueur_de_H_0_0(h_found, position_x, position_y, Data_in, 
  Data_out, vid_pVSync, vid_pHSync, vid_pVDE, clk)
/* synthesis syn_black_box black_box_pad_pin="h_found,position_x[10:0],position_y[10:0],Data_in[23:0],Data_out[23:0],vid_pVSync,vid_pVDE" */
/* synthesis syn_force_seq_prim="vid_pHSync" */
/* synthesis syn_force_seq_prim="clk" */;
  input h_found;
  input [10:0]position_x;
  input [10:0]position_y;
  input [23:0]Data_in;
  output [23:0]Data_out;
  input vid_pVSync;
  input vid_pHSync /* synthesis syn_isclock = 1 */;
  input vid_pVDE;
  input clk /* synthesis syn_isclock = 1 */;
endmodule
