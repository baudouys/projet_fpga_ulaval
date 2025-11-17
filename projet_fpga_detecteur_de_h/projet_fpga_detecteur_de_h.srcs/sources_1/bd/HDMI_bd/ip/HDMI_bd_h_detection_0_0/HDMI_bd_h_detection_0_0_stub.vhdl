-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Nov 17 14:12:47 2025
-- Host        : pcetu-197 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub -rename_top HDMI_bd_h_detection_0_0 -prefix
--               HDMI_bd_h_detection_0_0_ HDMI_bd_h_detection_0_0_stub.vhdl
-- Design      : HDMI_bd_h_detection_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HDMI_bd_h_detection_0_0 is
  Port ( 
    pixelClk : in STD_LOGIC;
    vid_pHSync : in STD_LOGIC;
    vid_pVSync : in STD_LOGIC;
    vid_pVDE : in STD_LOGIC;
    vid_pData : in STD_LOGIC_VECTOR ( 23 downto 0 );
    LED_R : out STD_LOGIC_VECTOR ( 1 downto 0 );
    LED_G : out STD_LOGIC_VECTOR ( 1 downto 0 );
    LED_B : out STD_LOGIC_VECTOR ( 1 downto 0 );
    LED_TEST : out STD_LOGIC_VECTOR ( 3 downto 0 );
    x : out STD_LOGIC_VECTOR ( 10 downto 0 );
    y : out STD_LOGIC_VECTOR ( 10 downto 0 );
    h_found : out STD_LOGIC
  );

end HDMI_bd_h_detection_0_0;

architecture stub of HDMI_bd_h_detection_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "pixelClk,vid_pHSync,vid_pVSync,vid_pVDE,vid_pData[23:0],LED_R[1:0],LED_G[1:0],LED_B[1:0],LED_TEST[3:0],x[10:0],y[10:0],h_found";
attribute x_core_info : string;
attribute x_core_info of stub : architecture is "h_detection,Vivado 2023.1";
begin
end;
