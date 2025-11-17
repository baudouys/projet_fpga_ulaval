-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Nov 17 15:19:22 2025
-- Host        : pcetu-197 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/MATR058/Desktop/projet-fpga/projet_fpga_detecteur_de_h/projet_fpga_detecteur_de_h.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_h_filter_0_0/HDMI_bd_h_filter_0_0_sim_netlist.vhdl
-- Design      : HDMI_bd_h_filter_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity HDMI_bd_h_filter_0_0_h_filter is
  port (
    x_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found_out : out STD_LOGIC;
    h_found_in : in STD_LOGIC;
    vid_pVSync : in STD_LOGIC;
    x_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    y_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    pixelClk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of HDMI_bd_h_filter_0_0_h_filter : entity is "h_filter";
end HDMI_bd_h_filter_0_0_h_filter;

architecture STRUCTURE of HDMI_bd_h_filter_0_0_h_filter is
  signal fx : STD_LOGIC;
  signal \fx[10]_i_2_n_0\ : STD_LOGIC;
  signal h_found_f0_in : STD_LOGIC;
  signal h_found_f_i_1_n_0 : STD_LOGIC;
  signal \^h_found_out\ : STD_LOGIC;
  signal idx : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \idx[0]_i_1_n_0\ : STD_LOGIC;
  signal \idx[1]_i_1_n_0\ : STD_LOGIC;
  signal \idx[2]_i_1_n_0\ : STD_LOGIC;
  signal \idx[3]_i_1_n_0\ : STD_LOGIC;
  signal \idx[3]_i_2_n_0\ : STD_LOGIC;
  signal \miss_count[4]_i_1_n_0\ : STD_LOGIC;
  signal miss_count_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal p_0_in : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal p_3_in : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \sum_x_f0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_1\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_2\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_3\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_4\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_5\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_6\ : STD_LOGIC;
  signal \sum_x_f0_carry__0_n_7\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_1\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_2\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_3\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_4\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_5\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_6\ : STD_LOGIC;
  signal \sum_x_f0_carry__1_n_7\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_n_2\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_n_3\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_n_5\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_n_6\ : STD_LOGIC;
  signal \sum_x_f0_carry__2_n_7\ : STD_LOGIC;
  signal sum_x_f0_carry_i_1_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_2_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_3_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_4_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_5_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_6_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_i_7_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_n_0 : STD_LOGIC;
  signal sum_x_f0_carry_n_1 : STD_LOGIC;
  signal sum_x_f0_carry_n_2 : STD_LOGIC;
  signal sum_x_f0_carry_n_3 : STD_LOGIC;
  signal sum_x_f0_carry_n_4 : STD_LOGIC;
  signal sum_x_f0_carry_n_5 : STD_LOGIC;
  signal sum_x_f0_carry_n_6 : STD_LOGIC;
  signal sum_x_f0_carry_n_7 : STD_LOGIC;
  signal sum_x_f2 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \sum_x_f_reg_n_0_[0]\ : STD_LOGIC;
  signal \sum_x_f_reg_n_0_[1]\ : STD_LOGIC;
  signal \sum_x_f_reg_n_0_[2]\ : STD_LOGIC;
  signal \sum_x_f_reg_n_0_[3]\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_1\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_2\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_3\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_4\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_5\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_6\ : STD_LOGIC;
  signal \sum_y_f0_carry__0_n_7\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_1\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_2\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_3\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_4\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_5\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_6\ : STD_LOGIC;
  signal \sum_y_f0_carry__1_n_7\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_n_2\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_n_3\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_n_5\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_n_6\ : STD_LOGIC;
  signal \sum_y_f0_carry__2_n_7\ : STD_LOGIC;
  signal sum_y_f0_carry_i_1_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_2_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_3_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_4_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_5_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_6_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_i_7_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_n_0 : STD_LOGIC;
  signal sum_y_f0_carry_n_1 : STD_LOGIC;
  signal sum_y_f0_carry_n_2 : STD_LOGIC;
  signal sum_y_f0_carry_n_3 : STD_LOGIC;
  signal sum_y_f0_carry_n_4 : STD_LOGIC;
  signal sum_y_f0_carry_n_5 : STD_LOGIC;
  signal sum_y_f0_carry_n_6 : STD_LOGIC;
  signal sum_y_f0_carry_n_7 : STD_LOGIC;
  signal sum_y_f2 : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \sum_y_f_reg_n_0_[0]\ : STD_LOGIC;
  signal \sum_y_f_reg_n_0_[1]\ : STD_LOGIC;
  signal \sum_y_f_reg_n_0_[2]\ : STD_LOGIC;
  signal \sum_y_f_reg_n_0_[3]\ : STD_LOGIC;
  signal \NLW_sum_x_f0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_sum_x_f0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_sum_y_f0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_sum_y_f0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_0_0 : label is 176;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_0_0 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_0_0 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_0_0 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP : string;
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_0_0 : label is "GND:A4";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of buf_x_reg_0_15_0_0 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of buf_x_reg_0_15_0_0 : label is 15;
  attribute ram_offset : integer;
  attribute ram_offset of buf_x_reg_0_15_0_0 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of buf_x_reg_0_15_0_0 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of buf_x_reg_0_15_0_0 : label is 0;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_10_10 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_10_10 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_10_10 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_10_10 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_10_10 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_10_10 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_10_10 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_10_10 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_10_10 : label is 10;
  attribute ram_slice_end of buf_x_reg_0_15_10_10 : label is 10;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_1_1 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_1_1 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_1_1 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_1_1 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_1_1 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_1_1 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_1_1 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_1_1 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_1_1 : label is 1;
  attribute ram_slice_end of buf_x_reg_0_15_1_1 : label is 1;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_2_2 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_2_2 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_2_2 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_2_2 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_2_2 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_2_2 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_2_2 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_2_2 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_2_2 : label is 2;
  attribute ram_slice_end of buf_x_reg_0_15_2_2 : label is 2;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_3_3 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_3_3 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_3_3 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_3_3 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_3_3 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_3_3 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_3_3 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_3_3 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_3_3 : label is 3;
  attribute ram_slice_end of buf_x_reg_0_15_3_3 : label is 3;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_4_4 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_4_4 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_4_4 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_4_4 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_4_4 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_4_4 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_4_4 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_4_4 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_4_4 : label is 4;
  attribute ram_slice_end of buf_x_reg_0_15_4_4 : label is 4;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_5_5 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_5_5 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_5_5 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_5_5 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_5_5 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_5_5 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_5_5 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_5_5 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_5_5 : label is 5;
  attribute ram_slice_end of buf_x_reg_0_15_5_5 : label is 5;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_6_6 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_6_6 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_6_6 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_6_6 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_6_6 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_6_6 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_6_6 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_6_6 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_6_6 : label is 6;
  attribute ram_slice_end of buf_x_reg_0_15_6_6 : label is 6;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_7_7 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_7_7 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_7_7 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_7_7 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_7_7 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_7_7 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_7_7 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_7_7 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_7_7 : label is 7;
  attribute ram_slice_end of buf_x_reg_0_15_7_7 : label is 7;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_8_8 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_8_8 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_8_8 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_8_8 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_8_8 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_8_8 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_8_8 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_8_8 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_8_8 : label is 8;
  attribute ram_slice_end of buf_x_reg_0_15_8_8 : label is 8;
  attribute RTL_RAM_BITS of buf_x_reg_0_15_9_9 : label is 176;
  attribute RTL_RAM_NAME of buf_x_reg_0_15_9_9 : label is "U0/buf_x_reg";
  attribute RTL_RAM_TYPE of buf_x_reg_0_15_9_9 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_x_reg_0_15_9_9 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_x_reg_0_15_9_9 : label is "GND:A4";
  attribute ram_addr_begin of buf_x_reg_0_15_9_9 : label is 0;
  attribute ram_addr_end of buf_x_reg_0_15_9_9 : label is 15;
  attribute ram_offset of buf_x_reg_0_15_9_9 : label is 0;
  attribute ram_slice_begin of buf_x_reg_0_15_9_9 : label is 9;
  attribute ram_slice_end of buf_x_reg_0_15_9_9 : label is 9;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_0_0 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_0_0 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_0_0 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_0_0 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_0_0 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_0_0 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_0_0 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_0_0 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_0_0 : label is 0;
  attribute ram_slice_end of buf_y_reg_0_15_0_0 : label is 0;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_10_10 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_10_10 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_10_10 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_10_10 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_10_10 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_10_10 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_10_10 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_10_10 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_10_10 : label is 10;
  attribute ram_slice_end of buf_y_reg_0_15_10_10 : label is 10;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_1_1 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_1_1 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_1_1 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_1_1 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_1_1 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_1_1 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_1_1 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_1_1 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_1_1 : label is 1;
  attribute ram_slice_end of buf_y_reg_0_15_1_1 : label is 1;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_2_2 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_2_2 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_2_2 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_2_2 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_2_2 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_2_2 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_2_2 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_2_2 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_2_2 : label is 2;
  attribute ram_slice_end of buf_y_reg_0_15_2_2 : label is 2;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_3_3 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_3_3 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_3_3 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_3_3 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_3_3 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_3_3 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_3_3 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_3_3 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_3_3 : label is 3;
  attribute ram_slice_end of buf_y_reg_0_15_3_3 : label is 3;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_4_4 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_4_4 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_4_4 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_4_4 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_4_4 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_4_4 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_4_4 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_4_4 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_4_4 : label is 4;
  attribute ram_slice_end of buf_y_reg_0_15_4_4 : label is 4;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_5_5 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_5_5 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_5_5 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_5_5 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_5_5 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_5_5 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_5_5 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_5_5 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_5_5 : label is 5;
  attribute ram_slice_end of buf_y_reg_0_15_5_5 : label is 5;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_6_6 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_6_6 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_6_6 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_6_6 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_6_6 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_6_6 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_6_6 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_6_6 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_6_6 : label is 6;
  attribute ram_slice_end of buf_y_reg_0_15_6_6 : label is 6;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_7_7 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_7_7 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_7_7 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_7_7 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_7_7 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_7_7 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_7_7 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_7_7 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_7_7 : label is 7;
  attribute ram_slice_end of buf_y_reg_0_15_7_7 : label is 7;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_8_8 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_8_8 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_8_8 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_8_8 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_8_8 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_8_8 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_8_8 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_8_8 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_8_8 : label is 8;
  attribute ram_slice_end of buf_y_reg_0_15_8_8 : label is 8;
  attribute RTL_RAM_BITS of buf_y_reg_0_15_9_9 : label is 176;
  attribute RTL_RAM_NAME of buf_y_reg_0_15_9_9 : label is "U0/buf_y_reg";
  attribute RTL_RAM_TYPE of buf_y_reg_0_15_9_9 : label is "RAM_SP";
  attribute XILINX_LEGACY_PRIM of buf_y_reg_0_15_9_9 : label is "RAM16X1S";
  attribute XILINX_TRANSFORM_PINMAP of buf_y_reg_0_15_9_9 : label is "GND:A4";
  attribute ram_addr_begin of buf_y_reg_0_15_9_9 : label is 0;
  attribute ram_addr_end of buf_y_reg_0_15_9_9 : label is 15;
  attribute ram_offset of buf_y_reg_0_15_9_9 : label is 0;
  attribute ram_slice_begin of buf_y_reg_0_15_9_9 : label is 9;
  attribute ram_slice_end of buf_y_reg_0_15_9_9 : label is 9;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fx[10]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \idx[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \idx[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \idx[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \idx[3]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \miss_count[0]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \miss_count[1]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \miss_count[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \miss_count[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \miss_count[4]_i_2\ : label is "soft_lutpair1";
  attribute HLUTNM : string;
  attribute HLUTNM of \sum_x_f0_carry__0_i_1\ : label is "lutpair5";
  attribute HLUTNM of \sum_x_f0_carry__0_i_2\ : label is "lutpair4";
  attribute HLUTNM of \sum_x_f0_carry__0_i_3\ : label is "lutpair3";
  attribute HLUTNM of \sum_x_f0_carry__0_i_4\ : label is "lutpair2";
  attribute HLUTNM of \sum_x_f0_carry__0_i_5\ : label is "lutpair6";
  attribute HLUTNM of \sum_x_f0_carry__0_i_6\ : label is "lutpair5";
  attribute HLUTNM of \sum_x_f0_carry__0_i_7\ : label is "lutpair4";
  attribute HLUTNM of \sum_x_f0_carry__0_i_8\ : label is "lutpair3";
  attribute HLUTNM of \sum_x_f0_carry__1_i_2\ : label is "lutpair8";
  attribute HLUTNM of \sum_x_f0_carry__1_i_3\ : label is "lutpair7";
  attribute HLUTNM of \sum_x_f0_carry__1_i_4\ : label is "lutpair6";
  attribute HLUTNM of \sum_x_f0_carry__1_i_7\ : label is "lutpair8";
  attribute HLUTNM of \sum_x_f0_carry__1_i_8\ : label is "lutpair7";
  attribute HLUTNM of sum_x_f0_carry_i_1 : label is "lutpair1";
  attribute HLUTNM of sum_x_f0_carry_i_2 : label is "lutpair0";
  attribute HLUTNM of sum_x_f0_carry_i_3 : label is "lutpair18";
  attribute HLUTNM of sum_x_f0_carry_i_4 : label is "lutpair2";
  attribute HLUTNM of sum_x_f0_carry_i_5 : label is "lutpair1";
  attribute HLUTNM of sum_x_f0_carry_i_6 : label is "lutpair0";
  attribute HLUTNM of sum_x_f0_carry_i_7 : label is "lutpair18";
  attribute HLUTNM of \sum_y_f0_carry__0_i_1\ : label is "lutpair14";
  attribute HLUTNM of \sum_y_f0_carry__0_i_2\ : label is "lutpair13";
  attribute HLUTNM of \sum_y_f0_carry__0_i_3\ : label is "lutpair12";
  attribute HLUTNM of \sum_y_f0_carry__0_i_4\ : label is "lutpair11";
  attribute HLUTNM of \sum_y_f0_carry__0_i_5\ : label is "lutpair15";
  attribute HLUTNM of \sum_y_f0_carry__0_i_6\ : label is "lutpair14";
  attribute HLUTNM of \sum_y_f0_carry__0_i_7\ : label is "lutpair13";
  attribute HLUTNM of \sum_y_f0_carry__0_i_8\ : label is "lutpair12";
  attribute HLUTNM of \sum_y_f0_carry__1_i_2\ : label is "lutpair17";
  attribute HLUTNM of \sum_y_f0_carry__1_i_3\ : label is "lutpair16";
  attribute HLUTNM of \sum_y_f0_carry__1_i_4\ : label is "lutpair15";
  attribute HLUTNM of \sum_y_f0_carry__1_i_7\ : label is "lutpair17";
  attribute HLUTNM of \sum_y_f0_carry__1_i_8\ : label is "lutpair16";
  attribute HLUTNM of sum_y_f0_carry_i_1 : label is "lutpair10";
  attribute HLUTNM of sum_y_f0_carry_i_2 : label is "lutpair9";
  attribute HLUTNM of sum_y_f0_carry_i_3 : label is "lutpair19";
  attribute HLUTNM of sum_y_f0_carry_i_4 : label is "lutpair11";
  attribute HLUTNM of sum_y_f0_carry_i_5 : label is "lutpair10";
  attribute HLUTNM of sum_y_f0_carry_i_6 : label is "lutpair9";
  attribute HLUTNM of sum_y_f0_carry_i_7 : label is "lutpair19";
begin
  h_found_out <= \^h_found_out\;
buf_x_reg_0_15_0_0: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(0),
      O => sum_x_f2(0),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_0_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => h_found_in,
      I1 => vid_pVSync,
      O => p_0_in
    );
buf_x_reg_0_15_10_10: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(10),
      O => sum_x_f2(10),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_1_1: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(1),
      O => sum_x_f2(1),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_2_2: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(2),
      O => sum_x_f2(2),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_3_3: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(3),
      O => sum_x_f2(3),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_4_4: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(4),
      O => sum_x_f2(4),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_5_5: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(5),
      O => sum_x_f2(5),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_6_6: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(6),
      O => sum_x_f2(6),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_7_7: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(7),
      O => sum_x_f2(7),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_8_8: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(8),
      O => sum_x_f2(8),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_x_reg_0_15_9_9: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => x_in(9),
      O => sum_x_f2(9),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_0_0: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(0),
      O => sum_y_f2(0),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_10_10: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(10),
      O => sum_y_f2(10),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_1_1: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(1),
      O => sum_y_f2(1),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_2_2: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(2),
      O => sum_y_f2(2),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_3_3: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(3),
      O => sum_y_f2(3),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_4_4: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(4),
      O => sum_y_f2(4),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_5_5: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(5),
      O => sum_y_f2(5),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_6_6: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(6),
      O => sum_y_f2(6),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_7_7: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(7),
      O => sum_y_f2(7),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_8_8: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(8),
      O => sum_y_f2(8),
      WCLK => pixelClk,
      WE => p_0_in
    );
buf_y_reg_0_15_9_9: unisim.vcomponents.RAM32X1S
    generic map(
      INIT => X"00000000"
    )
        port map (
      A0 => idx(0),
      A1 => idx(1),
      A2 => idx(2),
      A3 => idx(3),
      A4 => '0',
      D => y_in(9),
      O => sum_y_f2(9),
      WCLK => pixelClk,
      WE => p_0_in
    );
\fx[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => vid_pVSync,
      I1 => h_found_in,
      I2 => h_found_f0_in,
      O => fx
    );
\fx[10]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => vid_pVSync,
      I1 => h_found_in,
      O => \fx[10]_i_2_n_0\
    );
\fx[10]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => miss_count_reg(3),
      I1 => miss_count_reg(2),
      I2 => miss_count_reg(4),
      I3 => miss_count_reg(0),
      I4 => miss_count_reg(1),
      O => h_found_f0_in
    );
\fx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(0),
      Q => x_out(0),
      R => fx
    );
\fx_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(10),
      Q => x_out(10),
      R => fx
    );
