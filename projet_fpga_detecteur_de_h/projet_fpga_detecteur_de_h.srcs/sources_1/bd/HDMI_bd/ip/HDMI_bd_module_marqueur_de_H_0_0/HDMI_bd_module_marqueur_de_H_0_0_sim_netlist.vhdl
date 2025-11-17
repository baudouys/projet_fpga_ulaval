-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Nov 17 14:42:00 2025
-- Host        : pcetu-197 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/MATR058/Desktop/ZYBO_HDMI_MGA_2018_2/project_1/project_1.srcs/sources_1/bd/HDMI_bd/ip/HDMI_bd_module_marqueur_de_H_0_0/HDMI_bd_module_marqueur_de_H_0_0_sim_netlist.vhdl
-- Design      : HDMI_bd_module_marqueur_de_H_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H is
  port (
    Data_out : out STD_LOGIC_VECTOR ( 23 downto 0 );
    h_found : in STD_LOGIC;
    position_x : in STD_LOGIC_VECTOR ( 10 downto 0 );
    clk : in STD_LOGIC;
    position_y : in STD_LOGIC_VECTOR ( 10 downto 0 );
    Data_in : in STD_LOGIC_VECTOR ( 23 downto 0 );
    vid_pVDE : in STD_LOGIC;
    vid_pVSync : in STD_LOGIC;
    vid_pHSync : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H : entity is "module_marqueur_de_H";
end HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H;

architecture STRUCTURE of HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H is
  signal Data_out0 : STD_LOGIC;
  signal draw_red : STD_LOGIC;
  signal draw_red10_in : STD_LOGIC;
  signal \draw_red1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \draw_red1_carry__0_n_3\ : STD_LOGIC;
  signal draw_red1_carry_i_10_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_1_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_2_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_3_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_4_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_5_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_6_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_7_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_8_n_0 : STD_LOGIC;
  signal draw_red1_carry_i_9_n_0 : STD_LOGIC;
  signal draw_red1_carry_n_0 : STD_LOGIC;
  signal draw_red1_carry_n_1 : STD_LOGIC;
  signal draw_red1_carry_n_2 : STD_LOGIC;
  signal draw_red1_carry_n_3 : STD_LOGIC;
  signal draw_red2 : STD_LOGIC;
  signal \draw_red2_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \draw_red2_carry__0_n_3\ : STD_LOGIC;
  signal draw_red2_carry_i_10_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_1_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_2_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_3_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_4_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_5_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_6_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_7_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_8_n_0 : STD_LOGIC;
  signal draw_red2_carry_i_9_n_0 : STD_LOGIC;
  signal draw_red2_carry_n_0 : STD_LOGIC;
  signal draw_red2_carry_n_1 : STD_LOGIC;
  signal draw_red2_carry_n_2 : STD_LOGIC;
  signal draw_red2_carry_n_3 : STD_LOGIC;
  signal draw_red3 : STD_LOGIC;
  signal draw_red31_in : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry__0_n_3\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_10_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_1_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_2_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_3_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_4_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_5_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_6_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_7_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_8_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_i_9_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_n_0\ : STD_LOGIC;
  signal \draw_red3__5_carry_n_1\ : STD_LOGIC;
  signal \draw_red3__5_carry_n_2\ : STD_LOGIC;
  signal \draw_red3__5_carry_n_3\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \draw_red3_carry__0_n_3\ : STD_LOGIC;
  signal draw_red3_carry_i_10_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_1_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_2_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_3_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_4_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_5_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_6_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_7_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_8_n_0 : STD_LOGIC;
  signal draw_red3_carry_i_9_n_0 : STD_LOGIC;
  signal draw_red3_carry_n_0 : STD_LOGIC;
  signal draw_red3_carry_n_1 : STD_LOGIC;
  signal draw_red3_carry_n_2 : STD_LOGIC;
  signal draw_red3_carry_n_3 : STD_LOGIC;
  signal draw_red_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 10 downto 1 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 10 downto 1 );
  signal pos_x_int : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal pos_y_int : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \x_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \x_count[10]_i_1_n_0\ : STD_LOGIC;
  signal \x_count[10]_i_3_n_0\ : STD_LOGIC;
  signal x_count_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \y_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \y_count[10]_i_2_n_0\ : STD_LOGIC;
  signal y_count_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal NLW_draw_red1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_draw_red1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_draw_red1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_draw_red2_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_draw_red2_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_draw_red2_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_draw_red3__5_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_draw_red3__5_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_draw_red3__5_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_draw_red3_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_draw_red3_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_draw_red3_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of draw_red1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \draw_red1_carry__0\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \draw_red1_carry__0_i_6\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of draw_red1_carry_i_10 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of draw_red1_carry_i_9 : label is "soft_lutpair12";
  attribute COMPARATOR_THRESHOLD of draw_red2_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \draw_red2_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \draw_red2_carry__0_i_6\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of draw_red2_carry_i_10 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of draw_red2_carry_i_9 : label is "soft_lutpair12";
  attribute COMPARATOR_THRESHOLD of \draw_red3__5_carry\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \draw_red3__5_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \draw_red3__5_carry__0_i_6\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \draw_red3__5_carry_i_10\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \draw_red3__5_carry_i_9\ : label is "soft_lutpair8";
  attribute COMPARATOR_THRESHOLD of draw_red3_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \draw_red3_carry__0\ : label is 11;
  attribute SOFT_HLUTNM of \draw_red3_carry__0_i_6\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of draw_red3_carry_i_10 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of draw_red3_carry_i_9 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \x_count[1]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \x_count[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \x_count[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \x_count[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \x_count[6]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \x_count[7]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \x_count[8]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \x_count[9]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \y_count[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \y_count[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \y_count[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \y_count[4]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \y_count[6]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \y_count[7]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \y_count[8]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \y_count[9]_i_1\ : label is "soft_lutpair3";
begin
\Data_out[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => draw_red,
      I1 => vid_pVDE,
      O => Data_out0
    );
\Data_out_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(0),
      Q => Data_out(0),
      R => Data_out0
    );
\Data_out_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(10),
      Q => Data_out(10),
      R => Data_out0
    );
\Data_out_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(11),
      Q => Data_out(11),
      R => Data_out0
    );
\Data_out_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(12),
      Q => Data_out(12),
      R => Data_out0
    );
\Data_out_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(13),
      Q => Data_out(13),
      R => Data_out0
    );
\Data_out_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(14),
      Q => Data_out(14),
      R => Data_out0
    );
