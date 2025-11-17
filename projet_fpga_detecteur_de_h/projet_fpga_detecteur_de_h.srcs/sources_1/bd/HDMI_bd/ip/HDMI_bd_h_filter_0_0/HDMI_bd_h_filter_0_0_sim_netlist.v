// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Nov 17 15:19:22 2025
// Host        : pcetu-197 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/MATR058/Desktop/projet-fpga/projet_fpga_detecteur_de_h/projet_fpga_detecteur_de_h.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_h_filter_0_0/HDMI_bd_h_filter_0_0_sim_netlist.v
// Design      : HDMI_bd_h_filter_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "HDMI_bd_h_filter_0_0,h_filter,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "h_filter,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module HDMI_bd_h_filter_0_0
   (pixelClk,
    vid_pVSync,
    x_in,
    y_in,
    h_found_in,
    x_out,
    y_out,
    h_found_out);
  input pixelClk;
  input vid_pVSync;
  input [10:0]x_in;
  input [10:0]y_in;
  input h_found_in;
  output [10:0]x_out;
  output [10:0]y_out;
  output h_found_out;

  wire h_found_in;
  wire h_found_out;
  wire pixelClk;
  wire vid_pVSync;
  wire [10:0]x_in;
  wire [10:0]x_out;
  wire [10:0]y_in;
  wire [10:0]y_out;

  HDMI_bd_h_filter_0_0_h_filter U0
       (.h_found_in(h_found_in),
        .h_found_out(h_found_out),
        .pixelClk(pixelClk),
        .vid_pVSync(vid_pVSync),
        .x_in(x_in),
        .x_out(x_out),
        .y_in(y_in),
        .y_out(y_out));
endmodule