\fx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(1),
      Q => x_out(1),
      R => fx
    );
\fx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(2),
      Q => x_out(2),
      R => fx
    );
\fx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(3),
      Q => x_out(3),
      R => fx
    );
\fx_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(4),
      Q => x_out(4),
      R => fx
    );
\fx_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(5),
      Q => x_out(5),
      R => fx
    );
\fx_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(6),
      Q => x_out(6),
      R => fx
    );
\fx_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(7),
      Q => x_out(7),
      R => fx
    );
\fx_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(8),
      Q => x_out(8),
      R => fx
    );
\fx_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_3_in(9),
      Q => x_out(9),
      R => fx
    );
\fy_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(0),
      Q => y_out(0),
      R => fx
    );
\fy_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(10),
      Q => y_out(10),
      R => fx
    );
\fy_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(1),
      Q => y_out(1),
      R => fx
    );
\fy_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(2),
      Q => y_out(2),
      R => fx
    );
\fy_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(3),
      Q => y_out(3),
      R => fx
    );
\fy_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(4),
      Q => y_out(4),
      R => fx
    );
\fy_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(5),
      Q => y_out(5),
      R => fx
    );
\fy_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(6),
      Q => y_out(6),
      R => fx
    );
\fy_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(7),
      Q => y_out(7),
      R => fx
    );