\Data_out_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(15),
      Q => Data_out(15),
      R => Data_out0
    );
\Data_out_reg[16]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(16),
      Q => Data_out(16),
      S => Data_out0
    );
\Data_out_reg[17]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(17),
      Q => Data_out(17),
      S => Data_out0
    );
\Data_out_reg[18]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(18),
      Q => Data_out(18),
      S => Data_out0
    );
\Data_out_reg[19]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(19),
      Q => Data_out(19),
      S => Data_out0
    );
\Data_out_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(1),
      Q => Data_out(1),
      R => Data_out0
    );
\Data_out_reg[20]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(20),
      Q => Data_out(20),
      S => Data_out0
    );
\Data_out_reg[21]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(21),
      Q => Data_out(21),
      S => Data_out0
    );
\Data_out_reg[22]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(22),
      Q => Data_out(22),
      S => Data_out0
    );
\Data_out_reg[23]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(23),
      Q => Data_out(23),
      S => Data_out0
    );
\Data_out_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(2),
      Q => Data_out(2),
      R => Data_out0
    );
\Data_out_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(3),
      Q => Data_out(3),
      R => Data_out0
    );
\Data_out_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(4),
      Q => Data_out(4),
      R => Data_out0
    );
\Data_out_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(5),
      Q => Data_out(5),
      R => Data_out0
    );
\Data_out_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(6),
      Q => Data_out(6),
      R => Data_out0
    );
\Data_out_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(7),
      Q => Data_out(7),
      R => Data_out0
    );
\Data_out_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(8),
      Q => Data_out(8),
      R => Data_out0
    );
\Data_out_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Data_in(9),
      Q => Data_out(9),
      R => Data_out0
    );
draw_red1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => draw_red1_carry_n_0,
      CO(2) => draw_red1_carry_n_1,
      CO(1) => draw_red1_carry_n_2,
      CO(0) => draw_red1_carry_n_3,
      CYINIT => '1',
      DI(3) => draw_red1_carry_i_1_n_0,
      DI(2) => draw_red1_carry_i_2_n_0,
      DI(1) => draw_red1_carry_i_3_n_0,
      DI(0) => draw_red1_carry_i_4_n_0,
      O(3 downto 0) => NLW_draw_red1_carry_O_UNCONNECTED(3 downto 0),
      S(3) => draw_red1_carry_i_5_n_0,
      S(2) => draw_red1_carry_i_6_n_0,
      S(1) => draw_red1_carry_i_7_n_0,
      S(0) => draw_red1_carry_i_8_n_0
    );
\draw_red1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => draw_red1_carry_n_0,
      CO(3 downto 2) => \NLW_draw_red1_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => draw_red10_in,
      CO(0) => \draw_red1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \draw_red1_carry__0_i_1_n_0\,
      DI(0) => \draw_red1_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_draw_red1_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \draw_red1_carry__0_i_3_n_0\,
      S(0) => \draw_red1_carry__0_i_4_n_0\
    );
\draw_red1_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"75551000"
    )
        port map (
      I0 => y_count_reg(10),
      I1 => \draw_red1_carry__0_i_5_n_0\,
      I2 => pos_y_int(9),
      I3 => draw_red1_carry_i_9_n_0,
      I4 => pos_y_int(10),
      O => \draw_red1_carry__0_i_1_n_0\
    );
\draw_red1_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000AA6AA028FA7E"
    )
        port map (
      I0 => pos_y_int(9),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(8),
      I3 => \draw_red1_carry__0_i_6_n_0\,
      I4 => y_count_reg(9),
      I5 => y_count_reg(8),
      O => \draw_red1_carry__0_i_2_n_0\
    );
\draw_red1_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA6A5515"
    )
        port map (
      I0 => pos_y_int(10),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(9),
      I3 => \draw_red1_carry__0_i_5_n_0\,
      I4 => y_count_reg(10),
      O => \draw_red1_carry__0_i_3_n_0\
    );
\draw_red1_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A02850140A420581"
    )
        port map (
      I0 => pos_y_int(9),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(8),
      I3 => \draw_red1_carry__0_i_6_n_0\,
      I4 => y_count_reg(9),
      I5 => y_count_reg(8),
      O => \draw_red1_carry__0_i_4_n_0\
    );
\draw_red1_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => pos_y_int(7),
      I1 => pos_y_int(5),
      I2 => pos_y_int(3),
      I3 => pos_y_int(4),
      I4 => pos_y_int(6),
      I5 => pos_y_int(8),
      O => \draw_red1_carry__0_i_5_n_0\
    );