(* ORIG_REF_NAME = "h_filter" *) 
module HDMI_bd_h_filter_0_0_h_filter
   (x_out,
    y_out,
    h_found_out,
    h_found_in,
    vid_pVSync,
    x_in,
    y_in,
    pixelClk);
  output [10:0]x_out;
  output [10:0]y_out;
  output h_found_out;
  input h_found_in;
  input vid_pVSync;
  input [10:0]x_in;
  input [10:0]y_in;
  input pixelClk;

  wire fx;
  wire \fx[10]_i_2_n_0 ;
  wire h_found_f0_in;
  wire h_found_f_i_1_n_0;
  wire h_found_in;
  wire h_found_out;
  wire [3:0]idx;
  wire \idx[0]_i_1_n_0 ;
  wire \idx[1]_i_1_n_0 ;
  wire \idx[2]_i_1_n_0 ;
  wire \idx[3]_i_1_n_0 ;
  wire \idx[3]_i_2_n_0 ;
  wire \miss_count[4]_i_1_n_0 ;
  wire [4:0]miss_count_reg;
  wire p_0_in;
  wire [4:0]p_0_in__0;
  wire [10:0]p_1_in;
  wire [10:0]p_3_in;
  wire pixelClk;
  wire sum_x_f0_carry__0_i_1_n_0;
  wire sum_x_f0_carry__0_i_2_n_0;
  wire sum_x_f0_carry__0_i_3_n_0;
  wire sum_x_f0_carry__0_i_4_n_0;
  wire sum_x_f0_carry__0_i_5_n_0;
  wire sum_x_f0_carry__0_i_6_n_0;
  wire sum_x_f0_carry__0_i_7_n_0;
  wire sum_x_f0_carry__0_i_8_n_0;
  wire sum_x_f0_carry__0_n_0;
  wire sum_x_f0_carry__0_n_1;
  wire sum_x_f0_carry__0_n_2;
  wire sum_x_f0_carry__0_n_3;
  wire sum_x_f0_carry__0_n_4;
  wire sum_x_f0_carry__0_n_5;
  wire sum_x_f0_carry__0_n_6;
  wire sum_x_f0_carry__0_n_7;
  wire sum_x_f0_carry__1_i_1_n_0;
  wire sum_x_f0_carry__1_i_2_n_0;
  wire sum_x_f0_carry__1_i_3_n_0;
  wire sum_x_f0_carry__1_i_4_n_0;
  wire sum_x_f0_carry__1_i_5_n_0;
  wire sum_x_f0_carry__1_i_6_n_0;
  wire sum_x_f0_carry__1_i_7_n_0;
  wire sum_x_f0_carry__1_i_8_n_0;
  wire sum_x_f0_carry__1_n_0;
  wire sum_x_f0_carry__1_n_1;
  wire sum_x_f0_carry__1_n_2;
  wire sum_x_f0_carry__1_n_3;
  wire sum_x_f0_carry__1_n_4;
  wire sum_x_f0_carry__1_n_5;
  wire sum_x_f0_carry__1_n_6;
  wire sum_x_f0_carry__1_n_7;
  wire sum_x_f0_carry__2_i_1_n_0;
  wire sum_x_f0_carry__2_i_2_n_0;
  wire sum_x_f0_carry__2_i_3_n_0;
  wire sum_x_f0_carry__2_n_2;
  wire sum_x_f0_carry__2_n_3;
  wire sum_x_f0_carry__2_n_5;
  wire sum_x_f0_carry__2_n_6;
  wire sum_x_f0_carry__2_n_7;
  wire sum_x_f0_carry_i_1_n_0;
  wire sum_x_f0_carry_i_2_n_0;
  wire sum_x_f0_carry_i_3_n_0;
  wire sum_x_f0_carry_i_4_n_0;
  wire sum_x_f0_carry_i_5_n_0;
  wire sum_x_f0_carry_i_6_n_0;
  wire sum_x_f0_carry_i_7_n_0;
  wire sum_x_f0_carry_n_0;
  wire sum_x_f0_carry_n_1;
  wire sum_x_f0_carry_n_2;
  wire sum_x_f0_carry_n_3;
  wire sum_x_f0_carry_n_4;
  wire sum_x_f0_carry_n_5;
  wire sum_x_f0_carry_n_6;
  wire sum_x_f0_carry_n_7;
  wire [10:0]sum_x_f2;
  wire \sum_x_f_reg_n_0_[0] ;
  wire \sum_x_f_reg_n_0_[1] ;
  wire \sum_x_f_reg_n_0_[2] ;
  wire \sum_x_f_reg_n_0_[3] ;
  wire sum_y_f0_carry__0_i_1_n_0;
  wire sum_y_f0_carry__0_i_2_n_0;
  wire sum_y_f0_carry__0_i_3_n_0;
  wire sum_y_f0_carry__0_i_4_n_0;
  wire sum_y_f0_carry__0_i_5_n_0;
  wire sum_y_f0_carry__0_i_6_n_0;
  wire sum_y_f0_carry__0_i_7_n_0;
  wire sum_y_f0_carry__0_i_8_n_0;
  wire sum_y_f0_carry__0_n_0;
  wire sum_y_f0_carry__0_n_1;
  wire sum_y_f0_carry__0_n_2;
  wire sum_y_f0_carry__0_n_3;
  wire sum_y_f0_carry__0_n_4;
  wire sum_y_f0_carry__0_n_5;
  wire sum_y_f0_carry__0_n_6;
  wire sum_y_f0_carry__0_n_7;
  wire sum_y_f0_carry__1_i_1_n_0;
  wire sum_y_f0_carry__1_i_2_n_0;
  wire sum_y_f0_carry__1_i_3_n_0;
  wire sum_y_f0_carry__1_i_4_n_0;
  wire sum_y_f0_carry__1_i_5_n_0;
  wire sum_y_f0_carry__1_i_6_n_0;
  wire sum_y_f0_carry__1_i_7_n_0;
  wire sum_y_f0_carry__1_i_8_n_0;
  wire sum_y_f0_carry__1_n_0;
  wire sum_y_f0_carry__1_n_1;
  wire sum_y_f0_carry__1_n_2;
  wire sum_y_f0_carry__1_n_3;
  wire sum_y_f0_carry__1_n_4;
  wire sum_y_f0_carry__1_n_5;
  wire sum_y_f0_carry__1_n_6;
  wire sum_y_f0_carry__1_n_7;
  wire sum_y_f0_carry__2_i_1_n_0;
  wire sum_y_f0_carry__2_i_2_n_0;
  wire sum_y_f0_carry__2_i_3_n_0;
  wire sum_y_f0_carry__2_n_2;
  wire sum_y_f0_carry__2_n_3;
  wire sum_y_f0_carry__2_n_5;
  wire sum_y_f0_carry__2_n_6;
  wire sum_y_f0_carry__2_n_7;
  wire sum_y_f0_carry_i_1_n_0;
  wire sum_y_f0_carry_i_2_n_0;
  wire sum_y_f0_carry_i_3_n_0;
  wire sum_y_f0_carry_i_4_n_0;
  wire sum_y_f0_carry_i_5_n_0;
  wire sum_y_f0_carry_i_6_n_0;
  wire sum_y_f0_carry_i_7_n_0;
  wire sum_y_f0_carry_n_0;
  wire sum_y_f0_carry_n_1;
  wire sum_y_f0_carry_n_2;
  wire sum_y_f0_carry_n_3;
  wire sum_y_f0_carry_n_4;
  wire sum_y_f0_carry_n_5;
  wire sum_y_f0_carry_n_6;
  wire sum_y_f0_carry_n_7;
  wire [10:0]sum_y_f2;
  wire \sum_y_f_reg_n_0_[0] ;
  wire \sum_y_f_reg_n_0_[1] ;
  wire \sum_y_f_reg_n_0_[2] ;
  wire \sum_y_f_reg_n_0_[3] ;
  wire vid_pVSync;
  wire [10:0]x_in;
  wire [10:0]x_out;
  wire [10:0]y_in;
  wire [10:0]y_out;
  wire [3:2]NLW_sum_x_f0_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_sum_x_f0_carry__2_O_UNCONNECTED;
  wire [3:2]NLW_sum_y_f0_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_sum_y_f0_carry__2_O_UNCONNECTED;

  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_0_0
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[0]),
        .O(sum_x_f2[0]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  LUT2 #(
    .INIT(4'h8)) 
    buf_x_reg_0_15_0_0_i_1
       (.I0(h_found_in),
        .I1(vid_pVSync),
        .O(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_10_10
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[10]),
        .O(sum_x_f2[10]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_1_1
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[1]),
        .O(sum_x_f2[1]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_2_2
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[2]),
        .O(sum_x_f2[2]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_3_3
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[3]),
        .O(sum_x_f2[3]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_4_4
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[4]),
        .O(sum_x_f2[4]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_5_5
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[5]),
        .O(sum_x_f2[5]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_6_6
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[6]),
        .O(sum_x_f2[6]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_7_7
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[7]),
        .O(sum_x_f2[7]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_8_8
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[8]),
        .O(sum_x_f2[8]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_x_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_x_reg_0_15_9_9
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(x_in[9]),
        .O(sum_x_f2[9]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_0_0
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[0]),
        .O(sum_y_f2[0]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_10_10
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[10]),
        .O(sum_y_f2[10]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_1_1
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[1]),
        .O(sum_y_f2[1]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_2_2
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[2]),
        .O(sum_y_f2[2]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_3_3
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[3]),
        .O(sum_y_f2[3]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_4_4
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[4]),
        .O(sum_y_f2[4]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_5_5
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[5]),
        .O(sum_y_f2[5]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_6_6
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[6]),
        .O(sum_y_f2[6]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_7_7
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[7]),
        .O(sum_y_f2[7]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_8_8
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[8]),
        .O(sum_y_f2[8]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  (* RTL_RAM_BITS = "176" *) 
  (* RTL_RAM_NAME = "U0/buf_y_reg" *) 
  (* RTL_RAM_TYPE = "RAM_SP" *) 
  (* XILINX_LEGACY_PRIM = "RAM16X1S" *) 
  (* XILINX_TRANSFORM_PINMAP = "GND:A4" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM32X1S #(
    .INIT(32'h00000000)) 
    buf_y_reg_0_15_9_9
       (.A0(idx[0]),
        .A1(idx[1]),
        .A2(idx[2]),
        .A3(idx[3]),
        .A4(1'b0),
        .D(y_in[9]),
        .O(sum_y_f2[9]),
        .WCLK(pixelClk),
        .WE(p_0_in));
  LUT3 #(
    .INIT(8'h20)) 
    \fx[10]_i_1 
       (.I0(vid_pVSync),
        .I1(h_found_in),
        .I2(h_found_f0_in),
        .O(fx));
  LUT2 #(
    .INIT(4'h8)) 
    \fx[10]_i_2 
       (.I0(vid_pVSync),
        .I1(h_found_in),
        .O(\fx[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \fx[10]_i_3 
       (.I0(miss_count_reg[3]),
        .I1(miss_count_reg[2]),
        .I2(miss_count_reg[4]),
        .I3(miss_count_reg[0]),
        .I4(miss_count_reg[1]),
        .O(h_found_f0_in));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[0] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[0]),
        .Q(x_out[0]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[10] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[10]),
        .Q(x_out[10]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[1] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[1]),
        .Q(x_out[1]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[2] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[2]),
        .Q(x_out[2]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[3] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[3]),
        .Q(x_out[3]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[4] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[4]),
        .Q(x_out[4]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[5] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[5]),
        .Q(x_out[5]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[6] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[6]),
        .Q(x_out[6]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[7] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[7]),
        .Q(x_out[7]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[8] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[8]),
        .Q(x_out[8]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fx_reg[9] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_3_in[9]),
        .Q(x_out[9]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[0] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[0]),
        .Q(y_out[0]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[10] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[10]),
        .Q(y_out[10]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[1] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[1]),
        .Q(y_out[1]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[2] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[2]),
        .Q(y_out[2]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[3] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[3]),
        .Q(y_out[3]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[4] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[4]),
        .Q(y_out[4]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[5] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[5]),
        .Q(y_out[5]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[6] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[6]),
        .Q(y_out[6]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[7] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[7]),
        .Q(y_out[7]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[8] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[8]),
        .Q(y_out[8]),
        .R(fx));
  FDRE #(
    .INIT(1'b0)) 
    \fy_reg[9] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(p_1_in[9]),
        .Q(y_out[9]),
        .R(fx));
  LUT4 #(
    .INIT(16'hF4CC)) 
    h_found_f_i_1
       (.I0(h_found_f0_in),
        .I1(h_found_out),
        .I2(h_found_in),
        .I3(vid_pVSync),
        .O(h_found_f_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    h_found_f_reg
       (.C(pixelClk),
        .CE(1'b1),
        .D(h_found_f_i_1_n_0),
        .Q(h_found_out),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \idx[0]_i_1 
       (.I0(idx[0]),
        .O(\idx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \idx[1]_i_1 
       (.I0(idx[0]),
        .I1(idx[1]),
        .O(\idx[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \idx[2]_i_1 
       (.I0(idx[0]),
        .I1(idx[1]),
        .I2(idx[2]),
        .O(\idx[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \idx[3]_i_1 
       (.I0(h_found_in),
        .I1(vid_pVSync),
        .I2(idx[1]),
        .I3(idx[0]),
        .I4(idx[2]),
        .I5(idx[3]),
        .O(\idx[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \idx[3]_i_2 
       (.I0(idx[1]),
        .I1(idx[0]),
        .I2(idx[2]),
        .I3(idx[3]),
        .O(\idx[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \idx_reg[0] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(\idx[0]_i_1_n_0 ),
        .Q(idx[0]),
        .R(\idx[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \idx_reg[1] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(\idx[1]_i_1_n_0 ),
        .Q(idx[1]),
        .R(\idx[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \idx_reg[2] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(\idx[2]_i_1_n_0 ),
        .Q(idx[2]),
        .R(\idx[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \idx_reg[3] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(\idx[3]_i_2_n_0 ),
        .Q(idx[3]),
        .R(\idx[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \miss_count[0]_i_1 
       (.I0(miss_count_reg[0]),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \miss_count[1]_i_1 
       (.I0(miss_count_reg[0]),
        .I1(miss_count_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \miss_count[2]_i_1 
       (.I0(miss_count_reg[0]),
        .I1(miss_count_reg[1]),
        .I2(miss_count_reg[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \miss_count[3]_i_1 
       (.I0(miss_count_reg[1]),
        .I1(miss_count_reg[0]),
        .I2(miss_count_reg[2]),
        .I3(miss_count_reg[3]),
        .O(p_0_in__0[3]));
  LUT2 #(
    .INIT(4'h2)) 
    \miss_count[4]_i_1 
       (.I0(vid_pVSync),
        .I1(miss_count_reg[4]),
        .O(\miss_count[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \miss_count[4]_i_2 
       (.I0(miss_count_reg[2]),
        .I1(miss_count_reg[0]),
        .I2(miss_count_reg[1]),
        .I3(miss_count_reg[3]),
        .O(p_0_in__0[4]));
  FDRE #(
    .INIT(1'b0)) 
    \miss_count_reg[0] 
       (.C(pixelClk),
        .CE(\miss_count[4]_i_1_n_0 ),
        .D(p_0_in__0[0]),
        .Q(miss_count_reg[0]),
        .R(\fx[10]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \miss_count_reg[1] 
       (.C(pixelClk),
        .CE(\miss_count[4]_i_1_n_0 ),
        .D(p_0_in__0[1]),
        .Q(miss_count_reg[1]),
        .R(\fx[10]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \miss_count_reg[2] 
       (.C(pixelClk),
        .CE(\miss_count[4]_i_1_n_0 ),
        .D(p_0_in__0[2]),
        .Q(miss_count_reg[2]),
        .R(\fx[10]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \miss_count_reg[3] 
       (.C(pixelClk),
        .CE(\miss_count[4]_i_1_n_0 ),
        .D(p_0_in__0[3]),
        .Q(miss_count_reg[3]),
        .R(\fx[10]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \miss_count_reg[4] 
       (.C(pixelClk),
        .CE(\miss_count[4]_i_1_n_0 ),
        .D(p_0_in__0[4]),
        .Q(miss_count_reg[4]),
        .R(\fx[10]_i_2_n_0 ));
  CARRY4 sum_x_f0_carry
       (.CI(1'b0),
        .CO({sum_x_f0_carry_n_0,sum_x_f0_carry_n_1,sum_x_f0_carry_n_2,sum_x_f0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({sum_x_f0_carry_i_1_n_0,sum_x_f0_carry_i_2_n_0,sum_x_f0_carry_i_3_n_0,x_in[0]}),
        .O({sum_x_f0_carry_n_4,sum_x_f0_carry_n_5,sum_x_f0_carry_n_6,sum_x_f0_carry_n_7}),
        .S({sum_x_f0_carry_i_4_n_0,sum_x_f0_carry_i_5_n_0,sum_x_f0_carry_i_6_n_0,sum_x_f0_carry_i_7_n_0}));
  CARRY4 sum_x_f0_carry__0
       (.CI(sum_x_f0_carry_n_0),
        .CO({sum_x_f0_carry__0_n_0,sum_x_f0_carry__0_n_1,sum_x_f0_carry__0_n_2,sum_x_f0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({sum_x_f0_carry__0_i_1_n_0,sum_x_f0_carry__0_i_2_n_0,sum_x_f0_carry__0_i_3_n_0,sum_x_f0_carry__0_i_4_n_0}),
        .O({sum_x_f0_carry__0_n_4,sum_x_f0_carry__0_n_5,sum_x_f0_carry__0_n_6,sum_x_f0_carry__0_n_7}),
        .S({sum_x_f0_carry__0_i_5_n_0,sum_x_f0_carry__0_i_6_n_0,sum_x_f0_carry__0_i_7_n_0,sum_x_f0_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__0_i_1
       (.I0(sum_x_f2[6]),
        .I1(p_3_in[2]),
        .I2(x_in[6]),
        .O(sum_x_f0_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__0_i_2
       (.I0(sum_x_f2[5]),
        .I1(p_3_in[1]),
        .I2(x_in[5]),
        .O(sum_x_f0_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__0_i_3
       (.I0(sum_x_f2[4]),
        .I1(p_3_in[0]),
        .I2(x_in[4]),
        .O(sum_x_f0_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__0_i_4
       (.I0(sum_x_f2[3]),
        .I1(\sum_x_f_reg_n_0_[3] ),
        .I2(x_in[3]),
        .O(sum_x_f0_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__0_i_5
       (.I0(sum_x_f2[7]),
        .I1(p_3_in[3]),
        .I2(x_in[7]),
        .I3(sum_x_f0_carry__0_i_1_n_0),
        .O(sum_x_f0_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__0_i_6
       (.I0(sum_x_f2[6]),
        .I1(p_3_in[2]),
        .I2(x_in[6]),
        .I3(sum_x_f0_carry__0_i_2_n_0),
        .O(sum_x_f0_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__0_i_7
       (.I0(sum_x_f2[5]),
        .I1(p_3_in[1]),
        .I2(x_in[5]),
        .I3(sum_x_f0_carry__0_i_3_n_0),
        .O(sum_x_f0_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__0_i_8
       (.I0(sum_x_f2[4]),
        .I1(p_3_in[0]),
        .I2(x_in[4]),
        .I3(sum_x_f0_carry__0_i_4_n_0),
        .O(sum_x_f0_carry__0_i_8_n_0));
  CARRY4 sum_x_f0_carry__1
       (.CI(sum_x_f0_carry__0_n_0),
        .CO({sum_x_f0_carry__1_n_0,sum_x_f0_carry__1_n_1,sum_x_f0_carry__1_n_2,sum_x_f0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({sum_x_f0_carry__1_i_1_n_0,sum_x_f0_carry__1_i_2_n_0,sum_x_f0_carry__1_i_3_n_0,sum_x_f0_carry__1_i_4_n_0}),
        .O({sum_x_f0_carry__1_n_4,sum_x_f0_carry__1_n_5,sum_x_f0_carry__1_n_6,sum_x_f0_carry__1_n_7}),
        .S({sum_x_f0_carry__1_i_5_n_0,sum_x_f0_carry__1_i_6_n_0,sum_x_f0_carry__1_i_7_n_0,sum_x_f0_carry__1_i_8_n_0}));
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__1_i_1
       (.I0(sum_x_f2[10]),
        .I1(p_3_in[6]),
        .I2(x_in[10]),
        .O(sum_x_f0_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__1_i_2
       (.I0(sum_x_f2[9]),
        .I1(p_3_in[5]),
        .I2(x_in[9]),
        .O(sum_x_f0_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__1_i_3
       (.I0(sum_x_f2[8]),
        .I1(p_3_in[4]),
        .I2(x_in[8]),
        .O(sum_x_f0_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry__1_i_4
       (.I0(sum_x_f2[7]),
        .I1(p_3_in[3]),
        .I2(x_in[7]),
        .O(sum_x_f0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h8E71)) 
    sum_x_f0_carry__1_i_5
       (.I0(x_in[10]),
        .I1(p_3_in[6]),
        .I2(sum_x_f2[10]),
        .I3(p_3_in[7]),
        .O(sum_x_f0_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__1_i_6
       (.I0(sum_x_f0_carry__1_i_2_n_0),
        .I1(sum_x_f2[10]),
        .I2(p_3_in[6]),
        .I3(x_in[10]),
        .O(sum_x_f0_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__1_i_7
       (.I0(sum_x_f2[9]),
        .I1(p_3_in[5]),
        .I2(x_in[9]),
        .I3(sum_x_f0_carry__1_i_3_n_0),
        .O(sum_x_f0_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry__1_i_8
       (.I0(sum_x_f2[8]),
        .I1(p_3_in[4]),
        .I2(x_in[8]),
        .I3(sum_x_f0_carry__1_i_4_n_0),
        .O(sum_x_f0_carry__1_i_8_n_0));
  CARRY4 sum_x_f0_carry__2
       (.CI(sum_x_f0_carry__1_n_0),
        .CO({NLW_sum_x_f0_carry__2_CO_UNCONNECTED[3:2],sum_x_f0_carry__2_n_2,sum_x_f0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_3_in[8:7]}),
        .O({NLW_sum_x_f0_carry__2_O_UNCONNECTED[3],sum_x_f0_carry__2_n_5,sum_x_f0_carry__2_n_6,sum_x_f0_carry__2_n_7}),
        .S({1'b0,sum_x_f0_carry__2_i_1_n_0,sum_x_f0_carry__2_i_2_n_0,sum_x_f0_carry__2_i_3_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    sum_x_f0_carry__2_i_1
       (.I0(p_3_in[9]),
        .I1(p_3_in[10]),
        .O(sum_x_f0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_x_f0_carry__2_i_2
       (.I0(p_3_in[8]),
        .I1(p_3_in[9]),
        .O(sum_x_f0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_x_f0_carry__2_i_3
       (.I0(p_3_in[7]),
        .I1(p_3_in[8]),
        .O(sum_x_f0_carry__2_i_3_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry_i_1
       (.I0(sum_x_f2[2]),
        .I1(\sum_x_f_reg_n_0_[2] ),
        .I2(x_in[2]),
        .O(sum_x_f0_carry_i_1_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_x_f0_carry_i_2
       (.I0(sum_x_f2[1]),
        .I1(\sum_x_f_reg_n_0_[1] ),
        .I2(x_in[1]),
        .O(sum_x_f0_carry_i_2_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT2 #(
    .INIT(4'hB)) 
    sum_x_f0_carry_i_3
       (.I0(\sum_x_f_reg_n_0_[0] ),
        .I1(sum_x_f2[0]),
        .O(sum_x_f0_carry_i_3_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry_i_4
       (.I0(sum_x_f2[3]),
        .I1(\sum_x_f_reg_n_0_[3] ),
        .I2(x_in[3]),
        .I3(sum_x_f0_carry_i_1_n_0),
        .O(sum_x_f0_carry_i_4_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry_i_5
       (.I0(sum_x_f2[2]),
        .I1(\sum_x_f_reg_n_0_[2] ),
        .I2(x_in[2]),
        .I3(sum_x_f0_carry_i_2_n_0),
        .O(sum_x_f0_carry_i_5_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_x_f0_carry_i_6
       (.I0(sum_x_f2[1]),
        .I1(\sum_x_f_reg_n_0_[1] ),
        .I2(x_in[1]),
        .I3(sum_x_f0_carry_i_3_n_0),
        .O(sum_x_f0_carry_i_6_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'h96)) 
    sum_x_f0_carry_i_7
       (.I0(\sum_x_f_reg_n_0_[0] ),
        .I1(sum_x_f2[0]),
        .I2(x_in[0]),
        .O(sum_x_f0_carry_i_7_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[0] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry_n_7),
        .Q(\sum_x_f_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[10] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__1_n_5),
        .Q(p_3_in[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[11] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__1_n_4),
        .Q(p_3_in[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[12] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__2_n_7),
        .Q(p_3_in[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[13] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__2_n_6),
        .Q(p_3_in[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[14] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__2_n_5),
        .Q(p_3_in[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[1] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry_n_6),
        .Q(\sum_x_f_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[2] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry_n_5),
        .Q(\sum_x_f_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[3] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry_n_4),
        .Q(\sum_x_f_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[4] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__0_n_7),
        .Q(p_3_in[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[5] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__0_n_6),
        .Q(p_3_in[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[6] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__0_n_5),
        .Q(p_3_in[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[7] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__0_n_4),
        .Q(p_3_in[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[8] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__1_n_7),
        .Q(p_3_in[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_x_f_reg[9] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_x_f0_carry__1_n_6),
        .Q(p_3_in[5]),
        .R(1'b0));
  CARRY4 sum_y_f0_carry
       (.CI(1'b0),
        .CO({sum_y_f0_carry_n_0,sum_y_f0_carry_n_1,sum_y_f0_carry_n_2,sum_y_f0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({sum_y_f0_carry_i_1_n_0,sum_y_f0_carry_i_2_n_0,sum_y_f0_carry_i_3_n_0,y_in[0]}),
        .O({sum_y_f0_carry_n_4,sum_y_f0_carry_n_5,sum_y_f0_carry_n_6,sum_y_f0_carry_n_7}),
        .S({sum_y_f0_carry_i_4_n_0,sum_y_f0_carry_i_5_n_0,sum_y_f0_carry_i_6_n_0,sum_y_f0_carry_i_7_n_0}));
  CARRY4 sum_y_f0_carry__0
       (.CI(sum_y_f0_carry_n_0),
        .CO({sum_y_f0_carry__0_n_0,sum_y_f0_carry__0_n_1,sum_y_f0_carry__0_n_2,sum_y_f0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({sum_y_f0_carry__0_i_1_n_0,sum_y_f0_carry__0_i_2_n_0,sum_y_f0_carry__0_i_3_n_0,sum_y_f0_carry__0_i_4_n_0}),
        .O({sum_y_f0_carry__0_n_4,sum_y_f0_carry__0_n_5,sum_y_f0_carry__0_n_6,sum_y_f0_carry__0_n_7}),
        .S({sum_y_f0_carry__0_i_5_n_0,sum_y_f0_carry__0_i_6_n_0,sum_y_f0_carry__0_i_7_n_0,sum_y_f0_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__0_i_1
       (.I0(sum_y_f2[6]),
        .I1(p_1_in[2]),
        .I2(y_in[6]),
        .O(sum_y_f0_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__0_i_2
       (.I0(sum_y_f2[5]),
        .I1(p_1_in[1]),
        .I2(y_in[5]),
        .O(sum_y_f0_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__0_i_3
       (.I0(sum_y_f2[4]),
        .I1(p_1_in[0]),
        .I2(y_in[4]),
        .O(sum_y_f0_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__0_i_4
       (.I0(sum_y_f2[3]),
        .I1(\sum_y_f_reg_n_0_[3] ),
        .I2(y_in[3]),
        .O(sum_y_f0_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__0_i_5
       (.I0(sum_y_f2[7]),
        .I1(p_1_in[3]),
        .I2(y_in[7]),
        .I3(sum_y_f0_carry__0_i_1_n_0),
        .O(sum_y_f0_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__0_i_6
       (.I0(sum_y_f2[6]),
        .I1(p_1_in[2]),
        .I2(y_in[6]),
        .I3(sum_y_f0_carry__0_i_2_n_0),
        .O(sum_y_f0_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__0_i_7
       (.I0(sum_y_f2[5]),
        .I1(p_1_in[1]),
        .I2(y_in[5]),
        .I3(sum_y_f0_carry__0_i_3_n_0),
        .O(sum_y_f0_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__0_i_8
       (.I0(sum_y_f2[4]),
        .I1(p_1_in[0]),
        .I2(y_in[4]),
        .I3(sum_y_f0_carry__0_i_4_n_0),
        .O(sum_y_f0_carry__0_i_8_n_0));
  CARRY4 sum_y_f0_carry__1
       (.CI(sum_y_f0_carry__0_n_0),
        .CO({sum_y_f0_carry__1_n_0,sum_y_f0_carry__1_n_1,sum_y_f0_carry__1_n_2,sum_y_f0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({sum_y_f0_carry__1_i_1_n_0,sum_y_f0_carry__1_i_2_n_0,sum_y_f0_carry__1_i_3_n_0,sum_y_f0_carry__1_i_4_n_0}),
        .O({sum_y_f0_carry__1_n_4,sum_y_f0_carry__1_n_5,sum_y_f0_carry__1_n_6,sum_y_f0_carry__1_n_7}),
        .S({sum_y_f0_carry__1_i_5_n_0,sum_y_f0_carry__1_i_6_n_0,sum_y_f0_carry__1_i_7_n_0,sum_y_f0_carry__1_i_8_n_0}));
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__1_i_1
       (.I0(sum_y_f2[10]),
        .I1(p_1_in[6]),
        .I2(y_in[10]),
        .O(sum_y_f0_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__1_i_2
       (.I0(sum_y_f2[9]),
        .I1(p_1_in[5]),
        .I2(y_in[9]),
        .O(sum_y_f0_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__1_i_3
       (.I0(sum_y_f2[8]),
        .I1(p_1_in[4]),
        .I2(y_in[8]),
        .O(sum_y_f0_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry__1_i_4
       (.I0(sum_y_f2[7]),
        .I1(p_1_in[3]),
        .I2(y_in[7]),
        .O(sum_y_f0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h8E71)) 
    sum_y_f0_carry__1_i_5
       (.I0(y_in[10]),
        .I1(p_1_in[6]),
        .I2(sum_y_f2[10]),
        .I3(p_1_in[7]),
        .O(sum_y_f0_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__1_i_6
       (.I0(sum_y_f0_carry__1_i_2_n_0),
        .I1(sum_y_f2[10]),
        .I2(p_1_in[6]),
        .I3(y_in[10]),
        .O(sum_y_f0_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__1_i_7
       (.I0(sum_y_f2[9]),
        .I1(p_1_in[5]),
        .I2(y_in[9]),
        .I3(sum_y_f0_carry__1_i_3_n_0),
        .O(sum_y_f0_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry__1_i_8
       (.I0(sum_y_f2[8]),
        .I1(p_1_in[4]),
        .I2(y_in[8]),
        .I3(sum_y_f0_carry__1_i_4_n_0),
        .O(sum_y_f0_carry__1_i_8_n_0));
  CARRY4 sum_y_f0_carry__2
       (.CI(sum_y_f0_carry__1_n_0),
        .CO({NLW_sum_y_f0_carry__2_CO_UNCONNECTED[3:2],sum_y_f0_carry__2_n_2,sum_y_f0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_1_in[8:7]}),
        .O({NLW_sum_y_f0_carry__2_O_UNCONNECTED[3],sum_y_f0_carry__2_n_5,sum_y_f0_carry__2_n_6,sum_y_f0_carry__2_n_7}),
        .S({1'b0,sum_y_f0_carry__2_i_1_n_0,sum_y_f0_carry__2_i_2_n_0,sum_y_f0_carry__2_i_3_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    sum_y_f0_carry__2_i_1
       (.I0(p_1_in[9]),
        .I1(p_1_in[10]),
        .O(sum_y_f0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_y_f0_carry__2_i_2
       (.I0(p_1_in[8]),
        .I1(p_1_in[9]),
        .O(sum_y_f0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_y_f0_carry__2_i_3
       (.I0(p_1_in[7]),
        .I1(p_1_in[8]),
        .O(sum_y_f0_carry__2_i_3_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry_i_1
       (.I0(sum_y_f2[2]),
        .I1(\sum_y_f_reg_n_0_[2] ),
        .I2(y_in[2]),
        .O(sum_y_f0_carry_i_1_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'hD4)) 
    sum_y_f0_carry_i_2
       (.I0(sum_y_f2[1]),
        .I1(\sum_y_f_reg_n_0_[1] ),
        .I2(y_in[1]),
        .O(sum_y_f0_carry_i_2_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT2 #(
    .INIT(4'hB)) 
    sum_y_f0_carry_i_3
       (.I0(\sum_y_f_reg_n_0_[0] ),
        .I1(sum_y_f2[0]),
        .O(sum_y_f0_carry_i_3_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry_i_4
       (.I0(sum_y_f2[3]),
        .I1(\sum_y_f_reg_n_0_[3] ),
        .I2(y_in[3]),
        .I3(sum_y_f0_carry_i_1_n_0),
        .O(sum_y_f0_carry_i_4_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry_i_5
       (.I0(sum_y_f2[2]),
        .I1(\sum_y_f_reg_n_0_[2] ),
        .I2(y_in[2]),
        .I3(sum_y_f0_carry_i_2_n_0),
        .O(sum_y_f0_carry_i_5_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    sum_y_f0_carry_i_6
       (.I0(sum_y_f2[1]),
        .I1(\sum_y_f_reg_n_0_[1] ),
        .I2(y_in[1]),
        .I3(sum_y_f0_carry_i_3_n_0),
        .O(sum_y_f0_carry_i_6_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'h96)) 
    sum_y_f0_carry_i_7
       (.I0(\sum_y_f_reg_n_0_[0] ),
        .I1(sum_y_f2[0]),
        .I2(y_in[0]),
        .O(sum_y_f0_carry_i_7_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[0] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry_n_7),
        .Q(\sum_y_f_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[10] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__1_n_5),
        .Q(p_1_in[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[11] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__1_n_4),
        .Q(p_1_in[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[12] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__2_n_7),
        .Q(p_1_in[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[13] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__2_n_6),
        .Q(p_1_in[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[14] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__2_n_5),
        .Q(p_1_in[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[1] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry_n_6),
        .Q(\sum_y_f_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[2] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry_n_5),
        .Q(\sum_y_f_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[3] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry_n_4),
        .Q(\sum_y_f_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[4] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__0_n_7),
        .Q(p_1_in[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[5] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__0_n_6),
        .Q(p_1_in[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[6] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__0_n_5),
        .Q(p_1_in[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[7] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__0_n_4),
        .Q(p_1_in[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[8] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__1_n_7),
        .Q(p_1_in[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \sum_y_f_reg[9] 
       (.C(pixelClk),
        .CE(\fx[10]_i_2_n_0 ),
        .D(sum_y_f0_carry__1_n_6),
        .Q(p_1_in[5]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