\fy_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(8),
      Q => y_out(8),
      R => fx
    );
\fy_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => p_1_in(9),
      Q => y_out(9),
      R => fx
    );
h_found_f_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4CC"
    )
        port map (
      I0 => h_found_f0_in,
      I1 => \^h_found_out\,
      I2 => h_found_in,
      I3 => vid_pVSync,
      O => h_found_f_i_1_n_0
    );
h_found_f_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => '1',
      D => h_found_f_i_1_n_0,
      Q => \^h_found_out\,
      R => '0'
    );
\idx[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => idx(0),
      O => \idx[0]_i_1_n_0\
    );
\idx[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => idx(0),
      I1 => idx(1),
      O => \idx[1]_i_1_n_0\
    );
\idx[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => idx(0),
      I1 => idx(1),
      I2 => idx(2),
      O => \idx[2]_i_1_n_0\
    );
\idx[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => h_found_in,
      I1 => vid_pVSync,
      I2 => idx(1),
      I3 => idx(0),
      I4 => idx(2),
      I5 => idx(3),
      O => \idx[3]_i_1_n_0\
    );
\idx[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => idx(1),
      I1 => idx(0),
      I2 => idx(2),
      I3 => idx(3),
      O => \idx[3]_i_2_n_0\
    );