\draw_red1_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => pos_y_int(6),
      I1 => pos_y_int(4),
      I2 => pos_y_int(3),
      I3 => pos_y_int(5),
      I4 => pos_y_int(7),
      O => \draw_red1_carry__0_i_6_n_0\
    );
draw_red1_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000AA6AA028FA7E"
    )
        port map (
      I0 => pos_y_int(7),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(6),
      I3 => draw_red1_carry_i_10_n_0,
      I4 => y_count_reg(7),
      I5 => y_count_reg(6),
      O => draw_red1_carry_i_1_n_0
    );
draw_red1_carry_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => pos_y_int(4),
      I1 => pos_y_int(3),
      I2 => pos_y_int(5),
      O => draw_red1_carry_i_10_n_0
    );
draw_red1_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00006AAA28A07EFA"
    )
        port map (
      I0 => pos_y_int(5),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(4),
      I3 => pos_y_int(3),
      I4 => y_count_reg(5),
      I5 => y_count_reg(4),
      O => draw_red1_carry_i_2_n_0
    );
draw_red1_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000556A402AD57F"
    )
        port map (
      I0 => pos_y_int(3),
      I1 => pos_y_int(1),
      I2 => pos_y_int(0),
      I3 => pos_y_int(2),
      I4 => y_count_reg(3),
      I5 => y_count_reg(2),
      O => draw_red1_carry_i_3_n_0
    );
draw_red1_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0627"
    )
        port map (
      I0 => pos_y_int(1),
      I1 => pos_y_int(0),
      I2 => y_count_reg(1),
      I3 => y_count_reg(0),
      O => draw_red1_carry_i_4_n_0
    );
draw_red1_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A02850140A420581"
    )
        port map (
      I0 => pos_y_int(7),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(6),
      I3 => draw_red1_carry_i_10_n_0,
      I4 => y_count_reg(7),
      I5 => y_count_reg(6),
      O => draw_red1_carry_i_5_n_0
    );
draw_red1_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"28A01450420A8105"
    )
        port map (
      I0 => pos_y_int(5),
      I1 => draw_red1_carry_i_9_n_0,
      I2 => pos_y_int(4),
      I3 => pos_y_int(3),
      I4 => y_count_reg(5),
      I5 => y_count_reg(4),
      O => draw_red1_carry_i_6_n_0
    );
draw_red1_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2814148214821482"
    )
        port map (
      I0 => y_count_reg(2),
      I1 => y_count_reg(3),
      I2 => pos_y_int(3),
      I3 => pos_y_int(2),
      I4 => pos_y_int(0),
      I5 => pos_y_int(1),
      O => draw_red1_carry_i_7_n_0
    );
draw_red1_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1842"
    )
        port map (
      I0 => y_count_reg(0),
      I1 => y_count_reg(1),
      I2 => pos_y_int(0),
      I3 => pos_y_int(1),
      O => draw_red1_carry_i_8_n_0
    );
draw_red1_carry_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => pos_y_int(1),
      I1 => pos_y_int(0),
      I2 => pos_y_int(2),
      O => draw_red1_carry_i_9_n_0
    );
draw_red2_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => draw_red2_carry_n_0,
      CO(2) => draw_red2_carry_n_1,
      CO(1) => draw_red2_carry_n_2,
      CO(0) => draw_red2_carry_n_3,
      CYINIT => '1',
      DI(3) => draw_red2_carry_i_1_n_0,
      DI(2) => draw_red2_carry_i_2_n_0,
      DI(1) => draw_red2_carry_i_3_n_0,
      DI(0) => draw_red2_carry_i_4_n_0,
      O(3 downto 0) => NLW_draw_red2_carry_O_UNCONNECTED(3 downto 0),
      S(3) => draw_red2_carry_i_5_n_0,
      S(2) => draw_red2_carry_i_6_n_0,
      S(1) => draw_red2_carry_i_7_n_0,
      S(0) => draw_red2_carry_i_8_n_0
    );
\draw_red2_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => draw_red2_carry_n_0,
      CO(3 downto 2) => \NLW_draw_red2_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => draw_red2,
      CO(0) => \draw_red2_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \draw_red2_carry__0_i_1_n_0\,
      DI(0) => \draw_red2_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_draw_red2_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \draw_red2_carry__0_i_3_n_0\,
      S(0) => \draw_red2_carry__0_i_4_n_0\
    );
\draw_red2_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0008AAAE"
    )
        port map (
      I0 => y_count_reg(10),
      I1 => draw_red2_carry_i_9_n_0,
      I2 => \draw_red2_carry__0_i_5_n_0\,
      I3 => pos_y_int(9),
      I4 => pos_y_int(10),
      O => \draw_red2_carry__0_i_1_n_0\
    );
\draw_red2_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7E77141156550000"
    )
        port map (
      I0 => pos_y_int(9),
      I1 => pos_y_int(8),
      I2 => \draw_red2_carry__0_i_6_n_0\,
      I3 => draw_red2_carry_i_9_n_0,
      I4 => y_count_reg(9),
      I5 => y_count_reg(8),
      O => \draw_red2_carry__0_i_2_n_0\
    );
\draw_red2_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8AA5655"
    )
        port map (
      I0 => pos_y_int(10),
      I1 => pos_y_int(9),
      I2 => \draw_red2_carry__0_i_5_n_0\,
      I3 => draw_red2_carry_i_9_n_0,
      I4 => y_count_reg(10),
      O => \draw_red2_carry__0_i_3_n_0\
    );
