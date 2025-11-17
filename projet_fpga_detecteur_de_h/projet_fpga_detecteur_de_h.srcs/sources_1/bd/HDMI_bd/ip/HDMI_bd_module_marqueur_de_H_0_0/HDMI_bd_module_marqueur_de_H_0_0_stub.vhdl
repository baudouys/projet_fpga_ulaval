-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Nov 17 14:42:00 2025
-- Host        : pcetu-197 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/MATR058/Desktop/ZYBO_HDMI_MGA_2018_2/project_1/project_1.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_module_marqueur_de_H_0_0/HDMI_bd_module_marqueur_de_H_0_0_stub.vhdl
-- Design      : HDMI_bd_module_marqueur_de_H_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HDMI_bd_module_marqueur_de_H_0_0 is
  Port ( 
    h_found : in STD_LOGIC;
    position_x : in STD_LOGIC_VECTOR ( 10 downto 0 );
    position_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    Data_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    Data_out : out STD_LOGIC_VECTOR ( 23 downto 0 );
    vid_pVSync : in STD_LOGIC;
    vid_pHSync : in STD_LOGIC;
    vid_pVDE : in STD_LOGIC;
    clk : in STD_LOGIC
  );

end HDMI_bd_module_marqueur_de_H_0_0;

architecture stub of HDMI_bd_module_marqueur_de_H_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "h_found,position_x[10:0],position_y[10:0],Data_in[23:0],Data_out[23:0],vid_pVSync,vid_pHSync,vid_pVDE,clk";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "module_marqueur_de_H,Vivado 2023.1";
begin
end;