\idx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \idx[0]_i_1_n_0\,
      Q => idx(0),
      R => \idx[3]_i_1_n_0\
    );
\idx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \idx[1]_i_1_n_0\,
      Q => idx(1),
      R => \idx[3]_i_1_n_0\
    );
\idx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \idx[2]_i_1_n_0\,
      Q => idx(2),
      R => \idx[3]_i_1_n_0\
    );
\idx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \idx[3]_i_2_n_0\,
      Q => idx(3),
      R => \idx[3]_i_1_n_0\
    );
\miss_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => miss_count_reg(0),
      O => \p_0_in__0\(0)
    );
\miss_count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => miss_count_reg(0),
      I1 => miss_count_reg(1),
      O => \p_0_in__0\(1)
    );
\miss_count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => miss_count_reg(0),
      I1 => miss_count_reg(1),
      I2 => miss_count_reg(2),
      O => \p_0_in__0\(2)
    );
\miss_count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => miss_count_reg(1),
      I1 => miss_count_reg(0),
      I2 => miss_count_reg(2),
      I3 => miss_count_reg(3),
      O => \p_0_in__0\(3)
    );
\miss_count[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => vid_pVSync,
      I1 => miss_count_reg(4),
      O => \miss_count[4]_i_1_n_0\
    );
\miss_count[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => miss_count_reg(2),
      I1 => miss_count_reg(0),
      I2 => miss_count_reg(1),
      I3 => miss_count_reg(3),
      O => \p_0_in__0\(4)
    );
\miss_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \miss_count[4]_i_1_n_0\,
      D => \p_0_in__0\(0),
      Q => miss_count_reg(0),
      R => \fx[10]_i_2_n_0\
    );
\miss_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \miss_count[4]_i_1_n_0\,
      D => \p_0_in__0\(1),
      Q => miss_count_reg(1),
      R => \fx[10]_i_2_n_0\
    );
\miss_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \miss_count[4]_i_1_n_0\,
      D => \p_0_in__0\(2),
      Q => miss_count_reg(2),
      R => \fx[10]_i_2_n_0\
    );
\miss_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \miss_count[4]_i_1_n_0\,
      D => \p_0_in__0\(3),
      Q => miss_count_reg(3),
      R => \fx[10]_i_2_n_0\
    );
\miss_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \miss_count[4]_i_1_n_0\,
      D => \p_0_in__0\(4),
      Q => miss_count_reg(4),
      R => \fx[10]_i_2_n_0\
    );