\draw_red2_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_y_int(9),
      I1 => pos_y_int(8),
      I2 => \draw_red2_carry__0_i_6_n_0\,
      I3 => draw_red2_carry_i_9_n_0,
      I4 => y_count_reg(9),
      I5 => y_count_reg(8),
      O => \draw_red2_carry__0_i_4_n_0\
    );
\draw_red2_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => pos_y_int(7),
      I1 => pos_y_int(5),
      I2 => pos_y_int(3),
      I3 => pos_y_int(4),
      I4 => pos_y_int(6),
      I5 => pos_y_int(8),
      O => \draw_red2_carry__0_i_5_n_0\
    );
\draw_red2_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => pos_y_int(6),
      I1 => pos_y_int(4),
      I2 => pos_y_int(3),
      I3 => pos_y_int(5),
      I4 => pos_y_int(7),
      O => \draw_red2_carry__0_i_6_n_0\
    );
draw_red2_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08AAAEF30008AAA2"
    )
        port map (
      I0 => y_count_reg(7),
      I1 => draw_red2_carry_i_9_n_0,
      I2 => draw_red2_carry_i_10_n_0,
      I3 => pos_y_int(6),
      I4 => pos_y_int(7),
      I5 => y_count_reg(6),
      O => draw_red2_carry_i_1_n_0
    );
draw_red2_carry_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => pos_y_int(4),
      I1 => pos_y_int(3),
      I2 => pos_y_int(5),
      O => draw_red2_carry_i_10_n_0
    );
draw_red2_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08AAAEF30008AAA2"
    )
        port map (
      I0 => y_count_reg(5),
      I1 => draw_red2_carry_i_9_n_0,
      I2 => pos_y_int(3),
      I3 => pos_y_int(4),
      I4 => pos_y_int(5),
      I5 => y_count_reg(4),
      O => draw_red2_carry_i_2_n_0
    );
draw_red2_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAABCCC2222A8880"
    )
        port map (
      I0 => y_count_reg(3),
      I1 => pos_y_int(2),
      I2 => pos_y_int(0),
      I3 => pos_y_int(1),
      I4 => pos_y_int(3),
      I5 => y_count_reg(2),
      O => draw_red2_carry_i_3_n_0
    );
draw_red2_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AC28"
    )
        port map (
      I0 => y_count_reg(1),
      I1 => pos_y_int(0),
      I2 => pos_y_int(1),
      I3 => y_count_reg(0),
      O => draw_red2_carry_i_4_n_0
    );
draw_red2_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_y_int(7),
      I1 => pos_y_int(6),
      I2 => draw_red2_carry_i_10_n_0,
      I3 => draw_red2_carry_i_9_n_0,
      I4 => y_count_reg(7),
      I5 => y_count_reg(6),
      O => draw_red2_carry_i_5_n_0
    );
draw_red2_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_y_int(5),
      I1 => pos_y_int(4),
      I2 => pos_y_int(3),
      I3 => draw_red2_carry_i_9_n_0,
      I4 => y_count_reg(5),
      I5 => y_count_reg(4),
      O => draw_red2_carry_i_6_n_0
    );
draw_red2_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4141412828282814"
    )
        port map (
      I0 => y_count_reg(2),
      I1 => y_count_reg(3),
      I2 => pos_y_int(3),
      I3 => pos_y_int(1),
      I4 => pos_y_int(0),
      I5 => pos_y_int(2),
      O => draw_red2_carry_i_7_n_0
    );
draw_red2_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4218"
    )
        port map (
      I0 => y_count_reg(0),
      I1 => y_count_reg(1),
      I2 => pos_y_int(0),
      I3 => pos_y_int(1),
      O => draw_red2_carry_i_8_n_0
    );
draw_red2_carry_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => pos_y_int(1),
      I1 => pos_y_int(0),
      I2 => pos_y_int(2),
      O => draw_red2_carry_i_9_n_0
    );
\draw_red3__5_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \draw_red3__5_carry_n_0\,
      CO(2) => \draw_red3__5_carry_n_1\,
      CO(1) => \draw_red3__5_carry_n_2\,
      CO(0) => \draw_red3__5_carry_n_3\,
      CYINIT => '1',
      DI(3) => \draw_red3__5_carry_i_1_n_0\,
      DI(2) => \draw_red3__5_carry_i_2_n_0\,
      DI(1) => \draw_red3__5_carry_i_3_n_0\,
      DI(0) => \draw_red3__5_carry_i_4_n_0\,
      O(3 downto 0) => \NLW_draw_red3__5_carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \draw_red3__5_carry_i_5_n_0\,
      S(2) => \draw_red3__5_carry_i_6_n_0\,
      S(1) => \draw_red3__5_carry_i_7_n_0\,
      S(0) => \draw_red3__5_carry_i_8_n_0\
    );
\draw_red3__5_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \draw_red3__5_carry_n_0\,
      CO(3 downto 2) => \NLW_draw_red3__5_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => draw_red31_in,
      CO(0) => \draw_red3__5_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \draw_red3__5_carry__0_i_1_n_0\,
      DI(0) => \draw_red3__5_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_draw_red3__5_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \draw_red3__5_carry__0_i_3_n_0\,
      S(0) => \draw_red3__5_carry__0_i_4_n_0\
    );
