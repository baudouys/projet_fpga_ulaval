// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Nov 17 14:42:00 2025
// Host        : pcetu-197 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/MATR058/Desktop/ZYBO_HDMI_MGA_2018_2/project_1/project_1.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_module_marqueur_de_H_0_0/HDMI_bd_module_marqueur_de_H_0_0_sim_netlist.v
// Design      : HDMI_bd_module_marqueur_de_H_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "HDMI_bd_module_marqueur_de_H_0_0,module_marqueur_de_H,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "module_marqueur_de_H,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module HDMI_bd_module_marqueur_de_H_0_0
   (h_found,
    position_x,
    position_y,
    Data_in,
    Data_out,
    vid_pVSync,
    vid_pHSync,
    vid_pVDE,
    clk);
  input h_found;
  input [10:0]position_x;
  input [10:0]position_y;
  input [23:0]Data_in;
  output [23:0]Data_out;
  input vid_pVSync;
  input vid_pHSync;
  input vid_pVDE;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN HDMI_bd_dvi2rgb_0_0_PixelClk, INSERT_VIP 0" *) input clk;

  wire [23:0]Data_in;
  wire [23:0]Data_out;
  wire clk;
  wire h_found;
  wire [10:0]position_x;
  wire [10:0]position_y;
  wire vid_pHSync;
  wire vid_pVDE;
  wire vid_pVSync;

  HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H U0
       (.Data_in(Data_in),
        .Data_out(Data_out),
        .clk(clk),
        .h_found(h_found),
        .position_x(position_x),
        .position_y(position_y),
        .vid_pHSync(vid_pHSync),
        .vid_pVDE(vid_pVDE),
        .vid_pVSync(vid_pVSync));
endmodule