sum_x_f0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => sum_x_f0_carry_n_0,
      CO(2) => sum_x_f0_carry_n_1,
      CO(1) => sum_x_f0_carry_n_2,
      CO(0) => sum_x_f0_carry_n_3,
      CYINIT => '0',
      DI(3) => sum_x_f0_carry_i_1_n_0,
      DI(2) => sum_x_f0_carry_i_2_n_0,
      DI(1) => sum_x_f0_carry_i_3_n_0,
      DI(0) => x_in(0),
      O(3) => sum_x_f0_carry_n_4,
      O(2) => sum_x_f0_carry_n_5,
      O(1) => sum_x_f0_carry_n_6,
      O(0) => sum_x_f0_carry_n_7,
      S(3) => sum_x_f0_carry_i_4_n_0,
      S(2) => sum_x_f0_carry_i_5_n_0,
      S(1) => sum_x_f0_carry_i_6_n_0,
      S(0) => sum_x_f0_carry_i_7_n_0
    );
\sum_x_f0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => sum_x_f0_carry_n_0,
      CO(3) => \sum_x_f0_carry__0_n_0\,
      CO(2) => \sum_x_f0_carry__0_n_1\,
      CO(1) => \sum_x_f0_carry__0_n_2\,
      CO(0) => \sum_x_f0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \sum_x_f0_carry__0_i_1_n_0\,
      DI(2) => \sum_x_f0_carry__0_i_2_n_0\,
      DI(1) => \sum_x_f0_carry__0_i_3_n_0\,
      DI(0) => \sum_x_f0_carry__0_i_4_n_0\,
      O(3) => \sum_x_f0_carry__0_n_4\,
      O(2) => \sum_x_f0_carry__0_n_5\,
      O(1) => \sum_x_f0_carry__0_n_6\,
      O(0) => \sum_x_f0_carry__0_n_7\,
      S(3) => \sum_x_f0_carry__0_i_5_n_0\,
      S(2) => \sum_x_f0_carry__0_i_6_n_0\,
      S(1) => \sum_x_f0_carry__0_i_7_n_0\,
      S(0) => \sum_x_f0_carry__0_i_8_n_0\
    );
\sum_x_f0_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(6),
      I1 => p_3_in(2),
      I2 => x_in(6),
      O => \sum_x_f0_carry__0_i_1_n_0\
    );
\sum_x_f0_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(5),
      I1 => p_3_in(1),
      I2 => x_in(5),
      O => \sum_x_f0_carry__0_i_2_n_0\
    );
\sum_x_f0_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(4),
      I1 => p_3_in(0),
      I2 => x_in(4),
      O => \sum_x_f0_carry__0_i_3_n_0\
    );
\sum_x_f0_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(3),
      I1 => \sum_x_f_reg_n_0_[3]\,
      I2 => x_in(3),
      O => \sum_x_f0_carry__0_i_4_n_0\
    );
\sum_x_f0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(7),
      I1 => p_3_in(3),
      I2 => x_in(7),
      I3 => \sum_x_f0_carry__0_i_1_n_0\,
      O => \sum_x_f0_carry__0_i_5_n_0\
    );
\sum_x_f0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(6),
      I1 => p_3_in(2),
      I2 => x_in(6),
      I3 => \sum_x_f0_carry__0_i_2_n_0\,
      O => \sum_x_f0_carry__0_i_6_n_0\
    );
\sum_x_f0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(5),
      I1 => p_3_in(1),
      I2 => x_in(5),
      I3 => \sum_x_f0_carry__0_i_3_n_0\,
      O => \sum_x_f0_carry__0_i_7_n_0\
    );
\sum_x_f0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(4),
      I1 => p_3_in(0),
      I2 => x_in(4),
      I3 => \sum_x_f0_carry__0_i_4_n_0\,
      O => \sum_x_f0_carry__0_i_8_n_0\
    );
\sum_x_f0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_x_f0_carry__0_n_0\,
      CO(3) => \sum_x_f0_carry__1_n_0\,
      CO(2) => \sum_x_f0_carry__1_n_1\,
      CO(1) => \sum_x_f0_carry__1_n_2\,
      CO(0) => \sum_x_f0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_x_f0_carry__1_i_1_n_0\,
      DI(2) => \sum_x_f0_carry__1_i_2_n_0\,
      DI(1) => \sum_x_f0_carry__1_i_3_n_0\,
      DI(0) => \sum_x_f0_carry__1_i_4_n_0\,
      O(3) => \sum_x_f0_carry__1_n_4\,
      O(2) => \sum_x_f0_carry__1_n_5\,
      O(1) => \sum_x_f0_carry__1_n_6\,
      O(0) => \sum_x_f0_carry__1_n_7\,
      S(3) => \sum_x_f0_carry__1_i_5_n_0\,
      S(2) => \sum_x_f0_carry__1_i_6_n_0\,
      S(1) => \sum_x_f0_carry__1_i_7_n_0\,
      S(0) => \sum_x_f0_carry__1_i_8_n_0\
    );
\sum_x_f0_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(10),
      I1 => p_3_in(6),
      I2 => x_in(10),
      O => \sum_x_f0_carry__1_i_1_n_0\
    );
\sum_x_f0_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(9),
      I1 => p_3_in(5),
      I2 => x_in(9),
      O => \sum_x_f0_carry__1_i_2_n_0\
    );
\sum_x_f0_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(8),
      I1 => p_3_in(4),
      I2 => x_in(8),
      O => \sum_x_f0_carry__1_i_3_n_0\
    );
\sum_x_f0_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(7),
      I1 => p_3_in(3),
      I2 => x_in(7),
      O => \sum_x_f0_carry__1_i_4_n_0\
    );
\sum_x_f0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8E71"
    )
        port map (
      I0 => x_in(10),
      I1 => p_3_in(6),
      I2 => sum_x_f2(10),
      I3 => p_3_in(7),
      O => \sum_x_f0_carry__1_i_5_n_0\
    );