\draw_red3__5_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0008AAAE"
    )
        port map (
      I0 => x_count_reg(10),
      I1 => \draw_red3__5_carry_i_9_n_0\,
      I2 => \draw_red3__5_carry__0_i_5_n_0\,
      I3 => pos_x_int(9),
      I4 => pos_x_int(10),
      O => \draw_red3__5_carry__0_i_1_n_0\
    );
\draw_red3__5_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7E77141156550000"
    )
        port map (
      I0 => pos_x_int(9),
      I1 => pos_x_int(8),
      I2 => \draw_red3__5_carry__0_i_6_n_0\,
      I3 => \draw_red3__5_carry_i_9_n_0\,
      I4 => x_count_reg(9),
      I5 => x_count_reg(8),
      O => \draw_red3__5_carry__0_i_2_n_0\
    );
\draw_red3__5_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8AA5655"
    )
        port map (
      I0 => pos_x_int(10),
      I1 => pos_x_int(9),
      I2 => \draw_red3__5_carry__0_i_5_n_0\,
      I3 => \draw_red3__5_carry_i_9_n_0\,
      I4 => x_count_reg(10),
      O => \draw_red3__5_carry__0_i_3_n_0\
    );
\draw_red3__5_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_x_int(9),
      I1 => pos_x_int(8),
      I2 => \draw_red3__5_carry__0_i_6_n_0\,
      I3 => \draw_red3__5_carry_i_9_n_0\,
      I4 => x_count_reg(9),
      I5 => x_count_reg(8),
      O => \draw_red3__5_carry__0_i_4_n_0\
    );
\draw_red3__5_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => pos_x_int(7),
      I1 => pos_x_int(5),
      I2 => pos_x_int(3),
      I3 => pos_x_int(4),
      I4 => pos_x_int(6),
      I5 => pos_x_int(8),
      O => \draw_red3__5_carry__0_i_5_n_0\
    );
\draw_red3__5_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => pos_x_int(6),
      I1 => pos_x_int(4),
      I2 => pos_x_int(3),
      I3 => pos_x_int(5),
      I4 => pos_x_int(7),
      O => \draw_red3__5_carry__0_i_6_n_0\
    );
\draw_red3__5_carry_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08AAAEF30008AAA2"
    )
        port map (
      I0 => x_count_reg(7),
      I1 => \draw_red3__5_carry_i_9_n_0\,
      I2 => \draw_red3__5_carry_i_10_n_0\,
      I3 => pos_x_int(6),
      I4 => pos_x_int(7),
      I5 => x_count_reg(6),
      O => \draw_red3__5_carry_i_1_n_0\
    );
\draw_red3__5_carry_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => pos_x_int(4),
      I1 => pos_x_int(3),
      I2 => pos_x_int(5),
      O => \draw_red3__5_carry_i_10_n_0\
    );
\draw_red3__5_carry_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"08AAAEF30008AAA2"
    )
        port map (
      I0 => x_count_reg(5),
      I1 => \draw_red3__5_carry_i_9_n_0\,
      I2 => pos_x_int(3),
      I3 => pos_x_int(4),
      I4 => pos_x_int(5),
      I5 => x_count_reg(4),
      O => \draw_red3__5_carry_i_2_n_0\
    );
\draw_red3__5_carry_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAABCCC2222A8880"
    )
        port map (
      I0 => x_count_reg(3),
      I1 => pos_x_int(2),
      I2 => pos_x_int(0),
      I3 => pos_x_int(1),
      I4 => pos_x_int(3),
      I5 => x_count_reg(2),
      O => \draw_red3__5_carry_i_3_n_0\
    );
\draw_red3__5_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AC28"
    )
        port map (
      I0 => x_count_reg(1),
      I1 => pos_x_int(0),
      I2 => pos_x_int(1),
      I3 => x_count_reg(0),
      O => \draw_red3__5_carry_i_4_n_0\
    );
\draw_red3__5_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_x_int(7),
      I1 => pos_x_int(6),
      I2 => \draw_red3__5_carry_i_10_n_0\,
      I3 => \draw_red3__5_carry_i_9_n_0\,
      I4 => x_count_reg(7),
      I5 => x_count_reg(6),
      O => \draw_red3__5_carry_i_5_n_0\
    );
\draw_red3__5_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8188424428221411"
    )
        port map (
      I0 => pos_x_int(5),
      I1 => pos_x_int(4),
      I2 => pos_x_int(3),
      I3 => \draw_red3__5_carry_i_9_n_0\,
      I4 => x_count_reg(5),
      I5 => x_count_reg(4),
      O => \draw_red3__5_carry_i_6_n_0\
    );
\draw_red3__5_carry_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4141412828282814"
    )
        port map (
      I0 => x_count_reg(2),
      I1 => x_count_reg(3),
      I2 => pos_x_int(3),
      I3 => pos_x_int(1),
      I4 => pos_x_int(0),
      I5 => pos_x_int(2),
      O => \draw_red3__5_carry_i_7_n_0\
    );
\draw_red3__5_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4218"
    )
        port map (
      I0 => x_count_reg(0),
      I1 => x_count_reg(1),
      I2 => pos_x_int(0),
      I3 => pos_x_int(1),
      O => \draw_red3__5_carry_i_8_n_0\
    );
\draw_red3__5_carry_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => pos_x_int(1),
      I1 => pos_x_int(0),
      I2 => pos_x_int(2),
      O => \draw_red3__5_carry_i_9_n_0\
    );
