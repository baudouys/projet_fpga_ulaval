-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Nov 17 15:19:22 2025
-- Host        : pcetu-197 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/MATR058/Desktop/projet-fpga/projet_fpga_detecteur_de_h/projet_fpga_detecteur_de_h.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_h_filter_0_0/HDMI_bd_h_filter_0_0_stub.vhdl
-- Design      : HDMI_bd_h_filter_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HDMI_bd_h_filter_0_0 is
  Port ( 
    pixelClk : in STD_LOGIC;
    vid_pVSync : in STD_LOGIC;
    x_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    y_in : in STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found_in : in STD_LOGIC;
    x_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y_out : out STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found_out : out STD_LOGIC
  );

end HDMI_bd_h_filter_0_0;

architecture stub of HDMI_bd_h_filter_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pixelClk,vid_pVSync,x_in[10:0],y_in[10:0],h_found_in,x_out[10:0],y_out[10:0],h_found_out";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "h_filter,Vivado 2023.1";
begin
end;