\sum_x_f0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \sum_x_f0_carry__1_i_2_n_0\,
      I1 => sum_x_f2(10),
      I2 => p_3_in(6),
      I3 => x_in(10),
      O => \sum_x_f0_carry__1_i_6_n_0\
    );
\sum_x_f0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(9),
      I1 => p_3_in(5),
      I2 => x_in(9),
      I3 => \sum_x_f0_carry__1_i_3_n_0\,
      O => \sum_x_f0_carry__1_i_7_n_0\
    );
\sum_x_f0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(8),
      I1 => p_3_in(4),
      I2 => x_in(8),
      I3 => \sum_x_f0_carry__1_i_4_n_0\,
      O => \sum_x_f0_carry__1_i_8_n_0\
    );
\sum_x_f0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_x_f0_carry__1_n_0\,
      CO(3 downto 2) => \NLW_sum_x_f0_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \sum_x_f0_carry__2_n_2\,
      CO(0) => \sum_x_f0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => p_3_in(8 downto 7),
      O(3) => \NLW_sum_x_f0_carry__2_O_UNCONNECTED\(3),
      O(2) => \sum_x_f0_carry__2_n_5\,
      O(1) => \sum_x_f0_carry__2_n_6\,
      O(0) => \sum_x_f0_carry__2_n_7\,
      S(3) => '0',
      S(2) => \sum_x_f0_carry__2_i_1_n_0\,
      S(1) => \sum_x_f0_carry__2_i_2_n_0\,
      S(0) => \sum_x_f0_carry__2_i_3_n_0\
    );
\sum_x_f0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_3_in(9),
      I1 => p_3_in(10),
      O => \sum_x_f0_carry__2_i_1_n_0\
    );
\sum_x_f0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_3_in(8),
      I1 => p_3_in(9),
      O => \sum_x_f0_carry__2_i_2_n_0\
    );
\sum_x_f0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_3_in(7),
      I1 => p_3_in(8),
      O => \sum_x_f0_carry__2_i_3_n_0\
    );
sum_x_f0_carry_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(2),
      I1 => \sum_x_f_reg_n_0_[2]\,
      I2 => x_in(2),
      O => sum_x_f0_carry_i_1_n_0
    );
sum_x_f0_carry_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_x_f2(1),
      I1 => \sum_x_f_reg_n_0_[1]\,
      I2 => x_in(1),
      O => sum_x_f0_carry_i_2_n_0
    );
sum_x_f0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \sum_x_f_reg_n_0_[0]\,
      I1 => sum_x_f2(0),
      O => sum_x_f0_carry_i_3_n_0
    );
sum_x_f0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(3),
      I1 => \sum_x_f_reg_n_0_[3]\,
      I2 => x_in(3),
      I3 => sum_x_f0_carry_i_1_n_0,
      O => sum_x_f0_carry_i_4_n_0
    );
sum_x_f0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(2),
      I1 => \sum_x_f_reg_n_0_[2]\,
      I2 => x_in(2),
      I3 => sum_x_f0_carry_i_2_n_0,
      O => sum_x_f0_carry_i_5_n_0
    );
sum_x_f0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_x_f2(1),
      I1 => \sum_x_f_reg_n_0_[1]\,
      I2 => x_in(1),
      I3 => sum_x_f0_carry_i_3_n_0,
      O => sum_x_f0_carry_i_6_n_0
    );
sum_x_f0_carry_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \sum_x_f_reg_n_0_[0]\,
      I1 => sum_x_f2(0),
      I2 => x_in(0),
      O => sum_x_f0_carry_i_7_n_0
    );
\sum_x_f_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_x_f0_carry_n_7,
      Q => \sum_x_f_reg_n_0_[0]\,
      R => '0'
    );
\sum_x_f_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__1_n_5\,
      Q => p_3_in(6),
      R => '0'
    );
\sum_x_f_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__1_n_4\,
      Q => p_3_in(7),
      R => '0'
    );
\sum_x_f_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__2_n_7\,
      Q => p_3_in(8),
      R => '0'
    );
\sum_x_f_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__2_n_6\,
      Q => p_3_in(9),
      R => '0'
    );
\sum_x_f_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__2_n_5\,
      Q => p_3_in(10),
      R => '0'
    );
\sum_x_f_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_x_f0_carry_n_6,
      Q => \sum_x_f_reg_n_0_[1]\,
      R => '0'
    );
\sum_x_f_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_x_f0_carry_n_5,
      Q => \sum_x_f_reg_n_0_[2]\,
      R => '0'
    );
\sum_x_f_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_x_f0_carry_n_4,
      Q => \sum_x_f_reg_n_0_[3]\,
      R => '0'
    );
\sum_x_f_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__0_n_7\,
      Q => p_3_in(0),
      R => '0'
    );
\sum_x_f_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__0_n_6\,
      Q => p_3_in(1),
      R => '0'
    );
\sum_x_f_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__0_n_5\,
      Q => p_3_in(2),
      R => '0'
    );
\sum_x_f_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__0_n_4\,
      Q => p_3_in(3),
      R => '0'
    );
\sum_x_f_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__1_n_7\,
      Q => p_3_in(4),
      R => '0'
    );
\sum_x_f_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_x_f0_carry__1_n_6\,
      Q => p_3_in(5),
      R => '0'
    );
sum_y_f0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => sum_y_f0_carry_n_0,
      CO(2) => sum_y_f0_carry_n_1,
      CO(1) => sum_y_f0_carry_n_2,
      CO(0) => sum_y_f0_carry_n_3,
      CYINIT => '0',
      DI(3) => sum_y_f0_carry_i_1_n_0,
      DI(2) => sum_y_f0_carry_i_2_n_0,
      DI(1) => sum_y_f0_carry_i_3_n_0,
      DI(0) => y_in(0),
      O(3) => sum_y_f0_carry_n_4,
      O(2) => sum_y_f0_carry_n_5,
      O(1) => sum_y_f0_carry_n_6,
      O(0) => sum_y_f0_carry_n_7,
      S(3) => sum_y_f0_carry_i_4_n_0,
      S(2) => sum_y_f0_carry_i_5_n_0,
      S(1) => sum_y_f0_carry_i_6_n_0,
      S(0) => sum_y_f0_carry_i_7_n_0
    );