draw_red3_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => draw_red3_carry_n_0,
      CO(2) => draw_red3_carry_n_1,
      CO(1) => draw_red3_carry_n_2,
      CO(0) => draw_red3_carry_n_3,
      CYINIT => '1',
      DI(3) => draw_red3_carry_i_1_n_0,
      DI(2) => draw_red3_carry_i_2_n_0,
      DI(1) => draw_red3_carry_i_3_n_0,
      DI(0) => draw_red3_carry_i_4_n_0,
      O(3 downto 0) => NLW_draw_red3_carry_O_UNCONNECTED(3 downto 0),
      S(3) => draw_red3_carry_i_5_n_0,
      S(2) => draw_red3_carry_i_6_n_0,
      S(1) => draw_red3_carry_i_7_n_0,
      S(0) => draw_red3_carry_i_8_n_0
    );
\draw_red3_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => draw_red3_carry_n_0,
      CO(3 downto 2) => \NLW_draw_red3_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => draw_red3,
      CO(0) => \draw_red3_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \draw_red3_carry__0_i_1_n_0\,
      DI(0) => \draw_red3_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_draw_red3_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \draw_red3_carry__0_i_3_n_0\,
      S(0) => \draw_red3_carry__0_i_4_n_0\
    );
\draw_red3_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"75551000"
    )
        port map (
      I0 => x_count_reg(10),
      I1 => \draw_red3_carry__0_i_5_n_0\,
      I2 => pos_x_int(9),
      I3 => draw_red3_carry_i_9_n_0,
      I4 => pos_x_int(10),
      O => \draw_red3_carry__0_i_1_n_0\
    );
\draw_red3_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000AA6AA028FA7E"
    )
        port map (
      I0 => pos_x_int(9),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(8),
      I3 => \draw_red3_carry__0_i_6_n_0\,
      I4 => x_count_reg(9),
      I5 => x_count_reg(8),
      O => \draw_red3_carry__0_i_2_n_0\
    );
\draw_red3_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA6A5515"
    )
        port map (
      I0 => pos_x_int(10),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(9),
      I3 => \draw_red3_carry__0_i_5_n_0\,
      I4 => x_count_reg(10),
      O => \draw_red3_carry__0_i_3_n_0\
    );
\draw_red3_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A02850140A420581"
    )
        port map (
      I0 => pos_x_int(9),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(8),
      I3 => \draw_red3_carry__0_i_6_n_0\,
      I4 => x_count_reg(9),
      I5 => x_count_reg(8),
      O => \draw_red3_carry__0_i_4_n_0\
    );
\draw_red3_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => pos_x_int(7),
      I1 => pos_x_int(5),
      I2 => pos_x_int(3),
      I3 => pos_x_int(4),
      I4 => pos_x_int(6),
      I5 => pos_x_int(8),
      O => \draw_red3_carry__0_i_5_n_0\
    );
\draw_red3_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => pos_x_int(6),
      I1 => pos_x_int(4),
      I2 => pos_x_int(3),
      I3 => pos_x_int(5),
      I4 => pos_x_int(7),
      O => \draw_red3_carry__0_i_6_n_0\
    );
draw_red3_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000AA6AA028FA7E"
    )
        port map (
      I0 => pos_x_int(7),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(6),
      I3 => draw_red3_carry_i_10_n_0,
      I4 => x_count_reg(7),
      I5 => x_count_reg(6),
      O => draw_red3_carry_i_1_n_0
    );
draw_red3_carry_i_10: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => pos_x_int(4),
      I1 => pos_x_int(3),
      I2 => pos_x_int(5),
      O => draw_red3_carry_i_10_n_0
    );
draw_red3_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00006AAA28A07EFA"
    )
        port map (
      I0 => pos_x_int(5),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(4),
      I3 => pos_x_int(3),
      I4 => x_count_reg(5),
      I5 => x_count_reg(4),
      O => draw_red3_carry_i_2_n_0
    );
draw_red3_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000556A402AD57F"
    )
        port map (
      I0 => pos_x_int(3),
      I1 => pos_x_int(1),
      I2 => pos_x_int(0),
      I3 => pos_x_int(2),
      I4 => x_count_reg(3),
      I5 => x_count_reg(2),
      O => draw_red3_carry_i_3_n_0
    );
draw_red3_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0627"
    )
        port map (
      I0 => pos_x_int(1),
      I1 => pos_x_int(0),
      I2 => x_count_reg(1),
      I3 => x_count_reg(0),
      O => draw_red3_carry_i_4_n_0
    );
draw_red3_carry_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A02850140A420581"
    )
        port map (
      I0 => pos_x_int(7),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(6),
      I3 => draw_red3_carry_i_10_n_0,
      I4 => x_count_reg(7),
      I5 => x_count_reg(6),
      O => draw_red3_carry_i_5_n_0
    );
draw_red3_carry_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"28A01450420A8105"
    )
        port map (
      I0 => pos_x_int(5),
      I1 => draw_red3_carry_i_9_n_0,
      I2 => pos_x_int(4),
      I3 => pos_x_int(3),
      I4 => x_count_reg(5),
      I5 => x_count_reg(4),
      O => draw_red3_carry_i_6_n_0
    );
draw_red3_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2814148214821482"
    )
        port map (
      I0 => x_count_reg(2),
      I1 => x_count_reg(3),
      I2 => pos_x_int(3),
      I3 => pos_x_int(2),
      I4 => pos_x_int(0),
      I5 => pos_x_int(1),
      O => draw_red3_carry_i_7_n_0
    );
draw_red3_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1842"
    )
        port map (
      I0 => x_count_reg(0),
      I1 => x_count_reg(1),
      I2 => pos_x_int(0),
      I3 => pos_x_int(1),
      O => draw_red3_carry_i_8_n_0
    );
