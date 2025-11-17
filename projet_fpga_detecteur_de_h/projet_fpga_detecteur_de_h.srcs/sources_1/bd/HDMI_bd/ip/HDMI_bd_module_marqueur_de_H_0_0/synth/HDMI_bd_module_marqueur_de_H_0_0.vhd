-- (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- (c) Copyright 2022-2025 Advanced Micro Devices, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of AMD and is protected under U.S. and international copyright
-- and other intellectual property laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- AMD, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) AMD shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or AMD had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- AMD products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of AMD products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: xilinx.com:module_ref:module_marqueur_de_H:1.0
-- IP Revision: 1

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY HDMI_bd_module_marqueur_de_H_0_0 IS
  PORT (
    h_found : IN STD_LOGIC;
    position_x : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    position_y : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    Data_in : IN STD_LOGIC_VECTOR(23 DOWNTO 0);
    Data_out : OUT STD_LOGIC_VECTOR(23 DOWNTO 0);
    vid_pVSync : IN STD_LOGIC;
    vid_pHSync : IN STD_LOGIC;
    vid_pVDE : IN STD_LOGIC;
    clk : IN STD_LOGIC
  );
END HDMI_bd_module_marqueur_de_H_0_0;

ARCHITECTURE HDMI_bd_module_marqueur_de_H_0_0_arch OF HDMI_bd_module_marqueur_de_H_0_0 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF HDMI_bd_module_marqueur_de_H_0_0_arch: ARCHITECTURE IS "yes";
  COMPONENT module_marqueur_de_H IS
    GENERIC (
      H_ACTIVE : INTEGER;
      V_ACTIVE : INTEGER;
      DOT_HALF_SIZE : INTEGER
    );
    PORT (
      h_found : IN STD_LOGIC;
      position_x : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      position_y : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      Data_in : IN STD_LOGIC_VECTOR(23 DOWNTO 0);
      Data_out : OUT STD_LOGIC_VECTOR(23 DOWNTO 0);
      vid_pVSync : IN STD_LOGIC;
      vid_pHSync : IN STD_LOGIC;
      vid_pVDE : IN STD_LOGIC;
      clk : IN STD_LOGIC
    );
  END COMPONENT module_marqueur_de_H;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF HDMI_bd_module_marqueur_de_H_0_0_arch: ARCHITECTURE IS "module_marqueur_de_H,Vivado 2023.1";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF HDMI_bd_module_marqueur_de_H_0_0_arch : ARCHITECTURE IS "HDMI_bd_module_marqueur_de_H_0_0,module_marqueur_de_H,{}";
  ATTRIBUTE CORE_GENERATION_INFO : STRING;
  ATTRIBUTE CORE_GENERATION_INFO OF HDMI_bd_module_marqueur_de_H_0_0_arch: ARCHITECTURE IS "HDMI_bd_module_marqueur_de_H_0_0,module_marqueur_de_H,{x_ipProduct=Vivado 2023.1,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=module_marqueur_de_H,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=MIXED,H_ACTIVE=1600,V_ACTIVE=1200,DOT_HALF_SIZE=5}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF HDMI_bd_module_marqueur_de_H_0_0_arch: ARCHITECTURE IS "module_ref";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER OF clk: SIGNAL IS "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN HDMI_bd_dvi2rgb_0_0_PixelClk, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF clk: SIGNAL IS "xilinx.com:signal:clock:1.0 clk CLK";
BEGIN
  U0 : module_marqueur_de_H
    GENERIC MAP (
      H_ACTIVE => 1600,
      V_ACTIVE => 1200,
      DOT_HALF_SIZE => 5
    )
    PORT MAP (
      h_found => h_found,
      position_x => position_x,
      position_y => position_y,
      Data_in => Data_in,
      Data_out => Data_out,
      vid_pVSync => vid_pVSync,
      vid_pHSync => vid_pHSync,
      vid_pVDE => vid_pVDE,
      clk => clk
    );
END HDMI_bd_module_marqueur_de_H_0_0_arch;