\sum_y_f0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => sum_y_f0_carry_n_0,
      CO(3) => \sum_y_f0_carry__0_n_0\,
      CO(2) => \sum_y_f0_carry__0_n_1\,
      CO(1) => \sum_y_f0_carry__0_n_2\,
      CO(0) => \sum_y_f0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \sum_y_f0_carry__0_i_1_n_0\,
      DI(2) => \sum_y_f0_carry__0_i_2_n_0\,
      DI(1) => \sum_y_f0_carry__0_i_3_n_0\,
      DI(0) => \sum_y_f0_carry__0_i_4_n_0\,
      O(3) => \sum_y_f0_carry__0_n_4\,
      O(2) => \sum_y_f0_carry__0_n_5\,
      O(1) => \sum_y_f0_carry__0_n_6\,
      O(0) => \sum_y_f0_carry__0_n_7\,
      S(3) => \sum_y_f0_carry__0_i_5_n_0\,
      S(2) => \sum_y_f0_carry__0_i_6_n_0\,
      S(1) => \sum_y_f0_carry__0_i_7_n_0\,
      S(0) => \sum_y_f0_carry__0_i_8_n_0\
    );
\sum_y_f0_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(6),
      I1 => p_1_in(2),
      I2 => y_in(6),
      O => \sum_y_f0_carry__0_i_1_n_0\
    );
\sum_y_f0_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(5),
      I1 => p_1_in(1),
      I2 => y_in(5),
      O => \sum_y_f0_carry__0_i_2_n_0\
    );
\sum_y_f0_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(4),
      I1 => p_1_in(0),
      I2 => y_in(4),
      O => \sum_y_f0_carry__0_i_3_n_0\
    );
\sum_y_f0_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(3),
      I1 => \sum_y_f_reg_n_0_[3]\,
      I2 => y_in(3),
      O => \sum_y_f0_carry__0_i_4_n_0\
    );
\sum_y_f0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(7),
      I1 => p_1_in(3),
      I2 => y_in(7),
      I3 => \sum_y_f0_carry__0_i_1_n_0\,
      O => \sum_y_f0_carry__0_i_5_n_0\
    );
\sum_y_f0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(6),
      I1 => p_1_in(2),
      I2 => y_in(6),
      I3 => \sum_y_f0_carry__0_i_2_n_0\,
      O => \sum_y_f0_carry__0_i_6_n_0\
    );
\sum_y_f0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(5),
      I1 => p_1_in(1),
      I2 => y_in(5),
      I3 => \sum_y_f0_carry__0_i_3_n_0\,
      O => \sum_y_f0_carry__0_i_7_n_0\
    );
\sum_y_f0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(4),
      I1 => p_1_in(0),
      I2 => y_in(4),
      I3 => \sum_y_f0_carry__0_i_4_n_0\,
      O => \sum_y_f0_carry__0_i_8_n_0\
    );
\sum_y_f0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_y_f0_carry__0_n_0\,
      CO(3) => \sum_y_f0_carry__1_n_0\,
      CO(2) => \sum_y_f0_carry__1_n_1\,
      CO(1) => \sum_y_f0_carry__1_n_2\,
      CO(0) => \sum_y_f0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_y_f0_carry__1_i_1_n_0\,
      DI(2) => \sum_y_f0_carry__1_i_2_n_0\,
      DI(1) => \sum_y_f0_carry__1_i_3_n_0\,
      DI(0) => \sum_y_f0_carry__1_i_4_n_0\,
      O(3) => \sum_y_f0_carry__1_n_4\,
      O(2) => \sum_y_f0_carry__1_n_5\,
      O(1) => \sum_y_f0_carry__1_n_6\,
      O(0) => \sum_y_f0_carry__1_n_7\,
      S(3) => \sum_y_f0_carry__1_i_5_n_0\,
      S(2) => \sum_y_f0_carry__1_i_6_n_0\,
      S(1) => \sum_y_f0_carry__1_i_7_n_0\,
      S(0) => \sum_y_f0_carry__1_i_8_n_0\
    );
\sum_y_f0_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(10),
      I1 => p_1_in(6),
      I2 => y_in(10),
      O => \sum_y_f0_carry__1_i_1_n_0\
    );
\sum_y_f0_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(9),
      I1 => p_1_in(5),
      I2 => y_in(9),
      O => \sum_y_f0_carry__1_i_2_n_0\
    );
\sum_y_f0_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(8),
      I1 => p_1_in(4),
      I2 => y_in(8),
      O => \sum_y_f0_carry__1_i_3_n_0\
    );
\sum_y_f0_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(7),
      I1 => p_1_in(3),
      I2 => y_in(7),
      O => \sum_y_f0_carry__1_i_4_n_0\
    );
\sum_y_f0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8E71"
    )
        port map (
      I0 => y_in(10),
      I1 => p_1_in(6),
      I2 => sum_y_f2(10),
      I3 => p_1_in(7),
      O => \sum_y_f0_carry__1_i_5_n_0\
    );
\sum_y_f0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \sum_y_f0_carry__1_i_2_n_0\,
      I1 => sum_y_f2(10),
      I2 => p_1_in(6),
      I3 => y_in(10),
      O => \sum_y_f0_carry__1_i_6_n_0\
    );
\sum_y_f0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(9),
      I1 => p_1_in(5),
      I2 => y_in(9),
      I3 => \sum_y_f0_carry__1_i_3_n_0\,
      O => \sum_y_f0_carry__1_i_7_n_0\
    );
\sum_y_f0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(8),
      I1 => p_1_in(4),
      I2 => y_in(8),
      I3 => \sum_y_f0_carry__1_i_4_n_0\,
      O => \sum_y_f0_carry__1_i_8_n_0\
    );