draw_red3_carry_i_9: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => pos_x_int(1),
      I1 => pos_x_int(0),
      I2 => pos_x_int(2),
      O => draw_red3_carry_i_9_n_0
    );
draw_red_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => draw_red2,
      I1 => draw_red3,
      I2 => draw_red31_in,
      I3 => draw_red10_in,
      I4 => h_found,
      I5 => vid_pVDE,
      O => draw_red_i_1_n_0
    );
draw_red_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => draw_red_i_1_n_0,
      Q => draw_red,
      R => '0'
    );
\pos_x_int_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(0),
      Q => pos_x_int(0),
      R => '0'
    );
\pos_x_int_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(10),
      Q => pos_x_int(10),
      R => '0'
    );
\pos_x_int_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(1),
      Q => pos_x_int(1),
      R => '0'
    );
\pos_x_int_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(2),
      Q => pos_x_int(2),
      R => '0'
    );
\pos_x_int_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(3),
      Q => pos_x_int(3),
      R => '0'
    );
\pos_x_int_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(4),
      Q => pos_x_int(4),
      R => '0'
    );
\pos_x_int_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(5),
      Q => pos_x_int(5),
      R => '0'
    );
\pos_x_int_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(6),
      Q => pos_x_int(6),
      R => '0'
    );
\pos_x_int_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(7),
      Q => pos_x_int(7),
      R => '0'
    );
\pos_x_int_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(8),
      Q => pos_x_int(8),
      R => '0'
    );
\pos_x_int_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_x(9),
      Q => pos_x_int(9),
      R => '0'
    );
\pos_y_int_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(0),
      Q => pos_y_int(0),
      R => '0'
    );
\pos_y_int_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(10),
      Q => pos_y_int(10),
      R => '0'
    );
\pos_y_int_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(1),
      Q => pos_y_int(1),
      R => '0'
    );
\pos_y_int_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(2),
      Q => pos_y_int(2),
      R => '0'
    );
\pos_y_int_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(3),
      Q => pos_y_int(3),
      R => '0'
    );
\pos_y_int_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(4),
      Q => pos_y_int(4),
      R => '0'
    );
\pos_y_int_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(5),
      Q => pos_y_int(5),
      R => '0'
    );
\pos_y_int_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(6),
      Q => pos_y_int(6),
      R => '0'
    );
\pos_y_int_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(7),
      Q => pos_y_int(7),
      R => '0'
    );
\pos_y_int_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(8),
      Q => pos_y_int(8),
      R => '0'
    );
\pos_y_int_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => h_found,
      D => position_y(9),
      Q => pos_y_int(9),
      R => '0'
    );
\x_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => x_count_reg(0),
      O => \x_count[0]_i_1_n_0\
    );
\x_count[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => vid_pVSync,
      I1 => vid_pHSync,
      O => \x_count[10]_i_1_n_0\
    );
\x_count[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \x_count[10]_i_3_n_0\,
      I1 => x_count_reg(9),
      I2 => x_count_reg(8),
      I3 => x_count_reg(7),
      I4 => x_count_reg(6),
      I5 => x_count_reg(10),
      O => p_0_in(10)
    );
\x_count[10]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => x_count_reg(5),
      I1 => x_count_reg(4),
      I2 => x_count_reg(0),
      I3 => x_count_reg(1),
      I4 => x_count_reg(2),
      I5 => x_count_reg(3),
      O => \x_count[10]_i_3_n_0\
    );
\x_count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => x_count_reg(0),
      I1 => x_count_reg(1),
      O => p_0_in(1)
    );
\x_count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => x_count_reg(1),
      I1 => x_count_reg(0),
      I2 => x_count_reg(2),
      O => p_0_in(2)
    );
\x_count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => x_count_reg(2),
      I1 => x_count_reg(0),
      I2 => x_count_reg(1),
      I3 => x_count_reg(3),
      O => p_0_in(3)
    );
\x_count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => x_count_reg(0),
      I1 => x_count_reg(1),
      I2 => x_count_reg(2),
      I3 => x_count_reg(3),
      I4 => x_count_reg(4),
      O => p_0_in(4)
    );
\x_count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => x_count_reg(4),
      I1 => x_count_reg(3),
      I2 => x_count_reg(2),
      I3 => x_count_reg(1),
      I4 => x_count_reg(0),
      I5 => x_count_reg(5),
      O => p_0_in(5)
    );
\x_count[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \x_count[10]_i_3_n_0\,
      I1 => x_count_reg(6),
      O => p_0_in(6)
    );
\x_count[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => x_count_reg(6),
      I1 => \x_count[10]_i_3_n_0\,
      I2 => x_count_reg(7),
      O => p_0_in(7)
    );
\x_count[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \x_count[10]_i_3_n_0\,
      I1 => x_count_reg(6),
      I2 => x_count_reg(7),
      I3 => x_count_reg(8),
      O => p_0_in(8)
    );
\x_count[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \x_count[10]_i_3_n_0\,
      I1 => x_count_reg(7),
      I2 => x_count_reg(6),
      I3 => x_count_reg(8),
      I4 => x_count_reg(9),
      O => p_0_in(9)
    );