(* ORIG_REF_NAME = "module_marqueur_de_H" *) 
module HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H
   (Data_out,
    h_found,
    position_x,
    clk,
    position_y,
    Data_in,
    vid_pVDE,
    vid_pVSync,
    vid_pHSync);
  output [23:0]Data_out;
  input h_found;
  input [10:0]position_x;
  input clk;
  input [10:0]position_y;
  input [23:0]Data_in;
  input vid_pVDE;
  input vid_pVSync;
  input vid_pHSync;

  wire [23:0]Data_in;
  wire [23:0]Data_out;
  wire Data_out0;
  wire clk;
  wire draw_red;
  wire draw_red10_in;
  wire draw_red1_carry__0_i_1_n_0;
  wire draw_red1_carry__0_i_2_n_0;
  wire draw_red1_carry__0_i_3_n_0;
  wire draw_red1_carry__0_i_4_n_0;
  wire draw_red1_carry__0_i_5_n_0;
  wire draw_red1_carry__0_i_6_n_0;
  wire draw_red1_carry__0_n_3;
  wire draw_red1_carry_i_10_n_0;
  wire draw_red1_carry_i_1_n_0;
  wire draw_red1_carry_i_2_n_0;
  wire draw_red1_carry_i_3_n_0;
  wire draw_red1_carry_i_4_n_0;
  wire draw_red1_carry_i_5_n_0;
  wire draw_red1_carry_i_6_n_0;
  wire draw_red1_carry_i_7_n_0;
  wire draw_red1_carry_i_8_n_0;
  wire draw_red1_carry_i_9_n_0;
  wire draw_red1_carry_n_0;
  wire draw_red1_carry_n_1;
  wire draw_red1_carry_n_2;
  wire draw_red1_carry_n_3;
  wire draw_red2;
  wire draw_red2_carry__0_i_1_n_0;
  wire draw_red2_carry__0_i_2_n_0;
  wire draw_red2_carry__0_i_3_n_0;
  wire draw_red2_carry__0_i_4_n_0;
  wire draw_red2_carry__0_i_5_n_0;
  wire draw_red2_carry__0_i_6_n_0;
  wire draw_red2_carry__0_n_3;
  wire draw_red2_carry_i_10_n_0;
  wire draw_red2_carry_i_1_n_0;
  wire draw_red2_carry_i_2_n_0;
  wire draw_red2_carry_i_3_n_0;
  wire draw_red2_carry_i_4_n_0;
  wire draw_red2_carry_i_5_n_0;
  wire draw_red2_carry_i_6_n_0;
  wire draw_red2_carry_i_7_n_0;
  wire draw_red2_carry_i_8_n_0;
  wire draw_red2_carry_i_9_n_0;
  wire draw_red2_carry_n_0;
  wire draw_red2_carry_n_1;
  wire draw_red2_carry_n_2;
  wire draw_red2_carry_n_3;
  wire draw_red3;
  wire draw_red31_in;
  wire draw_red3__5_carry__0_i_1_n_0;
  wire draw_red3__5_carry__0_i_2_n_0;
  wire draw_red3__5_carry__0_i_3_n_0;
  wire draw_red3__5_carry__0_i_4_n_0;
  wire draw_red3__5_carry__0_i_5_n_0;
  wire draw_red3__5_carry__0_i_6_n_0;
  wire draw_red3__5_carry__0_n_3;
  wire draw_red3__5_carry_i_10_n_0;
  wire draw_red3__5_carry_i_1_n_0;
  wire draw_red3__5_carry_i_2_n_0;
  wire draw_red3__5_carry_i_3_n_0;
  wire draw_red3__5_carry_i_4_n_0;
  wire draw_red3__5_carry_i_5_n_0;
  wire draw_red3__5_carry_i_6_n_0;
  wire draw_red3__5_carry_i_7_n_0;
  wire draw_red3__5_carry_i_8_n_0;
  wire draw_red3__5_carry_i_9_n_0;
  wire draw_red3__5_carry_n_0;
  wire draw_red3__5_carry_n_1;
  wire draw_red3__5_carry_n_2;
  wire draw_red3__5_carry_n_3;
  wire draw_red3_carry__0_i_1_n_0;
  wire draw_red3_carry__0_i_2_n_0;
  wire draw_red3_carry__0_i_3_n_0;
  wire draw_red3_carry__0_i_4_n_0;
  wire draw_red3_carry__0_i_5_n_0;
  wire draw_red3_carry__0_i_6_n_0;
  wire draw_red3_carry__0_n_3;
  wire draw_red3_carry_i_10_n_0;
  wire draw_red3_carry_i_1_n_0;
  wire draw_red3_carry_i_2_n_0;
  wire draw_red3_carry_i_3_n_0;
  wire draw_red3_carry_i_4_n_0;
  wire draw_red3_carry_i_5_n_0;
  wire draw_red3_carry_i_6_n_0;
  wire draw_red3_carry_i_7_n_0;
  wire draw_red3_carry_i_8_n_0;
  wire draw_red3_carry_i_9_n_0;
  wire draw_red3_carry_n_0;
  wire draw_red3_carry_n_1;
  wire draw_red3_carry_n_2;
  wire draw_red3_carry_n_3;
  wire draw_red_i_1_n_0;
  wire h_found;
  wire [10:1]p_0_in;
  wire [10:1]p_0_in__0;
  wire [10:0]pos_x_int;
  wire [10:0]pos_y_int;
  wire [10:0]position_x;
  wire [10:0]position_y;
  wire vid_pHSync;
  wire vid_pVDE;
  wire vid_pVSync;
  wire \x_count[0]_i_1_n_0 ;
  wire \x_count[10]_i_1_n_0 ;
  wire \x_count[10]_i_3_n_0 ;
  wire [10:0]x_count_reg;
  wire \y_count[0]_i_1_n_0 ;
  wire \y_count[10]_i_2_n_0 ;
  wire [10:0]y_count_reg;
  wire [3:0]NLW_draw_red1_carry_O_UNCONNECTED;
  wire [3:2]NLW_draw_red1_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_draw_red1_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_draw_red2_carry_O_UNCONNECTED;
  wire [3:2]NLW_draw_red2_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_draw_red2_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_draw_red3__5_carry_O_UNCONNECTED;
  wire [3:2]NLW_draw_red3__5_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_draw_red3__5_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_draw_red3_carry_O_UNCONNECTED;
  wire [3:2]NLW_draw_red3_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_draw_red3_carry__0_O_UNCONNECTED;

  LUT2 #(
    .INIT(4'h8)) 
    \Data_out[23]_i_1 
       (.I0(draw_red),
        .I1(vid_pVDE),
        .O(Data_out0));
  FDRE \Data_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[0]),
        .Q(Data_out[0]),
        .R(Data_out0));
  FDRE \Data_out_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[10]),
        .Q(Data_out[10]),
        .R(Data_out0));
  FDRE \Data_out_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[11]),
        .Q(Data_out[11]),
        .R(Data_out0));
  FDRE \Data_out_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[12]),
        .Q(Data_out[12]),
        .R(Data_out0));
  FDRE \Data_out_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[13]),
        .Q(Data_out[13]),
        .R(Data_out0));
  FDRE \Data_out_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[14]),
        .Q(Data_out[14]),
        .R(Data_out0));
  FDRE \Data_out_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[15]),
        .Q(Data_out[15]),
        .R(Data_out0));
  FDSE \Data_out_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[16]),
        .Q(Data_out[16]),
        .S(Data_out0));
  FDSE \Data_out_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[17]),
        .Q(Data_out[17]),
        .S(Data_out0));
  FDSE \Data_out_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[18]),
        .Q(Data_out[18]),
        .S(Data_out0));
  FDSE \Data_out_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[19]),
        .Q(Data_out[19]),
        .S(Data_out0));
  FDRE \Data_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[1]),
        .Q(Data_out[1]),
        .R(Data_out0));
  FDSE \Data_out_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[20]),
        .Q(Data_out[20]),
        .S(Data_out0));
  FDSE \Data_out_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[21]),
        .Q(Data_out[21]),
        .S(Data_out0));
  FDSE \Data_out_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[22]),
        .Q(Data_out[22]),
        .S(Data_out0));
  FDSE \Data_out_reg[23] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[23]),
        .Q(Data_out[23]),
        .S(Data_out0));
  FDRE \Data_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[2]),
        .Q(Data_out[2]),
        .R(Data_out0));
  FDRE \Data_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[3]),
        .Q(Data_out[3]),
        .R(Data_out0));
  FDRE \Data_out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[4]),
        .Q(Data_out[4]),
        .R(Data_out0));
  FDRE \Data_out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[5]),
        .Q(Data_out[5]),
        .R(Data_out0));
  FDRE \Data_out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[6]),
        .Q(Data_out[6]),
        .R(Data_out0));
  FDRE \Data_out_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[7]),
        .Q(Data_out[7]),
        .R(Data_out0));
  FDRE \Data_out_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[8]),
        .Q(Data_out[8]),
        .R(Data_out0));
  FDRE \Data_out_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(Data_in[9]),
        .Q(Data_out[9]),
        .R(Data_out0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red1_carry
       (.CI(1'b0),
        .CO({draw_red1_carry_n_0,draw_red1_carry_n_1,draw_red1_carry_n_2,draw_red1_carry_n_3}),
        .CYINIT(1'b1),
        .DI({draw_red1_carry_i_1_n_0,draw_red1_carry_i_2_n_0,draw_red1_carry_i_3_n_0,draw_red1_carry_i_4_n_0}),
        .O(NLW_draw_red1_carry_O_UNCONNECTED[3:0]),
        .S({draw_red1_carry_i_5_n_0,draw_red1_carry_i_6_n_0,draw_red1_carry_i_7_n_0,draw_red1_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red1_carry__0
       (.CI(draw_red1_carry_n_0),
        .CO({NLW_draw_red1_carry__0_CO_UNCONNECTED[3:2],draw_red10_in,draw_red1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,draw_red1_carry__0_i_1_n_0,draw_red1_carry__0_i_2_n_0}),
        .O(NLW_draw_red1_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,draw_red1_carry__0_i_3_n_0,draw_red1_carry__0_i_4_n_0}));
  LUT5 #(
    .INIT(32'h75551000)) 
    draw_red1_carry__0_i_1
       (.I0(y_count_reg[10]),
        .I1(draw_red1_carry__0_i_5_n_0),
        .I2(pos_y_int[9]),
        .I3(draw_red1_carry_i_9_n_0),
        .I4(pos_y_int[10]),
        .O(draw_red1_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000AA6AA028FA7E)) 
    draw_red1_carry__0_i_2
       (.I0(pos_y_int[9]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[8]),
        .I3(draw_red1_carry__0_i_6_n_0),
        .I4(y_count_reg[9]),
        .I5(y_count_reg[8]),
        .O(draw_red1_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAA6A5515)) 
    draw_red1_carry__0_i_3
       (.I0(pos_y_int[10]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[9]),
        .I3(draw_red1_carry__0_i_5_n_0),
        .I4(y_count_reg[10]),
        .O(draw_red1_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'hA02850140A420581)) 
    draw_red1_carry__0_i_4
       (.I0(pos_y_int[9]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[8]),
        .I3(draw_red1_carry__0_i_6_n_0),
        .I4(y_count_reg[9]),
        .I5(y_count_reg[8]),
        .O(draw_red1_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    draw_red1_carry__0_i_5
       (.I0(pos_y_int[7]),
        .I1(pos_y_int[5]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[4]),
        .I4(pos_y_int[6]),
        .I5(pos_y_int[8]),
        .O(draw_red1_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    draw_red1_carry__0_i_6
       (.I0(pos_y_int[6]),
        .I1(pos_y_int[4]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[5]),
        .I4(pos_y_int[7]),
        .O(draw_red1_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h0000AA6AA028FA7E)) 
    draw_red1_carry_i_1
       (.I0(pos_y_int[7]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[6]),
        .I3(draw_red1_carry_i_10_n_0),
        .I4(y_count_reg[7]),
        .I5(y_count_reg[6]),
        .O(draw_red1_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    draw_red1_carry_i_10
       (.I0(pos_y_int[4]),
        .I1(pos_y_int[3]),
        .I2(pos_y_int[5]),
        .O(draw_red1_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h00006AAA28A07EFA)) 
    draw_red1_carry_i_2
       (.I0(pos_y_int[5]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[4]),
        .I3(pos_y_int[3]),
        .I4(y_count_reg[5]),
        .I5(y_count_reg[4]),
        .O(draw_red1_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000556A402AD57F)) 
    draw_red1_carry_i_3
       (.I0(pos_y_int[3]),
        .I1(pos_y_int[1]),
        .I2(pos_y_int[0]),
        .I3(pos_y_int[2]),
        .I4(y_count_reg[3]),
        .I5(y_count_reg[2]),
        .O(draw_red1_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h0627)) 
    draw_red1_carry_i_4
       (.I0(pos_y_int[1]),
        .I1(pos_y_int[0]),
        .I2(y_count_reg[1]),
        .I3(y_count_reg[0]),
        .O(draw_red1_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hA02850140A420581)) 
    draw_red1_carry_i_5
       (.I0(pos_y_int[7]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[6]),
        .I3(draw_red1_carry_i_10_n_0),
        .I4(y_count_reg[7]),
        .I5(y_count_reg[6]),
        .O(draw_red1_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h28A01450420A8105)) 
    draw_red1_carry_i_6
       (.I0(pos_y_int[5]),
        .I1(draw_red1_carry_i_9_n_0),
        .I2(pos_y_int[4]),
        .I3(pos_y_int[3]),
        .I4(y_count_reg[5]),
        .I5(y_count_reg[4]),
        .O(draw_red1_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h2814148214821482)) 
    draw_red1_carry_i_7
       (.I0(y_count_reg[2]),
        .I1(y_count_reg[3]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[2]),
        .I4(pos_y_int[0]),
        .I5(pos_y_int[1]),
        .O(draw_red1_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h1842)) 
    draw_red1_carry_i_8
       (.I0(y_count_reg[0]),
        .I1(y_count_reg[1]),
        .I2(pos_y_int[0]),
        .I3(pos_y_int[1]),
        .O(draw_red1_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    draw_red1_carry_i_9
       (.I0(pos_y_int[1]),
        .I1(pos_y_int[0]),
        .I2(pos_y_int[2]),
        .O(draw_red1_carry_i_9_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red2_carry
       (.CI(1'b0),
        .CO({draw_red2_carry_n_0,draw_red2_carry_n_1,draw_red2_carry_n_2,draw_red2_carry_n_3}),
        .CYINIT(1'b1),
        .DI({draw_red2_carry_i_1_n_0,draw_red2_carry_i_2_n_0,draw_red2_carry_i_3_n_0,draw_red2_carry_i_4_n_0}),
        .O(NLW_draw_red2_carry_O_UNCONNECTED[3:0]),
        .S({draw_red2_carry_i_5_n_0,draw_red2_carry_i_6_n_0,draw_red2_carry_i_7_n_0,draw_red2_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red2_carry__0
       (.CI(draw_red2_carry_n_0),
        .CO({NLW_draw_red2_carry__0_CO_UNCONNECTED[3:2],draw_red2,draw_red2_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,draw_red2_carry__0_i_1_n_0,draw_red2_carry__0_i_2_n_0}),
        .O(NLW_draw_red2_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,draw_red2_carry__0_i_3_n_0,draw_red2_carry__0_i_4_n_0}));
  LUT5 #(
    .INIT(32'h0008AAAE)) 
    draw_red2_carry__0_i_1
       (.I0(y_count_reg[10]),
        .I1(draw_red2_carry_i_9_n_0),
        .I2(draw_red2_carry__0_i_5_n_0),
        .I3(pos_y_int[9]),
        .I4(pos_y_int[10]),
        .O(draw_red2_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h7E77141156550000)) 
    draw_red2_carry__0_i_2
       (.I0(pos_y_int[9]),
        .I1(pos_y_int[8]),
        .I2(draw_red2_carry__0_i_6_n_0),
        .I3(draw_red2_carry_i_9_n_0),
        .I4(y_count_reg[9]),
        .I5(y_count_reg[8]),
        .O(draw_red2_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hA8AA5655)) 
    draw_red2_carry__0_i_3
       (.I0(pos_y_int[10]),
        .I1(pos_y_int[9]),
        .I2(draw_red2_carry__0_i_5_n_0),
        .I3(draw_red2_carry_i_9_n_0),
        .I4(y_count_reg[10]),
        .O(draw_red2_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red2_carry__0_i_4
       (.I0(pos_y_int[9]),
        .I1(pos_y_int[8]),
        .I2(draw_red2_carry__0_i_6_n_0),
        .I3(draw_red2_carry_i_9_n_0),
        .I4(y_count_reg[9]),
        .I5(y_count_reg[8]),
        .O(draw_red2_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    draw_red2_carry__0_i_5
       (.I0(pos_y_int[7]),
        .I1(pos_y_int[5]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[4]),
        .I4(pos_y_int[6]),
        .I5(pos_y_int[8]),
        .O(draw_red2_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    draw_red2_carry__0_i_6
       (.I0(pos_y_int[6]),
        .I1(pos_y_int[4]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[5]),
        .I4(pos_y_int[7]),
        .O(draw_red2_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h08AAAEF30008AAA2)) 
    draw_red2_carry_i_1
       (.I0(y_count_reg[7]),
        .I1(draw_red2_carry_i_9_n_0),
        .I2(draw_red2_carry_i_10_n_0),
        .I3(pos_y_int[6]),
        .I4(pos_y_int[7]),
        .I5(y_count_reg[6]),
        .O(draw_red2_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    draw_red2_carry_i_10
       (.I0(pos_y_int[4]),
        .I1(pos_y_int[3]),
        .I2(pos_y_int[5]),
        .O(draw_red2_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h08AAAEF30008AAA2)) 
    draw_red2_carry_i_2
       (.I0(y_count_reg[5]),
        .I1(draw_red2_carry_i_9_n_0),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[4]),
        .I4(pos_y_int[5]),
        .I5(y_count_reg[4]),
        .O(draw_red2_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hAAABCCC2222A8880)) 
    draw_red2_carry_i_3
       (.I0(y_count_reg[3]),
        .I1(pos_y_int[2]),
        .I2(pos_y_int[0]),
        .I3(pos_y_int[1]),
        .I4(pos_y_int[3]),
        .I5(y_count_reg[2]),
        .O(draw_red2_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hAC28)) 
    draw_red2_carry_i_4
       (.I0(y_count_reg[1]),
        .I1(pos_y_int[0]),
        .I2(pos_y_int[1]),
        .I3(y_count_reg[0]),
        .O(draw_red2_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red2_carry_i_5
       (.I0(pos_y_int[7]),
        .I1(pos_y_int[6]),
        .I2(draw_red2_carry_i_10_n_0),
        .I3(draw_red2_carry_i_9_n_0),
        .I4(y_count_reg[7]),
        .I5(y_count_reg[6]),
        .O(draw_red2_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red2_carry_i_6
       (.I0(pos_y_int[5]),
        .I1(pos_y_int[4]),
        .I2(pos_y_int[3]),
        .I3(draw_red2_carry_i_9_n_0),
        .I4(y_count_reg[5]),
        .I5(y_count_reg[4]),
        .O(draw_red2_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h4141412828282814)) 
    draw_red2_carry_i_7
       (.I0(y_count_reg[2]),
        .I1(y_count_reg[3]),
        .I2(pos_y_int[3]),
        .I3(pos_y_int[1]),
        .I4(pos_y_int[0]),
        .I5(pos_y_int[2]),
        .O(draw_red2_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h4218)) 
    draw_red2_carry_i_8
       (.I0(y_count_reg[0]),
        .I1(y_count_reg[1]),
        .I2(pos_y_int[0]),
        .I3(pos_y_int[1]),
        .O(draw_red2_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    draw_red2_carry_i_9
       (.I0(pos_y_int[1]),
        .I1(pos_y_int[0]),
        .I2(pos_y_int[2]),
        .O(draw_red2_carry_i_9_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red3__5_carry
       (.CI(1'b0),
        .CO({draw_red3__5_carry_n_0,draw_red3__5_carry_n_1,draw_red3__5_carry_n_2,draw_red3__5_carry_n_3}),
        .CYINIT(1'b1),
        .DI({draw_red3__5_carry_i_1_n_0,draw_red3__5_carry_i_2_n_0,draw_red3__5_carry_i_3_n_0,draw_red3__5_carry_i_4_n_0}),
        .O(NLW_draw_red3__5_carry_O_UNCONNECTED[3:0]),
        .S({draw_red3__5_carry_i_5_n_0,draw_red3__5_carry_i_6_n_0,draw_red3__5_carry_i_7_n_0,draw_red3__5_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red3__5_carry__0
       (.CI(draw_red3__5_carry_n_0),
        .CO({NLW_draw_red3__5_carry__0_CO_UNCONNECTED[3:2],draw_red31_in,draw_red3__5_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,draw_red3__5_carry__0_i_1_n_0,draw_red3__5_carry__0_i_2_n_0}),
        .O(NLW_draw_red3__5_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,draw_red3__5_carry__0_i_3_n_0,draw_red3__5_carry__0_i_4_n_0}));
  LUT5 #(
    .INIT(32'h0008AAAE)) 
    draw_red3__5_carry__0_i_1
       (.I0(x_count_reg[10]),
        .I1(draw_red3__5_carry_i_9_n_0),
        .I2(draw_red3__5_carry__0_i_5_n_0),
        .I3(pos_x_int[9]),
        .I4(pos_x_int[10]),
        .O(draw_red3__5_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h7E77141156550000)) 
    draw_red3__5_carry__0_i_2
       (.I0(pos_x_int[9]),
        .I1(pos_x_int[8]),
        .I2(draw_red3__5_carry__0_i_6_n_0),
        .I3(draw_red3__5_carry_i_9_n_0),
        .I4(x_count_reg[9]),
        .I5(x_count_reg[8]),
        .O(draw_red3__5_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hA8AA5655)) 
    draw_red3__5_carry__0_i_3
       (.I0(pos_x_int[10]),
        .I1(pos_x_int[9]),
        .I2(draw_red3__5_carry__0_i_5_n_0),
        .I3(draw_red3__5_carry_i_9_n_0),
        .I4(x_count_reg[10]),
        .O(draw_red3__5_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red3__5_carry__0_i_4
       (.I0(pos_x_int[9]),
        .I1(pos_x_int[8]),
        .I2(draw_red3__5_carry__0_i_6_n_0),
        .I3(draw_red3__5_carry_i_9_n_0),
        .I4(x_count_reg[9]),
        .I5(x_count_reg[8]),
        .O(draw_red3__5_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    draw_red3__5_carry__0_i_5
       (.I0(pos_x_int[7]),
        .I1(pos_x_int[5]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[4]),
        .I4(pos_x_int[6]),
        .I5(pos_x_int[8]),
        .O(draw_red3__5_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    draw_red3__5_carry__0_i_6
       (.I0(pos_x_int[6]),
        .I1(pos_x_int[4]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[5]),
        .I4(pos_x_int[7]),
        .O(draw_red3__5_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h08AAAEF30008AAA2)) 
    draw_red3__5_carry_i_1
       (.I0(x_count_reg[7]),
        .I1(draw_red3__5_carry_i_9_n_0),
        .I2(draw_red3__5_carry_i_10_n_0),
        .I3(pos_x_int[6]),
        .I4(pos_x_int[7]),
        .I5(x_count_reg[6]),
        .O(draw_red3__5_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    draw_red3__5_carry_i_10
       (.I0(pos_x_int[4]),
        .I1(pos_x_int[3]),
        .I2(pos_x_int[5]),
        .O(draw_red3__5_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h08AAAEF30008AAA2)) 
    draw_red3__5_carry_i_2
       (.I0(x_count_reg[5]),
        .I1(draw_red3__5_carry_i_9_n_0),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[4]),
        .I4(pos_x_int[5]),
        .I5(x_count_reg[4]),
        .O(draw_red3__5_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'hAAABCCC2222A8880)) 
    draw_red3__5_carry_i_3
       (.I0(x_count_reg[3]),
        .I1(pos_x_int[2]),
        .I2(pos_x_int[0]),
        .I3(pos_x_int[1]),
        .I4(pos_x_int[3]),
        .I5(x_count_reg[2]),
        .O(draw_red3__5_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hAC28)) 
    draw_red3__5_carry_i_4
       (.I0(x_count_reg[1]),
        .I1(pos_x_int[0]),
        .I2(pos_x_int[1]),
        .I3(x_count_reg[0]),
        .O(draw_red3__5_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red3__5_carry_i_5
       (.I0(pos_x_int[7]),
        .I1(pos_x_int[6]),
        .I2(draw_red3__5_carry_i_10_n_0),
        .I3(draw_red3__5_carry_i_9_n_0),
        .I4(x_count_reg[7]),
        .I5(x_count_reg[6]),
        .O(draw_red3__5_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h8188424428221411)) 
    draw_red3__5_carry_i_6
       (.I0(pos_x_int[5]),
        .I1(pos_x_int[4]),
        .I2(pos_x_int[3]),
        .I3(draw_red3__5_carry_i_9_n_0),
        .I4(x_count_reg[5]),
        .I5(x_count_reg[4]),
        .O(draw_red3__5_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h4141412828282814)) 
    draw_red3__5_carry_i_7
       (.I0(x_count_reg[2]),
        .I1(x_count_reg[3]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[1]),
        .I4(pos_x_int[0]),
        .I5(pos_x_int[2]),
        .O(draw_red3__5_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h4218)) 
    draw_red3__5_carry_i_8
       (.I0(x_count_reg[0]),
        .I1(x_count_reg[1]),
        .I2(pos_x_int[0]),
        .I3(pos_x_int[1]),
        .O(draw_red3__5_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    draw_red3__5_carry_i_9
       (.I0(pos_x_int[1]),
        .I1(pos_x_int[0]),
        .I2(pos_x_int[2]),
        .O(draw_red3__5_carry_i_9_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red3_carry
       (.CI(1'b0),
        .CO({draw_red3_carry_n_0,draw_red3_carry_n_1,draw_red3_carry_n_2,draw_red3_carry_n_3}),
        .CYINIT(1'b1),
        .DI({draw_red3_carry_i_1_n_0,draw_red3_carry_i_2_n_0,draw_red3_carry_i_3_n_0,draw_red3_carry_i_4_n_0}),
        .O(NLW_draw_red3_carry_O_UNCONNECTED[3:0]),
        .S({draw_red3_carry_i_5_n_0,draw_red3_carry_i_6_n_0,draw_red3_carry_i_7_n_0,draw_red3_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 draw_red3_carry__0
       (.CI(draw_red3_carry_n_0),
        .CO({NLW_draw_red3_carry__0_CO_UNCONNECTED[3:2],draw_red3,draw_red3_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,draw_red3_carry__0_i_1_n_0,draw_red3_carry__0_i_2_n_0}),
        .O(NLW_draw_red3_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,draw_red3_carry__0_i_3_n_0,draw_red3_carry__0_i_4_n_0}));
  LUT5 #(
    .INIT(32'h75551000)) 
    draw_red3_carry__0_i_1
       (.I0(x_count_reg[10]),
        .I1(draw_red3_carry__0_i_5_n_0),
        .I2(pos_x_int[9]),
        .I3(draw_red3_carry_i_9_n_0),
        .I4(pos_x_int[10]),
        .O(draw_red3_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000AA6AA028FA7E)) 
    draw_red3_carry__0_i_2
       (.I0(pos_x_int[9]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[8]),
        .I3(draw_red3_carry__0_i_6_n_0),
        .I4(x_count_reg[9]),
        .I5(x_count_reg[8]),
        .O(draw_red3_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hAA6A5515)) 
    draw_red3_carry__0_i_3
       (.I0(pos_x_int[10]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[9]),
        .I3(draw_red3_carry__0_i_5_n_0),
        .I4(x_count_reg[10]),
        .O(draw_red3_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'hA02850140A420581)) 
    draw_red3_carry__0_i_4
       (.I0(pos_x_int[9]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[8]),
        .I3(draw_red3_carry__0_i_6_n_0),
        .I4(x_count_reg[9]),
        .I5(x_count_reg[8]),
        .O(draw_red3_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    draw_red3_carry__0_i_5
       (.I0(pos_x_int[7]),
        .I1(pos_x_int[5]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[4]),
        .I4(pos_x_int[6]),
        .I5(pos_x_int[8]),
        .O(draw_red3_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    draw_red3_carry__0_i_6
       (.I0(pos_x_int[6]),
        .I1(pos_x_int[4]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[5]),
        .I4(pos_x_int[7]),
        .O(draw_red3_carry__0_i_6_n_0));
  LUT6 #(
    .INIT(64'h0000AA6AA028FA7E)) 
    draw_red3_carry_i_1
       (.I0(pos_x_int[7]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[6]),
        .I3(draw_red3_carry_i_10_n_0),
        .I4(x_count_reg[7]),
        .I5(x_count_reg[6]),
        .O(draw_red3_carry_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    draw_red3_carry_i_10
       (.I0(pos_x_int[4]),
        .I1(pos_x_int[3]),
        .I2(pos_x_int[5]),
        .O(draw_red3_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h00006AAA28A07EFA)) 
    draw_red3_carry_i_2
       (.I0(pos_x_int[5]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[4]),
        .I3(pos_x_int[3]),
        .I4(x_count_reg[5]),
        .I5(x_count_reg[4]),
        .O(draw_red3_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000556A402AD57F)) 
    draw_red3_carry_i_3
       (.I0(pos_x_int[3]),
        .I1(pos_x_int[1]),
        .I2(pos_x_int[0]),
        .I3(pos_x_int[2]),
        .I4(x_count_reg[3]),
        .I5(x_count_reg[2]),
        .O(draw_red3_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h0627)) 
    draw_red3_carry_i_4
       (.I0(pos_x_int[1]),
        .I1(pos_x_int[0]),
        .I2(x_count_reg[1]),
        .I3(x_count_reg[0]),
        .O(draw_red3_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hA02850140A420581)) 
    draw_red3_carry_i_5
       (.I0(pos_x_int[7]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[6]),
        .I3(draw_red3_carry_i_10_n_0),
        .I4(x_count_reg[7]),
        .I5(x_count_reg[6]),
        .O(draw_red3_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h28A01450420A8105)) 
    draw_red3_carry_i_6
       (.I0(pos_x_int[5]),
        .I1(draw_red3_carry_i_9_n_0),
        .I2(pos_x_int[4]),
        .I3(pos_x_int[3]),
        .I4(x_count_reg[5]),
        .I5(x_count_reg[4]),
        .O(draw_red3_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'h2814148214821482)) 
    draw_red3_carry_i_7
       (.I0(x_count_reg[2]),
        .I1(x_count_reg[3]),
        .I2(pos_x_int[3]),
        .I3(pos_x_int[2]),
        .I4(pos_x_int[0]),
        .I5(pos_x_int[1]),
        .O(draw_red3_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h1842)) 
    draw_red3_carry_i_8
       (.I0(x_count_reg[0]),
        .I1(x_count_reg[1]),
        .I2(pos_x_int[0]),
        .I3(pos_x_int[1]),
        .O(draw_red3_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    draw_red3_carry_i_9
       (.I0(pos_x_int[1]),
        .I1(pos_x_int[0]),
        .I2(pos_x_int[2]),
        .O(draw_red3_carry_i_9_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    draw_red_i_1
       (.I0(draw_red2),
        .I1(draw_red3),
        .I2(draw_red31_in),
        .I3(draw_red10_in),
        .I4(h_found),
        .I5(vid_pVDE),
        .O(draw_red_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    draw_red_reg
       (.C(clk),
        .CE(1'b1),
        .D(draw_red_i_1_n_0),
        .Q(draw_red),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[0] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[0]),
        .Q(pos_x_int[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[10] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[10]),
        .Q(pos_x_int[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[1] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[1]),
        .Q(pos_x_int[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[2] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[2]),
        .Q(pos_x_int[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[3] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[3]),
        .Q(pos_x_int[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[4] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[4]),
        .Q(pos_x_int[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[5] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[5]),
        .Q(pos_x_int[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[6] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[6]),
        .Q(pos_x_int[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[7] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[7]),
        .Q(pos_x_int[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[8] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[8]),
        .Q(pos_x_int[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_x_int_reg[9] 
       (.C(clk),
        .CE(h_found),
        .D(position_x[9]),
        .Q(pos_x_int[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[0] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[0]),
        .Q(pos_y_int[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[10] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[10]),
        .Q(pos_y_int[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[1] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[1]),
        .Q(pos_y_int[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[2] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[2]),
        .Q(pos_y_int[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[3] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[3]),
        .Q(pos_y_int[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[4] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[4]),
        .Q(pos_y_int[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[5] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[5]),
        .Q(pos_y_int[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[6] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[6]),
        .Q(pos_y_int[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[7] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[7]),
        .Q(pos_y_int[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[8] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[8]),
        .Q(pos_y_int[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pos_y_int_reg[9] 
       (.C(clk),
        .CE(h_found),
        .D(position_y[9]),
        .Q(pos_y_int[9]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \x_count[0]_i_1 
       (.I0(x_count_reg[0]),
        .O(\x_count[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \x_count[10]_i_1 
       (.I0(vid_pVSync),
        .I1(vid_pHSync),
        .O(\x_count[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \x_count[10]_i_2 
       (.I0(\x_count[10]_i_3_n_0 ),
        .I1(x_count_reg[9]),
        .I2(x_count_reg[8]),
        .I3(x_count_reg[7]),
        .I4(x_count_reg[6]),
        .I5(x_count_reg[10]),
        .O(p_0_in[10]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \x_count[10]_i_3 
       (.I0(x_count_reg[5]),
        .I1(x_count_reg[4]),
        .I2(x_count_reg[0]),
        .I3(x_count_reg[1]),
        .I4(x_count_reg[2]),
        .I5(x_count_reg[3]),
        .O(\x_count[10]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \x_count[1]_i_1 
       (.I0(x_count_reg[0]),
        .I1(x_count_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \x_count[2]_i_1 
       (.I0(x_count_reg[1]),
        .I1(x_count_reg[0]),
        .I2(x_count_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \x_count[3]_i_1 
       (.I0(x_count_reg[2]),
        .I1(x_count_reg[0]),
        .I2(x_count_reg[1]),
        .I3(x_count_reg[3]),
        .O(p_0_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \x_count[4]_i_1 
       (.I0(x_count_reg[0]),
        .I1(x_count_reg[1]),
        .I2(x_count_reg[2]),
        .I3(x_count_reg[3]),
        .I4(x_count_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \x_count[5]_i_1 
       (.I0(x_count_reg[4]),
        .I1(x_count_reg[3]),
        .I2(x_count_reg[2]),
        .I3(x_count_reg[1]),
        .I4(x_count_reg[0]),
        .I5(x_count_reg[5]),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \x_count[6]_i_1 
       (.I0(\x_count[10]_i_3_n_0 ),
        .I1(x_count_reg[6]),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \x_count[7]_i_1 
       (.I0(x_count_reg[6]),
        .I1(\x_count[10]_i_3_n_0 ),
        .I2(x_count_reg[7]),
        .O(p_0_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \x_count[8]_i_1 
       (.I0(\x_count[10]_i_3_n_0 ),
        .I1(x_count_reg[6]),
        .I2(x_count_reg[7]),
        .I3(x_count_reg[8]),
        .O(p_0_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \x_count[9]_i_1 
       (.I0(\x_count[10]_i_3_n_0 ),
        .I1(x_count_reg[7]),
        .I2(x_count_reg[6]),
        .I3(x_count_reg[8]),
        .I4(x_count_reg[9]),
        .O(p_0_in[9]));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[0] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(\x_count[0]_i_1_n_0 ),
        .Q(x_count_reg[0]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[10] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[10]),
        .Q(x_count_reg[10]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[1] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[1]),
        .Q(x_count_reg[1]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[2] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[2]),
        .Q(x_count_reg[2]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[3] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[3]),
        .Q(x_count_reg[3]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[4] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[4]),
        .Q(x_count_reg[4]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[5] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[5]),
        .Q(x_count_reg[5]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[6] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[6]),
        .Q(x_count_reg[6]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[7] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[7]),
        .Q(x_count_reg[7]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[8] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[8]),
        .Q(x_count_reg[8]),
        .R(\x_count[10]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_count_reg[9] 
       (.C(clk),
        .CE(vid_pVDE),
        .D(p_0_in[9]),
        .Q(x_count_reg[9]),
        .R(\x_count[10]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \y_count[0]_i_1 
       (.I0(y_count_reg[0]),
        .O(\y_count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \y_count[10]_i_1 
       (.I0(\y_count[10]_i_2_n_0 ),
        .I1(y_count_reg[9]),
        .I2(y_count_reg[8]),
        .I3(y_count_reg[7]),
        .I4(y_count_reg[6]),
        .I5(y_count_reg[10]),
        .O(p_0_in__0[10]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \y_count[10]_i_2 
       (.I0(y_count_reg[5]),
        .I1(y_count_reg[4]),
        .I2(y_count_reg[0]),
        .I3(y_count_reg[1]),
        .I4(y_count_reg[2]),
        .I5(y_count_reg[3]),
        .O(\y_count[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \y_count[1]_i_1 
       (.I0(y_count_reg[0]),
        .I1(y_count_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \y_count[2]_i_1 
       (.I0(y_count_reg[1]),
        .I1(y_count_reg[0]),
        .I2(y_count_reg[2]),
        .O(p_0_in__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \y_count[3]_i_1 
       (.I0(y_count_reg[2]),
        .I1(y_count_reg[0]),
        .I2(y_count_reg[1]),
        .I3(y_count_reg[3]),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \y_count[4]_i_1 
       (.I0(y_count_reg[0]),
        .I1(y_count_reg[1]),
        .I2(y_count_reg[2]),
        .I3(y_count_reg[3]),
        .I4(y_count_reg[4]),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \y_count[5]_i_1 
       (.I0(y_count_reg[4]),
        .I1(y_count_reg[3]),
        .I2(y_count_reg[2]),
        .I3(y_count_reg[1]),
        .I4(y_count_reg[0]),
        .I5(y_count_reg[5]),
        .O(p_0_in__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \y_count[6]_i_1 
       (.I0(\y_count[10]_i_2_n_0 ),
        .I1(y_count_reg[6]),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \y_count[7]_i_1 
       (.I0(y_count_reg[6]),
        .I1(\y_count[10]_i_2_n_0 ),
        .I2(y_count_reg[7]),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \y_count[8]_i_1 
       (.I0(\y_count[10]_i_2_n_0 ),
        .I1(y_count_reg[6]),
        .I2(y_count_reg[7]),
        .I3(y_count_reg[8]),
        .O(p_0_in__0[8]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \y_count[9]_i_1 
       (.I0(\y_count[10]_i_2_n_0 ),
        .I1(y_count_reg[7]),
        .I2(y_count_reg[6]),
        .I3(y_count_reg[8]),
        .I4(y_count_reg[9]),
        .O(p_0_in__0[9]));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[0] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(\y_count[0]_i_1_n_0 ),
        .Q(y_count_reg[0]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[10] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[10]),
        .Q(y_count_reg[10]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[1] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[1]),
        .Q(y_count_reg[1]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[2] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[2]),
        .Q(y_count_reg[2]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[3] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[3]),
        .Q(y_count_reg[3]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[4] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[4]),
        .Q(y_count_reg[4]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[5] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[5]),
        .Q(y_count_reg[5]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[6] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[6]),
        .Q(y_count_reg[6]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[7] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[7]),
        .Q(y_count_reg[7]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[8] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[8]),
        .Q(y_count_reg[8]),
        .R(vid_pVSync));
  FDRE #(
    .INIT(1'b0)) 
    \y_count_reg[9] 
       (.C(vid_pHSync),
        .CE(1'b1),
        .D(p_0_in__0[9]),
        .Q(y_count_reg[9]),
        .R(vid_pVSync));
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