\sum_y_f0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_y_f0_carry__1_n_0\,
      CO(3 downto 2) => \NLW_sum_y_f0_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \sum_y_f0_carry__2_n_2\,
      CO(0) => \sum_y_f0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => p_1_in(8 downto 7),
      O(3) => \NLW_sum_y_f0_carry__2_O_UNCONNECTED\(3),
      O(2) => \sum_y_f0_carry__2_n_5\,
      O(1) => \sum_y_f0_carry__2_n_6\,
      O(0) => \sum_y_f0_carry__2_n_7\,
      S(3) => '0',
      S(2) => \sum_y_f0_carry__2_i_1_n_0\,
      S(1) => \sum_y_f0_carry__2_i_2_n_0\,
      S(0) => \sum_y_f0_carry__2_i_3_n_0\
    );
\sum_y_f0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_1_in(9),
      I1 => p_1_in(10),
      O => \sum_y_f0_carry__2_i_1_n_0\
    );
\sum_y_f0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_1_in(8),
      I1 => p_1_in(9),
      O => \sum_y_f0_carry__2_i_2_n_0\
    );
\sum_y_f0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_1_in(7),
      I1 => p_1_in(8),
      O => \sum_y_f0_carry__2_i_3_n_0\
    );
sum_y_f0_carry_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(2),
      I1 => \sum_y_f_reg_n_0_[2]\,
      I2 => y_in(2),
      O => sum_y_f0_carry_i_1_n_0
    );
sum_y_f0_carry_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => sum_y_f2(1),
      I1 => \sum_y_f_reg_n_0_[1]\,
      I2 => y_in(1),
      O => sum_y_f0_carry_i_2_n_0
    );
sum_y_f0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \sum_y_f_reg_n_0_[0]\,
      I1 => sum_y_f2(0),
      O => sum_y_f0_carry_i_3_n_0
    );
sum_y_f0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(3),
      I1 => \sum_y_f_reg_n_0_[3]\,
      I2 => y_in(3),
      I3 => sum_y_f0_carry_i_1_n_0,
      O => sum_y_f0_carry_i_4_n_0
    );
sum_y_f0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(2),
      I1 => \sum_y_f_reg_n_0_[2]\,
      I2 => y_in(2),
      I3 => sum_y_f0_carry_i_2_n_0,
      O => sum_y_f0_carry_i_5_n_0
    );
sum_y_f0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => sum_y_f2(1),
      I1 => \sum_y_f_reg_n_0_[1]\,
      I2 => y_in(1),
      I3 => sum_y_f0_carry_i_3_n_0,
      O => sum_y_f0_carry_i_6_n_0
    );
sum_y_f0_carry_i_7: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \sum_y_f_reg_n_0_[0]\,
      I1 => sum_y_f2(0),
      I2 => y_in(0),
      O => sum_y_f0_carry_i_7_n_0
    );
\sum_y_f_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_y_f0_carry_n_7,
      Q => \sum_y_f_reg_n_0_[0]\,
      R => '0'
    );
\sum_y_f_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__1_n_5\,
      Q => p_1_in(6),
      R => '0'
    );
\sum_y_f_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__1_n_4\,
      Q => p_1_in(7),
      R => '0'
    );
\sum_y_f_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__2_n_7\,
      Q => p_1_in(8),
      R => '0'
    );
\sum_y_f_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__2_n_6\,
      Q => p_1_in(9),
      R => '0'
    );
\sum_y_f_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__2_n_5\,
      Q => p_1_in(10),
      R => '0'
    );
\sum_y_f_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_y_f0_carry_n_6,
      Q => \sum_y_f_reg_n_0_[1]\,
      R => '0'
    );
\sum_y_f_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_y_f0_carry_n_5,
      Q => \sum_y_f_reg_n_0_[2]\,
      R => '0'
    );
\sum_y_f_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => sum_y_f0_carry_n_4,
      Q => \sum_y_f_reg_n_0_[3]\,
      R => '0'
    );
\sum_y_f_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__0_n_7\,
      Q => p_1_in(0),
      R => '0'
    );
\sum_y_f_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__0_n_6\,
      Q => p_1_in(1),
      R => '0'
    );
\sum_y_f_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__0_n_5\,
      Q => p_1_in(2),
      R => '0'
    );
\sum_y_f_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__0_n_4\,
      Q => p_1_in(3),
      R => '0'
    );
\sum_y_f_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__1_n_7\,
      Q => p_1_in(4),
      R => '0'
    );
\sum_y_f_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => pixelClk,
      CE => \fx[10]_i_2_n_0\,
      D => \sum_y_f0_carry__1_n_6\,
      Q => p_1_in(5),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity HDMI_bd_h_filter_0_0 is
  port (
    pixelClk : in STD_LOGIC;
    vid_pVSync : in STD_LOGIC;
    x_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    y_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found_in : in STD_LOGIC;
    x_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found_out : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of HDMI_bd_h_filter_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of HDMI_bd_h_filter_0_0 : entity is "HDMI_bd_h_filter_0_0,h_filter,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of HDMI_bd_h_filter_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of HDMI_bd_h_filter_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of HDMI_bd_h_filter_0_0 : entity is "h_filter,Vivado 2023.1";
end HDMI_bd_h_filter_0_0;

architecture STRUCTURE of HDMI_bd_h_filter_0_0 is
begin
U0: entity work.HDMI_bd_h_filter_0_0_h_filter
     port map (
      h_found_in => h_found_in,
      h_found_out => h_found_out,
      pixelClk => pixelClk,
      vid_pVSync => vid_pVSync,
      x_in(10 downto 0) => x_in(10 downto 0),
      x_out(10 downto 0) => x_out(10 downto 0),
      y_in(10 downto 0) => y_in(10 downto 0),
      y_out(10 downto 0) => y_out(10 downto 0)
    );
end STRUCTURE;