\x_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => \x_count[0]_i_1_n_0\,
      Q => x_count_reg(0),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(10),
      Q => x_count_reg(10),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(1),
      Q => x_count_reg(1),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(2),
      Q => x_count_reg(2),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(3),
      Q => x_count_reg(3),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(4),
      Q => x_count_reg(4),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(5),
      Q => x_count_reg(5),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(6),
      Q => x_count_reg(6),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(7),
      Q => x_count_reg(7),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(8),
      Q => x_count_reg(8),
      R => \x_count[10]_i_1_n_0\
    );
\x_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vid_pVDE,
      D => p_0_in(9),
      Q => x_count_reg(9),
      R => \x_count[10]_i_1_n_0\
    );
\y_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => y_count_reg(0),
      O => \y_count[0]_i_1_n_0\
    );
\y_count[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \y_count[10]_i_2_n_0\,
      I1 => y_count_reg(9),
      I2 => y_count_reg(8),
      I3 => y_count_reg(7),
      I4 => y_count_reg(6),
      I5 => y_count_reg(10),
      O => \p_0_in__0\(10)
    );
\y_count[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => y_count_reg(5),
      I1 => y_count_reg(4),
      I2 => y_count_reg(0),
      I3 => y_count_reg(1),
      I4 => y_count_reg(2),
      I5 => y_count_reg(3),
      O => \y_count[10]_i_2_n_0\
    );
\y_count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => y_count_reg(0),
      I1 => y_count_reg(1),
      O => \p_0_in__0\(1)
    );
\y_count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => y_count_reg(1),
      I1 => y_count_reg(0),
      I2 => y_count_reg(2),
      O => \p_0_in__0\(2)
    );
\y_count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => y_count_reg(2),
      I1 => y_count_reg(0),
      I2 => y_count_reg(1),
      I3 => y_count_reg(3),
      O => \p_0_in__0\(3)
    );
\y_count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => y_count_reg(0),
      I1 => y_count_reg(1),
      I2 => y_count_reg(2),
      I3 => y_count_reg(3),
      I4 => y_count_reg(4),
      O => \p_0_in__0\(4)
    );
\y_count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => y_count_reg(4),
      I1 => y_count_reg(3),
      I2 => y_count_reg(2),
      I3 => y_count_reg(1),
      I4 => y_count_reg(0),
      I5 => y_count_reg(5),
      O => \p_0_in__0\(5)
    );
\y_count[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y_count[10]_i_2_n_0\,
      I1 => y_count_reg(6),
      O => \p_0_in__0\(6)
    );
\y_count[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => y_count_reg(6),
      I1 => \y_count[10]_i_2_n_0\,
      I2 => y_count_reg(7),
      O => \p_0_in__0\(7)
    );
\y_count[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \y_count[10]_i_2_n_0\,
      I1 => y_count_reg(6),
      I2 => y_count_reg(7),
      I3 => y_count_reg(8),
      O => \p_0_in__0\(8)
    );
\y_count[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \y_count[10]_i_2_n_0\,
      I1 => y_count_reg(7),
      I2 => y_count_reg(6),
      I3 => y_count_reg(8),
      I4 => y_count_reg(9),
      O => \p_0_in__0\(9)
    );
\y_count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \y_count[0]_i_1_n_0\,
      Q => y_count_reg(0),
      R => vid_pVSync
    );
\y_count_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(10),
      Q => y_count_reg(10),
      R => vid_pVSync
    );
\y_count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(1),
      Q => y_count_reg(1),
      R => vid_pVSync
    );
\y_count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(2),
      Q => y_count_reg(2),
      R => vid_pVSync
    );
\y_count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(3),
      Q => y_count_reg(3),
      R => vid_pVSync
    );
\y_count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(4),
      Q => y_count_reg(4),
      R => vid_pVSync
    );
\y_count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(5),
      Q => y_count_reg(5),
      R => vid_pVSync
    );
\y_count_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(6),
      Q => y_count_reg(6),
      R => vid_pVSync
    );
\y_count_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(7),
      Q => y_count_reg(7),
      R => vid_pVSync
    );
\y_count_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(8),
      Q => y_count_reg(8),
      R => vid_pVSync
    );
\y_count_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => vid_pHSync,
      CE => '1',
      D => \p_0_in__0\(9),
      Q => y_count_reg(9),
      R => vid_pVSync
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity HDMI_bd_module_marqueur_de_H_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of HDMI_bd_module_marqueur_de_H_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of HDMI_bd_module_marqueur_de_H_0_0 : entity is "HDMI_bd_module_marqueur_de_H_0_0,module_marqueur_de_H,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of HDMI_bd_module_marqueur_de_H_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of HDMI_bd_module_marqueur_de_H_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of HDMI_bd_module_marqueur_de_H_0_0 : entity is "module_marqueur_de_H,Vivado 2023.1";
end HDMI_bd_module_marqueur_de_H_0_0;

architecture STRUCTURE of HDMI_bd_module_marqueur_de_H_0_0 is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN HDMI_bd_dvi2rgb_0_0_PixelClk, INSERT_VIP 0";
begin
U0: entity work.HDMI_bd_module_marqueur_de_H_0_0_module_marqueur_de_H
     port map (
      Data_in(23 downto 0) => Data_in(23 downto 0),
      Data_out(23 downto 0) => Data_out(23 downto 0),
      clk => clk,
      h_found => h_found,
      position_x(10 downto 0) => position_x(10 downto 0),
      position_y(10 downto 0) => position_y(10 downto 0),
      vid_pHSync => vid_pHSync,
      vid_pVDE => vid_pVDE,
      vid_pVSync => vid_pVSync
    );
end STRUCTURE;
