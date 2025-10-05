-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 32-bit"
-- VERSION "Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Full Version"

-- DATE "12/02/2024 10:09:18"

-- 
-- Device: Altera EP2C35F672C6 Package FBGA672
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEII;
LIBRARY IEEE;
USE CYCLONEII.CYCLONEII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	cpu IS
    PORT (
	id : OUT std_logic_vector(0 TO 6);
	\In\ : IN std_logic;
	Clk : IN std_logic;
	InB : OUT std_logic_vector(0 TO 6);
	En : IN std_logic;
	A : IN std_logic_vector(7 DOWNTO 0);
	B : IN std_logic_vector(7 DOWNTO 0);
	opps : OUT std_logic_vector(15 DOWNTO 0);
	RA : OUT std_logic_vector(0 TO 6);
	RB : OUT std_logic_vector(0 TO 6)
	);
END cpu;

-- Design Ports Information
-- id[0]	=>  Location: PIN_L3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[1]	=>  Location: PIN_L2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[2]	=>  Location: PIN_L9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[3]	=>  Location: PIN_L6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[4]	=>  Location: PIN_L7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[5]	=>  Location: PIN_P9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- id[6]	=>  Location: PIN_N9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[0]	=>  Location: PIN_AB23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[1]	=>  Location: PIN_V22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[2]	=>  Location: PIN_AC25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[3]	=>  Location: PIN_AC26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[4]	=>  Location: PIN_AB26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[5]	=>  Location: PIN_AB25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- InB[6]	=>  Location: PIN_Y24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[15]	=>  Location: PIN_AC16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[14]	=>  Location: PIN_U20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[13]	=>  Location: PIN_AD10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[12]	=>  Location: PIN_F11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[11]	=>  Location: PIN_U17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[10]	=>  Location: PIN_V17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[9]	=>  Location: PIN_V9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[8]	=>  Location: PIN_A20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[7]	=>  Location: PIN_AE12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[6]	=>  Location: PIN_Y12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[5]	=>  Location: PIN_AD12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[4]	=>  Location: PIN_AF13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[3]	=>  Location: PIN_U12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[2]	=>  Location: PIN_V11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[1]	=>  Location: PIN_AE13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- opps[0]	=>  Location: PIN_AA12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[0]	=>  Location: PIN_AF10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[1]	=>  Location: PIN_AB12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[2]	=>  Location: PIN_AC12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[3]	=>  Location: PIN_AD11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[4]	=>  Location: PIN_AE11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[5]	=>  Location: PIN_V14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RA[6]	=>  Location: PIN_V13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[0]	=>  Location: PIN_V20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[1]	=>  Location: PIN_V21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[2]	=>  Location: PIN_W21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[3]	=>  Location: PIN_Y22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[4]	=>  Location: PIN_AA24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[5]	=>  Location: PIN_AA23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- RB[6]	=>  Location: PIN_AB24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
-- En	=>  Location: PIN_N25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- In	=>  Location: PIN_N26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- Clk	=>  Location: PIN_W26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[7]	=>  Location: PIN_A13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[7]	=>  Location: PIN_V2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[6]	=>  Location: PIN_B13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[6]	=>  Location: PIN_V1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[5]	=>  Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[5]	=>  Location: PIN_U4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[4]	=>  Location: PIN_AC13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[4]	=>  Location: PIN_U3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[3]	=>  Location: PIN_AD13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[3]	=>  Location: PIN_T7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[2]	=>  Location: PIN_AF14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[2]	=>  Location: PIN_P2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[1]	=>  Location: PIN_AE14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[1]	=>  Location: PIN_P1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- B[0]	=>  Location: PIN_P25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- A[0]	=>  Location: PIN_N1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default


ARCHITECTURE structure OF cpu IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_id : std_logic_vector(0 TO 6);
SIGNAL \ww_In\ : std_logic;
SIGNAL ww_Clk : std_logic;
SIGNAL ww_InB : std_logic_vector(0 TO 6);
SIGNAL ww_En : std_logic;
SIGNAL ww_A : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_B : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_opps : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_RA : std_logic_vector(0 TO 6);
SIGNAL ww_RB : std_logic_vector(0 TO 6);
SIGNAL \inst5|Equal1~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst1|Mux15~0clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Clk~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \En~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst5|Add0~8_combout\ : std_logic;
SIGNAL \inst5|Add0~10_combout\ : std_logic;
SIGNAL \inst5|Add0~13\ : std_logic;
SIGNAL \inst5|Add0~14_combout\ : std_logic;
SIGNAL \inst5|Add0~15\ : std_logic;
SIGNAL \inst5|Add1~4_combout\ : std_logic;
SIGNAL \inst5|Add1~8_combout\ : std_logic;
SIGNAL \inst5|Add1~10_combout\ : std_logic;
SIGNAL \inst5|Add1~13\ : std_logic;
SIGNAL \inst5|Add1~14_combout\ : std_logic;
SIGNAL \inst5|Add1~15\ : std_logic;
SIGNAL \inst5|Add0~16_combout\ : std_logic;
SIGNAL \inst5|Add1~18_combout\ : std_logic;
SIGNAL \inst5|Add1~16_combout\ : std_logic;
SIGNAL \inst5|Result~0_combout\ : std_logic;
SIGNAL \inst5|Selector0~3_combout\ : std_logic;
SIGNAL \inst5|Selector8~5_combout\ : std_logic;
SIGNAL \inst5|Selector8~6_combout\ : std_logic;
SIGNAL \inst5|Add1~20_combout\ : std_logic;
SIGNAL \inst5|Add1~24_combout\ : std_logic;
SIGNAL \inst5|Add1~25_combout\ : std_logic;
SIGNAL \Clk~combout\ : std_logic;
SIGNAL \Clk~clk_delay_ctrl_clkout\ : std_logic;
SIGNAL \Clk~clkctrl_outclk\ : std_logic;
SIGNAL \inst10|Q[7]~feeder_combout\ : std_logic;
SIGNAL \inst15|Q[3]~feeder_combout\ : std_logic;
SIGNAL \In~combout\ : std_logic;
SIGNAL \inst13|Selector0~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s0~regout\ : std_logic;
SIGNAL \inst13|Selector1~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s1~regout\ : std_logic;
SIGNAL \inst13|Selector2~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s2~regout\ : std_logic;
SIGNAL \inst13|Selector3~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s3~regout\ : std_logic;
SIGNAL \inst13|Selector4~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s4~regout\ : std_logic;
SIGNAL \inst13|Selector5~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s5~regout\ : std_logic;
SIGNAL \inst13|Selector6~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s6~regout\ : std_logic;
SIGNAL \inst13|Selector7~0_combout\ : std_logic;
SIGNAL \inst13|yfsm.s7~regout\ : std_logic;
SIGNAL \inst13|WideOr3~combout\ : std_logic;
SIGNAL \inst13|WideOr4~combout\ : std_logic;
SIGNAL \inst4|Mux0~4_combout\ : std_logic;
SIGNAL \inst4|Mux1~4_combout\ : std_logic;
SIGNAL \inst4|Mux2~0_combout\ : std_logic;
SIGNAL \inst4|Mux3~4_combout\ : std_logic;
SIGNAL \inst4|Mux4~4_combout\ : std_logic;
SIGNAL \inst4|Mux5~0_combout\ : std_logic;
SIGNAL \inst4|Mux6~0_combout\ : std_logic;
SIGNAL \inst13|WideOr2~combout\ : std_logic;
SIGNAL \inst13|WideOr0~0_combout\ : std_logic;
SIGNAL \inst5|Selector0~2_combout\ : std_logic;
SIGNAL \inst1|Mux15~0_combout\ : std_logic;
SIGNAL \inst1|Mux15~0clkctrl_outclk\ : std_logic;
SIGNAL \inst5|neg~0_combout\ : std_logic;
SIGNAL \inst13|WideOr0~1_combout\ : std_logic;
SIGNAL \En~combout\ : std_logic;
SIGNAL \inst1|Mux8~0_combout\ : std_logic;
SIGNAL \inst1|Mux9~0_combout\ : std_logic;
SIGNAL \inst1|Mux10~0_combout\ : std_logic;
SIGNAL \inst1|Mux11~0_combout\ : std_logic;
SIGNAL \inst1|Mux12~0_combout\ : std_logic;
SIGNAL \inst1|Mux13~0_combout\ : std_logic;
SIGNAL \inst5|Equal1~0_combout\ : std_logic;
SIGNAL \inst1|Mux15~1_combout\ : std_logic;
SIGNAL \En~clkctrl_outclk\ : std_logic;
SIGNAL \inst5|Selector1~0_combout\ : std_logic;
SIGNAL \inst15|Q[1]~feeder_combout\ : std_logic;
SIGNAL \inst5|Equal1~0clkctrl_outclk\ : std_logic;
SIGNAL \inst5|Add1~1\ : std_logic;
SIGNAL \inst5|Add1~2_combout\ : std_logic;
SIGNAL \inst5|Add0~1\ : std_logic;
SIGNAL \inst5|Add0~2_combout\ : std_logic;
SIGNAL \inst5|Add1~21_combout\ : std_logic;
SIGNAL \inst5|Selector1~1_combout\ : std_logic;
SIGNAL \inst13|WideOr2~0_combout\ : std_logic;
SIGNAL \inst5|Selector1~6_combout\ : std_logic;
SIGNAL \inst5|Selector3~1_combout\ : std_logic;
SIGNAL \inst5|Selector3~0_combout\ : std_logic;
SIGNAL \inst5|Selector1~4_combout\ : std_logic;
SIGNAL \inst5|Selector1~2_combout\ : std_logic;
SIGNAL \inst5|Add1~0_combout\ : std_logic;
SIGNAL \inst5|Add1~17_combout\ : std_logic;
SIGNAL \inst5|Add2~1\ : std_logic;
SIGNAL \inst5|Add2~2_combout\ : std_logic;
SIGNAL \inst5|Selector1~3_combout\ : std_logic;
SIGNAL \inst5|Selector1~5_combout\ : std_logic;
SIGNAL \inst5|Selector1~7_combout\ : std_logic;
SIGNAL \inst5|Add0~0_combout\ : std_logic;
SIGNAL \inst5|Selector0~10_combout\ : std_logic;
SIGNAL \inst5|Selector0~8_combout\ : std_logic;
SIGNAL \inst5|Selector0~4_combout\ : std_logic;
SIGNAL \inst5|Add2~0_combout\ : std_logic;
SIGNAL \inst5|Selector0~5_combout\ : std_logic;
SIGNAL \inst5|Selector0~6_combout\ : std_logic;
SIGNAL \inst5|Selector0~7_combout\ : std_logic;
SIGNAL \inst5|Selector0~9_combout\ : std_logic;
SIGNAL \inst5|Add0~3\ : std_logic;
SIGNAL \inst5|Add0~5\ : std_logic;
SIGNAL \inst5|Add0~6_combout\ : std_logic;
SIGNAL \inst5|Add1~3\ : std_logic;
SIGNAL \inst5|Add1~5\ : std_logic;
SIGNAL \inst5|Add1~6_combout\ : std_logic;
SIGNAL \inst5|Add1~23_combout\ : std_logic;
SIGNAL \inst5|Selector3~2_combout\ : std_logic;
SIGNAL \inst5|Selector3~3_combout\ : std_logic;
SIGNAL \inst5|Selector3~6_combout\ : std_logic;
SIGNAL \inst5|Add0~4_combout\ : std_logic;
SIGNAL \inst5|Add1~22_combout\ : std_logic;
SIGNAL \inst5|Add2~3\ : std_logic;
SIGNAL \inst5|Add2~5\ : std_logic;
SIGNAL \inst5|Add2~6_combout\ : std_logic;
SIGNAL \inst5|Selector3~4_combout\ : std_logic;
SIGNAL \inst5|Selector3~5_combout\ : std_logic;
SIGNAL \inst5|Selector3~7_combout\ : std_logic;
SIGNAL \inst5|Selector2~0_combout\ : std_logic;
SIGNAL \inst5|Selector2~1_combout\ : std_logic;
SIGNAL \inst5|Selector2~4_combout\ : std_logic;
SIGNAL \inst5|Add2~4_combout\ : std_logic;
SIGNAL \inst5|Selector2~2_combout\ : std_logic;
SIGNAL \inst5|Selector2~3_combout\ : std_logic;
SIGNAL \inst5|Selector2~5_combout\ : std_logic;
SIGNAL \inst2|Mux0~0_combout\ : std_logic;
SIGNAL \inst2|Mux1~0_combout\ : std_logic;
SIGNAL \inst2|Mux2~0_combout\ : std_logic;
SIGNAL \inst2|Mux3~0_combout\ : std_logic;
SIGNAL \inst2|Mux4~0_combout\ : std_logic;
SIGNAL \inst2|Mux5~0_combout\ : std_logic;
SIGNAL \inst2|Mux6~0_combout\ : std_logic;
SIGNAL \inst5|Add2~7\ : std_logic;
SIGNAL \inst5|Add2~8_combout\ : std_logic;
SIGNAL \inst5|Selector5~0_combout\ : std_logic;
SIGNAL \inst5|Selector5~1_combout\ : std_logic;
SIGNAL \inst5|Selector5~3_combout\ : std_logic;
SIGNAL \inst5|Selector5~2_combout\ : std_logic;
SIGNAL \inst5|Selector5~4_combout\ : std_logic;
SIGNAL \inst5|Selector5~5_combout\ : std_logic;
SIGNAL \inst5|Selector5~6_combout\ : std_logic;
SIGNAL \inst5|Selector5~7_combout\ : std_logic;
SIGNAL \inst5|Add1~7\ : std_logic;
SIGNAL \inst5|Add1~9\ : std_logic;
SIGNAL \inst5|Add1~11\ : std_logic;
SIGNAL \inst5|Add1~12_combout\ : std_logic;
SIGNAL \inst5|Add0~7\ : std_logic;
SIGNAL \inst5|Add0~9\ : std_logic;
SIGNAL \inst5|Add0~11\ : std_logic;
SIGNAL \inst5|Add0~12_combout\ : std_logic;
SIGNAL \inst5|Add1~26_combout\ : std_logic;
SIGNAL \inst5|Add2~9\ : std_logic;
SIGNAL \inst5|Add2~11\ : std_logic;
SIGNAL \inst5|Add2~12_combout\ : std_logic;
SIGNAL \inst5|Selector7~0_combout\ : std_logic;
SIGNAL \inst5|Selector7~5_combout\ : std_logic;
SIGNAL \inst5|Selector7~6_combout\ : std_logic;
SIGNAL \inst5|Selector7~1_combout\ : std_logic;
SIGNAL \inst5|Selector7~3_combout\ : std_logic;
SIGNAL \inst5|Selector7~2_combout\ : std_logic;
SIGNAL \inst5|Selector7~4_combout\ : std_logic;
SIGNAL \inst5|Selector7~7_combout\ : std_logic;
SIGNAL \inst5|Selector6~5_combout\ : std_logic;
SIGNAL \inst5|Selector6~6_combout\ : std_logic;
SIGNAL \inst5|Selector6~2_combout\ : std_logic;
SIGNAL \inst5|Selector6~1_combout\ : std_logic;
SIGNAL \inst5|Selector6~3_combout\ : std_logic;
SIGNAL \inst5|Selector6~4_combout\ : std_logic;
SIGNAL \inst5|Add2~10_combout\ : std_logic;
SIGNAL \inst5|Selector6~0_combout\ : std_logic;
SIGNAL \inst5|Selector6~7_combout\ : std_logic;
SIGNAL \inst5|Selector8~1_combout\ : std_logic;
SIGNAL \inst5|Selector8~3_combout\ : std_logic;
SIGNAL \inst5|Selector8~2_combout\ : std_logic;
SIGNAL \inst5|Selector8~4_combout\ : std_logic;
SIGNAL \inst5|Add2~13\ : std_logic;
SIGNAL \inst5|Add2~14_combout\ : std_logic;
SIGNAL \inst5|Selector8~0_combout\ : std_logic;
SIGNAL \inst5|Selector8~7_combout\ : std_logic;
SIGNAL \inst3|Mux0~0_combout\ : std_logic;
SIGNAL \inst3|Mux1~0_combout\ : std_logic;
SIGNAL \inst3|Mux2~0_combout\ : std_logic;
SIGNAL \inst3|Mux3~0_combout\ : std_logic;
SIGNAL \inst3|Mux4~0_combout\ : std_logic;
SIGNAL \inst3|Mux5~0_combout\ : std_logic;
SIGNAL \inst3|Mux6~0_combout\ : std_logic;
SIGNAL \inst13|student_id\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \inst5|Sum\ : std_logic_vector(8 DOWNTO 0);
SIGNAL \inst5|Result\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \inst5|B_MOD\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \inst10|Q\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \inst15|Q\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \B~combout\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \A~combout\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \inst3|ALT_INV_Mux6~0_combout\ : std_logic;
SIGNAL \inst2|ALT_INV_Mux6~0_combout\ : std_logic;
SIGNAL \inst5|ALT_INV_neg~0_combout\ : std_logic;
SIGNAL \inst4|ALT_INV_Mux5~0_combout\ : std_logic;

BEGIN

id <= ww_id;
\ww_In\ <= \In\;
ww_Clk <= Clk;
InB <= ww_InB;
ww_En <= En;
ww_A <= A;
ww_B <= B;
opps <= ww_opps;
RA <= ww_RA;
RB <= ww_RB;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\inst5|Equal1~0clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \inst5|Equal1~0_combout\);

\inst1|Mux15~0clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \inst1|Mux15~0_combout\);

\Clk~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \Clk~clk_delay_ctrl_clkout\);

\En~clkctrl_INCLK_bus\ <= (gnd & gnd & gnd & \En~combout\);
\inst3|ALT_INV_Mux6~0_combout\ <= NOT \inst3|Mux6~0_combout\;
\inst2|ALT_INV_Mux6~0_combout\ <= NOT \inst2|Mux6~0_combout\;
\inst5|ALT_INV_neg~0_combout\ <= NOT \inst5|neg~0_combout\;
\inst4|ALT_INV_Mux5~0_combout\ <= NOT \inst4|Mux5~0_combout\;

-- Location: LCCOMB_X32_Y12_N20
\inst5|Add0~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~8_combout\ = ((\inst10|Q\(4) $ (\inst15|Q\(4) $ (!\inst5|Add0~7\)))) # (GND)
-- \inst5|Add0~9\ = CARRY((\inst10|Q\(4) & ((\inst15|Q\(4)) # (!\inst5|Add0~7\))) # (!\inst10|Q\(4) & (\inst15|Q\(4) & !\inst5|Add0~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(4),
	datab => \inst15|Q\(4),
	datad => VCC,
	cin => \inst5|Add0~7\,
	combout => \inst5|Add0~8_combout\,
	cout => \inst5|Add0~9\);

-- Location: LCCOMB_X32_Y12_N22
\inst5|Add0~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~10_combout\ = (\inst10|Q\(5) & ((\inst15|Q\(5) & (\inst5|Add0~9\ & VCC)) # (!\inst15|Q\(5) & (!\inst5|Add0~9\)))) # (!\inst10|Q\(5) & ((\inst15|Q\(5) & (!\inst5|Add0~9\)) # (!\inst15|Q\(5) & ((\inst5|Add0~9\) # (GND)))))
-- \inst5|Add0~11\ = CARRY((\inst10|Q\(5) & (!\inst15|Q\(5) & !\inst5|Add0~9\)) # (!\inst10|Q\(5) & ((!\inst5|Add0~9\) # (!\inst15|Q\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(5),
	datab => \inst15|Q\(5),
	datad => VCC,
	cin => \inst5|Add0~9\,
	combout => \inst5|Add0~10_combout\,
	cout => \inst5|Add0~11\);

-- Location: LCCOMB_X32_Y12_N24
\inst5|Add0~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~12_combout\ = ((\inst10|Q\(6) $ (\inst15|Q\(6) $ (!\inst5|Add0~11\)))) # (GND)
-- \inst5|Add0~13\ = CARRY((\inst10|Q\(6) & ((\inst15|Q\(6)) # (!\inst5|Add0~11\))) # (!\inst10|Q\(6) & (\inst15|Q\(6) & !\inst5|Add0~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(6),
	datab => \inst15|Q\(6),
	datad => VCC,
	cin => \inst5|Add0~11\,
	combout => \inst5|Add0~12_combout\,
	cout => \inst5|Add0~13\);

-- Location: LCCOMB_X32_Y12_N26
\inst5|Add0~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~14_combout\ = (\inst10|Q\(7) & ((\inst15|Q\(7) & (\inst5|Add0~13\ & VCC)) # (!\inst15|Q\(7) & (!\inst5|Add0~13\)))) # (!\inst10|Q\(7) & ((\inst15|Q\(7) & (!\inst5|Add0~13\)) # (!\inst15|Q\(7) & ((\inst5|Add0~13\) # (GND)))))
-- \inst5|Add0~15\ = CARRY((\inst10|Q\(7) & (!\inst15|Q\(7) & !\inst5|Add0~13\)) # (!\inst10|Q\(7) & ((!\inst5|Add0~13\) # (!\inst15|Q\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(7),
	datab => \inst15|Q\(7),
	datad => VCC,
	cin => \inst5|Add0~13\,
	combout => \inst5|Add0~14_combout\,
	cout => \inst5|Add0~15\);

-- Location: LCCOMB_X31_Y12_N16
\inst5|Add1~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~4_combout\ = ((\inst10|Q\(2) $ (\inst5|B_MOD\(2) $ (!\inst5|Add1~3\)))) # (GND)
-- \inst5|Add1~5\ = CARRY((\inst10|Q\(2) & ((\inst5|B_MOD\(2)) # (!\inst5|Add1~3\))) # (!\inst10|Q\(2) & (\inst5|B_MOD\(2) & !\inst5|Add1~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(2),
	datab => \inst5|B_MOD\(2),
	datad => VCC,
	cin => \inst5|Add1~3\,
	combout => \inst5|Add1~4_combout\,
	cout => \inst5|Add1~5\);

-- Location: LCCOMB_X31_Y12_N20
\inst5|Add1~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~8_combout\ = ((\inst10|Q\(4) $ (\inst5|B_MOD\(4) $ (!\inst5|Add1~7\)))) # (GND)
-- \inst5|Add1~9\ = CARRY((\inst10|Q\(4) & ((\inst5|B_MOD\(4)) # (!\inst5|Add1~7\))) # (!\inst10|Q\(4) & (\inst5|B_MOD\(4) & !\inst5|Add1~7\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(4),
	datab => \inst5|B_MOD\(4),
	datad => VCC,
	cin => \inst5|Add1~7\,
	combout => \inst5|Add1~8_combout\,
	cout => \inst5|Add1~9\);

-- Location: LCCOMB_X31_Y12_N22
\inst5|Add1~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~10_combout\ = (\inst10|Q\(5) & ((\inst5|B_MOD\(5) & (\inst5|Add1~9\ & VCC)) # (!\inst5|B_MOD\(5) & (!\inst5|Add1~9\)))) # (!\inst10|Q\(5) & ((\inst5|B_MOD\(5) & (!\inst5|Add1~9\)) # (!\inst5|B_MOD\(5) & ((\inst5|Add1~9\) # (GND)))))
-- \inst5|Add1~11\ = CARRY((\inst10|Q\(5) & (!\inst5|B_MOD\(5) & !\inst5|Add1~9\)) # (!\inst10|Q\(5) & ((!\inst5|Add1~9\) # (!\inst5|B_MOD\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(5),
	datab => \inst5|B_MOD\(5),
	datad => VCC,
	cin => \inst5|Add1~9\,
	combout => \inst5|Add1~10_combout\,
	cout => \inst5|Add1~11\);

-- Location: LCCOMB_X31_Y12_N24
\inst5|Add1~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~12_combout\ = ((\inst5|B_MOD\(6) $ (\inst10|Q\(6) $ (!\inst5|Add1~11\)))) # (GND)
-- \inst5|Add1~13\ = CARRY((\inst5|B_MOD\(6) & ((\inst10|Q\(6)) # (!\inst5|Add1~11\))) # (!\inst5|B_MOD\(6) & (\inst10|Q\(6) & !\inst5|Add1~11\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(6),
	datab => \inst10|Q\(6),
	datad => VCC,
	cin => \inst5|Add1~11\,
	combout => \inst5|Add1~12_combout\,
	cout => \inst5|Add1~13\);

-- Location: LCCOMB_X31_Y12_N26
\inst5|Add1~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~14_combout\ = (\inst5|B_MOD\(7) & ((\inst10|Q\(7) & (\inst5|Add1~13\ & VCC)) # (!\inst10|Q\(7) & (!\inst5|Add1~13\)))) # (!\inst5|B_MOD\(7) & ((\inst10|Q\(7) & (!\inst5|Add1~13\)) # (!\inst10|Q\(7) & ((\inst5|Add1~13\) # (GND)))))
-- \inst5|Add1~15\ = CARRY((\inst5|B_MOD\(7) & (!\inst10|Q\(7) & !\inst5|Add1~13\)) # (!\inst5|B_MOD\(7) & ((!\inst5|Add1~13\) # (!\inst10|Q\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(7),
	datab => \inst10|Q\(7),
	datad => VCC,
	cin => \inst5|Add1~13\,
	combout => \inst5|Add1~14_combout\,
	cout => \inst5|Add1~15\);

-- Location: LCCOMB_X32_Y12_N28
\inst5|Add0~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~16_combout\ = !\inst5|Add0~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \inst5|Add0~15\,
	combout => \inst5|Add0~16_combout\);

-- Location: LCCOMB_X31_Y12_N28
\inst5|Add1~18\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~18_combout\ = !\inst5|Add1~15\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \inst5|Add1~15\,
	combout => \inst5|Add1~18_combout\);

-- Location: LCFF_X35_Y13_N11
\inst10|Q[7]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	datain => \inst10|Q[7]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(7));

-- Location: LCFF_X36_Y13_N25
\inst15|Q[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	datain => \inst15|Q[3]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(3));

-- Location: LCCOMB_X32_Y12_N0
\inst5|Add1~16\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~16_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~14_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~14_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \inst5|Add0~14_combout\,
	combout => \inst5|Add1~16_combout\);

-- Location: LCCOMB_X33_Y12_N4
\inst5|Result~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result~0_combout\ = (\inst15|Q\(0)) # (\inst10|Q\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst15|Q\(0),
	datac => \inst10|Q\(0),
	combout => \inst5|Result~0_combout\);

-- Location: LCCOMB_X33_Y12_N26
\inst5|Selector0~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~3_combout\ = (\inst13|yfsm.s0~regout\ & (((!\inst5|Result~0_combout\ & \inst13|yfsm.s4~regout\)))) # (!\inst13|yfsm.s0~regout\ & (\inst5|Sum\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(0),
	datab => \inst5|Result~0_combout\,
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector0~3_combout\);

-- Location: LCCOMB_X35_Y13_N8
\inst5|Selector8~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~5_combout\ = (\inst10|Q\(7) & (((\inst15|Q\(7))))) # (!\inst10|Q\(7) & (\inst13|yfsm.s0~regout\ & (!\inst15|Q\(7) & \inst13|yfsm.s4~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(7),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst15|Q\(7),
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector8~5_combout\);

-- Location: LCCOMB_X34_Y13_N24
\inst5|Selector8~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~6_combout\ = (\inst5|Selector1~4_combout\ & ((\inst5|Selector8~5_combout\) # ((\inst5|Sum\(7) & !\inst13|yfsm.s0~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(7),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst5|Selector8~5_combout\,
	datad => \inst5|Selector1~4_combout\,
	combout => \inst5|Selector8~6_combout\);

-- Location: LCCOMB_X31_Y12_N4
\inst5|Add1~20\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~20_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~16_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~18_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \inst5|Add0~16_combout\,
	combout => \inst5|Add1~20_combout\);

-- Location: LCCOMB_X31_Y12_N0
\inst5|Add1~24\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~24_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~8_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|WideOr2~combout\,
	datac => \inst5|Add1~8_combout\,
	datad => \inst5|Add0~8_combout\,
	combout => \inst5|Add1~24_combout\);

-- Location: LCCOMB_X32_Y12_N8
\inst5|Add1~25\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~25_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~10_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Add1~10_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \inst5|Add0~10_combout\,
	combout => \inst5|Add1~25_combout\);

-- Location: LCCOMB_X32_Y12_N6
\inst5|B_MOD[7]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(7) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((!\inst15|Q\(7)))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (\inst5|B_MOD\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(7),
	datab => \inst15|Q\(7),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(7));

-- Location: LCCOMB_X30_Y12_N20
\inst5|B_MOD[6]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(6) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (!\inst15|Q\(6))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((\inst5|B_MOD\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(6),
	datac => \inst5|B_MOD\(6),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(6));

-- Location: LCCOMB_X32_Y12_N4
\inst5|B_MOD[3]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(3) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (!\inst15|Q\(3))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((\inst5|B_MOD\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(3),
	datac => \inst5|B_MOD\(3),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(3));

-- Location: LCCOMB_X32_Y12_N2
\inst5|B_MOD[0]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(0) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((!\inst15|Q\(0)))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (\inst5|B_MOD\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|B_MOD\(0),
	datac => \inst15|Q\(0),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(0));

-- Location: LCCOMB_X35_Y12_N6
\inst5|Sum[8]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(8) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Add1~20_combout\))) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Sum\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(8),
	datac => \inst5|Add1~20_combout\,
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(8));

-- Location: LCCOMB_X35_Y12_N10
\inst5|Sum[4]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(4) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Add1~24_combout\))) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Sum\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(4),
	datac => \inst5|Add1~24_combout\,
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(4));

-- Location: LCCOMB_X35_Y12_N12
\inst5|Sum[5]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(5) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Add1~25_combout\))) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Sum\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(5),
	datab => \inst5|Add1~25_combout\,
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(5));

-- Location: PIN_W26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\Clk~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_Clk,
	combout => \Clk~combout\);

-- Location: PIN_V2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(7),
	combout => \A~combout\(7));

-- Location: PIN_AD13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(3),
	combout => \B~combout\(3));

-- Location: CLKDELAYCTRL_G7
\Clk~clk_delay_ctrl\ : cycloneii_clk_delay_ctrl
-- pragma translate_off
GENERIC MAP (
	delay_chain_mode => "none",
	use_new_style_dq_detection => "false")
-- pragma translate_on
PORT MAP (
	clk => \Clk~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	clkout => \Clk~clk_delay_ctrl_clkout\);

-- Location: CLKCTRL_G7
\Clk~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \Clk~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \Clk~clkctrl_outclk\);

-- Location: LCCOMB_X35_Y13_N10
\inst10|Q[7]~feeder\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst10|Q[7]~feeder_combout\ = \A~combout\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \A~combout\(7),
	combout => \inst10|Q[7]~feeder_combout\);

-- Location: LCCOMB_X36_Y13_N24
\inst15|Q[3]~feeder\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst15|Q[3]~feeder_combout\ = \B~combout\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \B~combout\(3),
	combout => \inst15|Q[3]~feeder_combout\);

-- Location: PIN_N26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\In~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => \ww_In\,
	combout => \In~combout\);

-- Location: LCCOMB_X33_Y13_N18
\inst13|Selector0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector0~0_combout\ = (\In~combout\ & ((!\inst13|yfsm.s7~regout\))) # (!\In~combout\ & ((\inst13|yfsm.s0~regout\) # (\inst13|yfsm.s7~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst13|yfsm.s7~regout\,
	combout => \inst13|Selector0~0_combout\);

-- Location: LCFF_X33_Y13_N19
\inst13|yfsm.s0\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s0~regout\);

-- Location: LCCOMB_X33_Y13_N10
\inst13|Selector1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector1~0_combout\ = (\In~combout\ & ((!\inst13|yfsm.s0~regout\))) # (!\In~combout\ & (\inst13|yfsm.s1~regout\ & \inst13|yfsm.s0~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s1~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst13|Selector1~0_combout\);

-- Location: LCFF_X33_Y13_N11
\inst13|yfsm.s1\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s1~regout\);

-- Location: LCCOMB_X33_Y13_N30
\inst13|Selector2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector2~0_combout\ = (\In~combout\ & ((\inst13|yfsm.s1~regout\))) # (!\In~combout\ & (\inst13|yfsm.s2~regout\ & !\inst13|yfsm.s1~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s2~regout\,
	datad => \inst13|yfsm.s1~regout\,
	combout => \inst13|Selector2~0_combout\);

-- Location: LCFF_X33_Y13_N31
\inst13|yfsm.s2\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s2~regout\);

-- Location: LCCOMB_X33_Y13_N14
\inst13|Selector3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector3~0_combout\ = (\In~combout\ & ((\inst13|yfsm.s2~regout\))) # (!\In~combout\ & (\inst13|yfsm.s3~regout\ & !\inst13|yfsm.s2~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s3~regout\,
	datad => \inst13|yfsm.s2~regout\,
	combout => \inst13|Selector3~0_combout\);

-- Location: LCFF_X33_Y13_N15
\inst13|yfsm.s3\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s3~regout\);

-- Location: LCCOMB_X33_Y13_N4
\inst13|Selector4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector4~0_combout\ = (\In~combout\ & ((\inst13|yfsm.s3~regout\))) # (!\In~combout\ & (\inst13|yfsm.s4~regout\ & !\inst13|yfsm.s3~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s4~regout\,
	datad => \inst13|yfsm.s3~regout\,
	combout => \inst13|Selector4~0_combout\);

-- Location: LCFF_X33_Y13_N5
\inst13|yfsm.s4\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s4~regout\);

-- Location: LCCOMB_X33_Y13_N24
\inst13|Selector5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector5~0_combout\ = (\inst13|yfsm.s4~regout\ & ((\In~combout\))) # (!\inst13|yfsm.s4~regout\ & (\inst13|yfsm.s5~regout\ & !\In~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|yfsm.s4~regout\,
	datac => \inst13|yfsm.s5~regout\,
	datad => \In~combout\,
	combout => \inst13|Selector5~0_combout\);

-- Location: LCFF_X33_Y13_N25
\inst13|yfsm.s5\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s5~regout\);

-- Location: LCCOMB_X33_Y13_N26
\inst13|Selector6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector6~0_combout\ = (\In~combout\ & ((\inst13|yfsm.s5~regout\))) # (!\In~combout\ & (\inst13|yfsm.s6~regout\ & !\inst13|yfsm.s5~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|yfsm.s5~regout\,
	combout => \inst13|Selector6~0_combout\);

-- Location: LCFF_X33_Y13_N27
\inst13|yfsm.s6\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~combout\,
	datain => \inst13|Selector6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s6~regout\);

-- Location: LCCOMB_X33_Y13_N2
\inst13|Selector7~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|Selector7~0_combout\ = (\In~combout\ & ((\inst13|yfsm.s6~regout\))) # (!\In~combout\ & (\inst13|yfsm.s7~regout\ & !\inst13|yfsm.s6~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \In~combout\,
	datac => \inst13|yfsm.s7~regout\,
	datad => \inst13|yfsm.s6~regout\,
	combout => \inst13|Selector7~0_combout\);

-- Location: LCFF_X33_Y13_N3
\inst13|yfsm.s7\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	datain => \inst13|Selector7~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst13|yfsm.s7~regout\);

-- Location: LCCOMB_X32_Y13_N16
\inst13|WideOr3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr3~combout\ = (\inst13|yfsm.s1~regout\) # ((\inst13|yfsm.s7~regout\) # (!\inst13|yfsm.s0~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s1~regout\,
	datac => \inst13|yfsm.s7~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst13|WideOr3~combout\);

-- Location: LCCOMB_X32_Y13_N28
\inst13|WideOr4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr4~combout\ = (\inst13|yfsm.s2~regout\) # (!\inst13|yfsm.s0~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst13|yfsm.s2~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst13|WideOr4~combout\);

-- Location: LCCOMB_X32_Y13_N24
\inst4|Mux0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux0~4_combout\ = (\inst13|WideOr3~combout\ & (\inst13|WideOr4~combout\ $ (((!\inst13|yfsm.s7~regout\ & !\inst13|yfsm.s6~regout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|WideOr3~combout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|WideOr4~combout\,
	combout => \inst4|Mux0~4_combout\);

-- Location: LCCOMB_X32_Y13_N26
\inst4|Mux1~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux1~4_combout\ = (\inst13|WideOr3~combout\ & (!\inst13|WideOr4~combout\ & ((\inst13|yfsm.s7~regout\) # (\inst13|yfsm.s6~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|WideOr3~combout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|WideOr4~combout\,
	combout => \inst4|Mux1~4_combout\);

-- Location: LCCOMB_X32_Y13_N12
\inst4|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux2~0_combout\ = (!\inst13|yfsm.s1~regout\ & (!\inst13|yfsm.s7~regout\ & (\inst13|yfsm.s2~regout\ & \inst13|yfsm.s0~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s1~regout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s2~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst4|Mux2~0_combout\);

-- Location: LCCOMB_X32_Y13_N18
\inst4|Mux3~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux3~4_combout\ = (\inst13|WideOr3~combout\ & (\inst13|WideOr4~combout\ $ (((!\inst13|yfsm.s7~regout\ & !\inst13|yfsm.s6~regout\))))) # (!\inst13|WideOr3~combout\ & (!\inst13|WideOr4~combout\ & ((\inst13|yfsm.s7~regout\) # 
-- (\inst13|yfsm.s6~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100001010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|WideOr3~combout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|WideOr4~combout\,
	combout => \inst4|Mux3~4_combout\);

-- Location: LCCOMB_X32_Y13_N10
\inst4|Mux4~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux4~4_combout\ = (\inst13|yfsm.s7~regout\) # ((\inst13|yfsm.s6~regout\) # ((!\inst13|yfsm.s4~regout\ & !\inst13|WideOr4~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s4~regout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|WideOr4~combout\,
	combout => \inst4|Mux4~4_combout\);

-- Location: LCCOMB_X32_Y13_N30
\inst13|student_id[2]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|student_id\(2) = (\inst13|yfsm.s7~regout\) # (\inst13|yfsm.s6~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	combout => \inst13|student_id\(2));

-- Location: LCCOMB_X32_Y13_N8
\inst4|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux5~0_combout\ = (\inst13|yfsm.s4~regout\) # ((\inst13|WideOr3~combout\ & ((\inst13|student_id\(2)) # (\inst13|WideOr4~combout\))) # (!\inst13|WideOr3~combout\ & (\inst13|student_id\(2) & \inst13|WideOr4~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|WideOr3~combout\,
	datab => \inst13|student_id\(2),
	datac => \inst13|yfsm.s4~regout\,
	datad => \inst13|WideOr4~combout\,
	combout => \inst4|Mux5~0_combout\);

-- Location: LCCOMB_X32_Y13_N20
\inst4|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst4|Mux6~0_combout\ = (!\inst13|yfsm.s7~regout\ & (\inst13|yfsm.s6~regout\ $ (((\inst13|yfsm.s1~regout\) # (!\inst13|yfsm.s0~regout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s1~regout\,
	datab => \inst13|yfsm.s7~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst4|Mux6~0_combout\);

-- Location: LCCOMB_X32_Y13_N14
\inst13|WideOr2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr2~combout\ = ((\inst13|yfsm.s2~regout\) # ((\inst13|yfsm.s6~regout\) # (\inst13|yfsm.s4~regout\))) # (!\inst13|yfsm.s0~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datab => \inst13|yfsm.s2~regout\,
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst13|WideOr2~combout\);

-- Location: LCCOMB_X34_Y13_N26
\inst13|WideOr0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr0~0_combout\ = (!\inst13|yfsm.s1~regout\ & (!\inst13|yfsm.s2~regout\ & !\inst13|yfsm.s3~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s1~regout\,
	datac => \inst13|yfsm.s2~regout\,
	datad => \inst13|yfsm.s3~regout\,
	combout => \inst13|WideOr0~0_combout\);

-- Location: LCCOMB_X33_Y13_N6
\inst5|Selector0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~2_combout\ = (\inst13|yfsm.s0~regout\ & (!\inst13|yfsm.s4~regout\ & (!\inst13|yfsm.s5~regout\ & !\inst13|yfsm.s1~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datab => \inst13|yfsm.s4~regout\,
	datac => \inst13|yfsm.s5~regout\,
	datad => \inst13|yfsm.s1~regout\,
	combout => \inst5|Selector0~2_combout\);

-- Location: LCCOMB_X33_Y13_N22
\inst1|Mux15~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux15~0_combout\ = (\En~combout\ & (!\inst5|Selector0~2_combout\ & ((!\inst13|WideOr0~0_combout\) # (!\inst13|yfsm.s0~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \En~combout\,
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst13|WideOr0~0_combout\,
	datad => \inst5|Selector0~2_combout\,
	combout => \inst1|Mux15~0_combout\);

-- Location: CLKCTRL_G15
\inst1|Mux15~0clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \inst1|Mux15~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \inst1|Mux15~0clkctrl_outclk\);

-- Location: LCCOMB_X35_Y13_N24
\inst5|Sum[7]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(7) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Add1~16_combout\)) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Sum\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Add1~16_combout\,
	datac => \inst5|Sum\(7),
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(7));

-- Location: LCCOMB_X33_Y11_N20
\inst5|neg~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|neg~0_combout\ = (!\inst13|WideOr2~combout\ & (\inst1|Mux15~0_combout\ & \inst5|Sum\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|WideOr2~combout\,
	datab => \inst1|Mux15~0_combout\,
	datac => \inst5|Sum\(7),
	combout => \inst5|neg~0_combout\);

-- Location: LCCOMB_X33_Y13_N8
\inst13|WideOr0~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr0~1_combout\ = (\inst13|yfsm.s1~regout\) # ((\inst13|yfsm.s2~regout\) # ((\inst13|yfsm.s3~regout\) # (!\inst13|yfsm.s0~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s1~regout\,
	datab => \inst13|yfsm.s2~regout\,
	datac => \inst13|yfsm.s3~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst13|WideOr0~1_combout\);

-- Location: PIN_N25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\En~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_En,
	combout => \En~combout\);

-- Location: LCCOMB_X31_Y4_N4
\inst1|Mux8~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux8~0_combout\ = (\inst5|Selector0~2_combout\ & (!\inst13|WideOr0~1_combout\ & (!\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux8~0_combout\);

-- Location: LCCOMB_X31_Y4_N22
\inst1|Mux9~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux9~0_combout\ = (\inst5|Selector0~2_combout\ & (!\inst13|WideOr0~1_combout\ & (\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux9~0_combout\);

-- Location: LCCOMB_X31_Y4_N12
\inst1|Mux10~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux10~0_combout\ = (!\inst5|Selector0~2_combout\ & (!\inst13|WideOr0~1_combout\ & (!\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux10~0_combout\);

-- Location: LCCOMB_X31_Y4_N10
\inst1|Mux11~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux11~0_combout\ = (!\inst5|Selector0~2_combout\ & (!\inst13|WideOr0~1_combout\ & (\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux11~0_combout\);

-- Location: LCCOMB_X31_Y4_N28
\inst1|Mux12~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux12~0_combout\ = (\inst5|Selector0~2_combout\ & (\inst13|WideOr0~1_combout\ & (!\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux12~0_combout\);

-- Location: LCCOMB_X31_Y4_N6
\inst1|Mux13~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux13~0_combout\ = (\inst5|Selector0~2_combout\ & (\inst13|WideOr0~1_combout\ & (\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux13~0_combout\);

-- Location: LCCOMB_X32_Y13_N22
\inst5|Equal1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Equal1~0_combout\ = (\En~combout\ & (!\inst13|WideOr2~combout\ & (\inst13|WideOr0~1_combout\ & !\inst5|Selector0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \En~combout\,
	datab => \inst13|WideOr2~combout\,
	datac => \inst13|WideOr0~1_combout\,
	datad => \inst5|Selector0~2_combout\,
	combout => \inst5|Equal1~0_combout\);

-- Location: LCCOMB_X31_Y4_N20
\inst1|Mux15~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst1|Mux15~1_combout\ = (!\inst5|Selector0~2_combout\ & (\inst13|WideOr0~1_combout\ & (\inst13|WideOr2~combout\ & \En~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst13|WideOr0~1_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \En~combout\,
	combout => \inst1|Mux15~1_combout\);

-- Location: CLKCTRL_G6
\En~clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \En~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \En~clkctrl_outclk\);

-- Location: PIN_P1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(1),
	combout => \A~combout\(1));

-- Location: LCFF_X35_Y13_N31
\inst10|Q[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(1),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(1));

-- Location: LCCOMB_X36_Y13_N8
\inst5|Selector1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~0_combout\ = (!\inst15|Q\(1) & (!\inst10|Q\(1) & (\inst13|yfsm.s0~regout\ & \inst13|yfsm.s4~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(1),
	datab => \inst10|Q\(1),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector1~0_combout\);

-- Location: PIN_AE14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(1),
	combout => \B~combout\(1));

-- Location: LCCOMB_X36_Y13_N6
\inst15|Q[1]~feeder\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst15|Q[1]~feeder_combout\ = \B~combout\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \B~combout\(1),
	combout => \inst15|Q[1]~feeder_combout\);

-- Location: LCFF_X36_Y13_N7
\inst15|Q[1]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	datain => \inst15|Q[1]~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(1));

-- Location: CLKCTRL_G12
\inst5|Equal1~0clkctrl\ : cycloneii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \inst5|Equal1~0clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \inst5|Equal1~0clkctrl_outclk\);

-- Location: LCCOMB_X32_Y12_N10
\inst5|B_MOD[1]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(1) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((!\inst15|Q\(1)))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (\inst5|B_MOD\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(1),
	datab => \inst15|Q\(1),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(1));

-- Location: PIN_N1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(0),
	combout => \A~combout\(0));

-- Location: LCFF_X33_Y12_N5
\inst10|Q[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(0));

-- Location: LCCOMB_X31_Y12_N12
\inst5|Add1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~0_combout\ = (\inst5|B_MOD\(0) & (\inst10|Q\(0) $ (VCC))) # (!\inst5|B_MOD\(0) & (\inst10|Q\(0) & VCC))
-- \inst5|Add1~1\ = CARRY((\inst5|B_MOD\(0) & \inst10|Q\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(0),
	datab => \inst10|Q\(0),
	datad => VCC,
	combout => \inst5|Add1~0_combout\,
	cout => \inst5|Add1~1\);

-- Location: LCCOMB_X31_Y12_N14
\inst5|Add1~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~2_combout\ = (\inst10|Q\(1) & ((\inst5|B_MOD\(1) & (\inst5|Add1~1\ & VCC)) # (!\inst5|B_MOD\(1) & (!\inst5|Add1~1\)))) # (!\inst10|Q\(1) & ((\inst5|B_MOD\(1) & (!\inst5|Add1~1\)) # (!\inst5|B_MOD\(1) & ((\inst5|Add1~1\) # (GND)))))
-- \inst5|Add1~3\ = CARRY((\inst10|Q\(1) & (!\inst5|B_MOD\(1) & !\inst5|Add1~1\)) # (!\inst10|Q\(1) & ((!\inst5|Add1~1\) # (!\inst5|B_MOD\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(1),
	datab => \inst5|B_MOD\(1),
	datad => VCC,
	cin => \inst5|Add1~1\,
	combout => \inst5|Add1~2_combout\,
	cout => \inst5|Add1~3\);

-- Location: PIN_P25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(0),
	combout => \B~combout\(0));

-- Location: LCFF_X33_Y12_N11
\inst15|Q[0]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(0),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(0));

-- Location: LCCOMB_X32_Y12_N12
\inst5|Add0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~0_combout\ = (\inst10|Q\(0) & (\inst15|Q\(0) $ (VCC))) # (!\inst10|Q\(0) & (\inst15|Q\(0) & VCC))
-- \inst5|Add0~1\ = CARRY((\inst10|Q\(0) & \inst15|Q\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(0),
	datab => \inst15|Q\(0),
	datad => VCC,
	combout => \inst5|Add0~0_combout\,
	cout => \inst5|Add0~1\);

-- Location: LCCOMB_X32_Y12_N14
\inst5|Add0~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~2_combout\ = (\inst10|Q\(1) & ((\inst15|Q\(1) & (\inst5|Add0~1\ & VCC)) # (!\inst15|Q\(1) & (!\inst5|Add0~1\)))) # (!\inst10|Q\(1) & ((\inst15|Q\(1) & (!\inst5|Add0~1\)) # (!\inst15|Q\(1) & ((\inst5|Add0~1\) # (GND)))))
-- \inst5|Add0~3\ = CARRY((\inst10|Q\(1) & (!\inst15|Q\(1) & !\inst5|Add0~1\)) # (!\inst10|Q\(1) & ((!\inst5|Add0~1\) # (!\inst15|Q\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(1),
	datab => \inst15|Q\(1),
	datad => VCC,
	cin => \inst5|Add0~1\,
	combout => \inst5|Add0~2_combout\,
	cout => \inst5|Add0~3\);

-- Location: LCCOMB_X31_Y12_N10
\inst5|Add1~21\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~21_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~2_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~2_combout\,
	datac => \inst5|Add0~2_combout\,
	datad => \inst13|WideOr2~combout\,
	combout => \inst5|Add1~21_combout\);

-- Location: LCCOMB_X35_Y12_N8
\inst5|Sum[1]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(1) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Add1~21_combout\)) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Sum\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~21_combout\,
	datac => \inst5|Sum\(1),
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(1));

-- Location: LCCOMB_X36_Y13_N22
\inst5|Selector1~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~1_combout\ = (\inst5|Selector1~0_combout\) # ((!\inst13|yfsm.s0~regout\ & \inst5|Sum\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datac => \inst5|Selector1~0_combout\,
	datad => \inst5|Sum\(1),
	combout => \inst5|Selector1~1_combout\);

-- Location: LCCOMB_X34_Y13_N16
\inst13|WideOr2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst13|WideOr2~0_combout\ = (!\inst13|yfsm.s2~regout\ & !\inst13|yfsm.s6~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst13|yfsm.s2~regout\,
	datad => \inst13|yfsm.s6~regout\,
	combout => \inst13|WideOr2~0_combout\);

-- Location: LCCOMB_X35_Y13_N30
\inst5|Selector1~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~6_combout\ = (\inst15|Q\(1) & (((\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst10|Q\(1)))) # (!\inst15|Q\(1) & ((\inst10|Q\(1) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))) # (!\inst10|Q\(1) & 
-- ((!\inst13|WideOr0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(1),
	datab => \inst13|WideOr2~0_combout\,
	datac => \inst10|Q\(1),
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector1~6_combout\);

-- Location: LCCOMB_X33_Y13_N0
\inst5|Selector3~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~1_combout\ = (\inst13|yfsm.s1~regout\ & (((\inst5|Sum\(7))))) # (!\inst13|yfsm.s1~regout\ & (\inst13|yfsm.s5~regout\ & ((\inst5|Sum\(7)) # (!\inst13|yfsm.s3~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s5~regout\,
	datab => \inst13|yfsm.s3~regout\,
	datac => \inst5|Sum\(7),
	datad => \inst13|yfsm.s1~regout\,
	combout => \inst5|Selector3~1_combout\);

-- Location: LCCOMB_X33_Y13_N12
\inst5|Selector3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~0_combout\ = (!\inst13|yfsm.s1~regout\ & ((!\inst13|yfsm.s5~regout\) # (!\inst13|yfsm.s3~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|yfsm.s3~regout\,
	datac => \inst13|yfsm.s5~regout\,
	datad => \inst13|yfsm.s1~regout\,
	combout => \inst5|Selector3~0_combout\);

-- Location: LCCOMB_X34_Y13_N2
\inst5|Selector1~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~4_combout\ = (\inst13|yfsm.s0~regout\ & (!\inst13|yfsm.s4~regout\ & (\inst5|Selector3~1_combout\ & \inst5|Selector3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datab => \inst13|yfsm.s4~regout\,
	datac => \inst5|Selector3~1_combout\,
	datad => \inst5|Selector3~0_combout\,
	combout => \inst5|Selector1~4_combout\);

-- Location: LCCOMB_X36_Y13_N4
\inst5|Selector1~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~2_combout\ = (\inst13|yfsm.s0~regout\ & !\inst13|yfsm.s4~regout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector1~2_combout\);

-- Location: LCCOMB_X32_Y12_N30
\inst5|Add1~17\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~17_combout\ = (\inst13|WideOr2~combout\ & (\inst5|Add0~0_combout\)) # (!\inst13|WideOr2~combout\ & ((\inst5|Add1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Add0~0_combout\,
	datac => \inst13|WideOr2~combout\,
	datad => \inst5|Add1~0_combout\,
	combout => \inst5|Add1~17_combout\);

-- Location: LCCOMB_X35_Y12_N0
\inst5|Sum[0]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(0) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Add1~17_combout\)) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Sum\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~17_combout\,
	datac => \inst1|Mux15~0clkctrl_outclk\,
	datad => \inst5|Sum\(0),
	combout => \inst5|Sum\(0));

-- Location: LCCOMB_X35_Y12_N16
\inst5|Add2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~0_combout\ = (\inst5|Sum\(8) & (\inst5|Sum\(0) $ (VCC))) # (!\inst5|Sum\(8) & (\inst5|Sum\(0) & VCC))
-- \inst5|Add2~1\ = CARRY((\inst5|Sum\(8) & \inst5|Sum\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(8),
	datab => \inst5|Sum\(0),
	datad => VCC,
	combout => \inst5|Add2~0_combout\,
	cout => \inst5|Add2~1\);

-- Location: LCCOMB_X35_Y12_N18
\inst5|Add2~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~2_combout\ = (\inst5|Sum\(1) & (!\inst5|Add2~1\)) # (!\inst5|Sum\(1) & ((\inst5|Add2~1\) # (GND)))
-- \inst5|Add2~3\ = CARRY((!\inst5|Add2~1\) # (!\inst5|Sum\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Sum\(1),
	datad => VCC,
	cin => \inst5|Add2~1\,
	combout => \inst5|Add2~2_combout\,
	cout => \inst5|Add2~3\);

-- Location: LCCOMB_X36_Y13_N18
\inst5|Selector1~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~3_combout\ = (!\inst5|Selector3~0_combout\ & (\inst5|Selector1~2_combout\ & (\inst5|Selector3~1_combout\ $ (\inst5|Add2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector3~0_combout\,
	datab => \inst5|Selector3~1_combout\,
	datac => \inst5|Selector1~2_combout\,
	datad => \inst5|Add2~2_combout\,
	combout => \inst5|Selector1~3_combout\);

-- Location: LCCOMB_X36_Y13_N28
\inst5|Selector1~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~5_combout\ = (\inst5|Selector1~3_combout\) # ((\inst15|Q\(1) & (\inst10|Q\(1) & \inst5|Selector1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(1),
	datab => \inst10|Q\(1),
	datac => \inst5|Selector1~4_combout\,
	datad => \inst5|Selector1~3_combout\,
	combout => \inst5|Selector1~5_combout\);

-- Location: LCCOMB_X36_Y13_N10
\inst5|Selector1~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector1~7_combout\ = (\inst5|Selector1~1_combout\) # ((\inst5|Selector1~5_combout\) # ((\inst5|Selector0~2_combout\ & \inst5|Selector1~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector1~1_combout\,
	datac => \inst5|Selector1~6_combout\,
	datad => \inst5|Selector1~5_combout\,
	combout => \inst5|Selector1~7_combout\);

-- Location: LCCOMB_X36_Y13_N14
\inst5|Result[1]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(1) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector1~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Result\(1),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector1~7_combout\,
	combout => \inst5|Result\(1));

-- Location: LCCOMB_X33_Y12_N16
\inst5|Selector0~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~10_combout\ = (\inst13|yfsm.s2~regout\ & (((\inst5|Add0~0_combout\)))) # (!\inst13|yfsm.s2~regout\ & ((\inst13|yfsm.s6~regout\ & ((\inst5|Add0~0_combout\))) # (!\inst13|yfsm.s6~regout\ & (\inst15|Q\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s2~regout\,
	datab => \inst15|Q\(0),
	datac => \inst13|yfsm.s6~regout\,
	datad => \inst5|Add0~0_combout\,
	combout => \inst5|Selector0~10_combout\);

-- Location: LCCOMB_X33_Y12_N20
\inst5|Selector0~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~8_combout\ = (\inst10|Q\(0) & ((\inst5|Selector0~10_combout\ & ((\inst13|WideOr0~0_combout\))) # (!\inst5|Selector0~10_combout\ & (\inst13|WideOr2~0_combout\)))) # (!\inst10|Q\(0) & (((\inst5|Selector0~10_combout\) # 
-- (!\inst13|WideOr0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(0),
	datab => \inst13|WideOr2~0_combout\,
	datac => \inst5|Selector0~10_combout\,
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector0~8_combout\);

-- Location: LCCOMB_X33_Y13_N16
\inst5|Selector0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~4_combout\ = (\inst13|yfsm.s0~regout\ & (!\inst13|yfsm.s4~regout\ & !\inst5|Selector3~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst13|yfsm.s4~regout\,
	datad => \inst5|Selector3~0_combout\,
	combout => \inst5|Selector0~4_combout\);

-- Location: LCCOMB_X33_Y12_N10
\inst5|Selector0~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~5_combout\ = (\inst5|Selector3~0_combout\ & (\inst5|Add2~0_combout\ $ (((!\inst15|Q\(0)) # (!\inst10|Q\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(0),
	datab => \inst5|Add2~0_combout\,
	datac => \inst15|Q\(0),
	datad => \inst5|Selector3~0_combout\,
	combout => \inst5|Selector0~5_combout\);

-- Location: LCCOMB_X33_Y12_N12
\inst5|Selector0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~6_combout\ = (\inst5|Selector3~1_combout\ & (\inst13|yfsm.s0~regout\ & (\inst5|Add2~0_combout\ $ (!\inst5|Selector0~5_combout\)))) # (!\inst5|Selector3~1_combout\ & (\inst5|Add2~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Add2~0_combout\,
	datab => \inst5|Selector3~1_combout\,
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector0~5_combout\,
	combout => \inst5|Selector0~6_combout\);

-- Location: LCCOMB_X33_Y12_N18
\inst5|Selector0~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~7_combout\ = (\inst5|Selector0~6_combout\ & ((\inst5|Selector3~1_combout\ & (!\inst13|yfsm.s4~regout\)) # (!\inst5|Selector3~1_combout\ & ((\inst5|Selector0~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s4~regout\,
	datab => \inst5|Selector3~1_combout\,
	datac => \inst5|Selector0~4_combout\,
	datad => \inst5|Selector0~6_combout\,
	combout => \inst5|Selector0~7_combout\);

-- Location: LCCOMB_X33_Y12_N30
\inst5|Selector0~9\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector0~9_combout\ = (\inst5|Selector0~3_combout\) # ((\inst5|Selector0~7_combout\) # ((\inst5|Selector0~2_combout\ & \inst5|Selector0~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~3_combout\,
	datab => \inst5|Selector0~2_combout\,
	datac => \inst5|Selector0~8_combout\,
	datad => \inst5|Selector0~7_combout\,
	combout => \inst5|Selector0~9_combout\);

-- Location: LCCOMB_X33_Y12_N14
\inst5|Result[0]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(0) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector0~9_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Result\(0),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector0~9_combout\,
	combout => \inst5|Result\(0));

-- Location: PIN_T7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(3),
	combout => \A~combout\(3));

-- Location: LCFF_X35_Y13_N1
\inst10|Q[3]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(3),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(3));

-- Location: PIN_AF14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(2),
	combout => \B~combout\(2));

-- Location: LCFF_X35_Y13_N27
\inst15|Q[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(2));

-- Location: LCCOMB_X32_Y12_N16
\inst5|Add0~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~4_combout\ = ((\inst10|Q\(2) $ (\inst15|Q\(2) $ (!\inst5|Add0~3\)))) # (GND)
-- \inst5|Add0~5\ = CARRY((\inst10|Q\(2) & ((\inst15|Q\(2)) # (!\inst5|Add0~3\))) # (!\inst10|Q\(2) & (\inst15|Q\(2) & !\inst5|Add0~3\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100110001110",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(2),
	datab => \inst15|Q\(2),
	datad => VCC,
	cin => \inst5|Add0~3\,
	combout => \inst5|Add0~4_combout\,
	cout => \inst5|Add0~5\);

-- Location: LCCOMB_X32_Y12_N18
\inst5|Add0~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add0~6_combout\ = (\inst15|Q\(3) & ((\inst10|Q\(3) & (\inst5|Add0~5\ & VCC)) # (!\inst10|Q\(3) & (!\inst5|Add0~5\)))) # (!\inst15|Q\(3) & ((\inst10|Q\(3) & (!\inst5|Add0~5\)) # (!\inst10|Q\(3) & ((\inst5|Add0~5\) # (GND)))))
-- \inst5|Add0~7\ = CARRY((\inst15|Q\(3) & (!\inst10|Q\(3) & !\inst5|Add0~5\)) # (!\inst15|Q\(3) & ((!\inst5|Add0~5\) # (!\inst10|Q\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(3),
	datab => \inst10|Q\(3),
	datad => VCC,
	cin => \inst5|Add0~5\,
	combout => \inst5|Add0~6_combout\,
	cout => \inst5|Add0~7\);

-- Location: LCCOMB_X31_Y12_N2
\inst5|B_MOD[2]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(2) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((!\inst15|Q\(2)))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (\inst5|B_MOD\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|B_MOD\(2),
	datac => \inst15|Q\(2),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(2));

-- Location: LCCOMB_X31_Y12_N18
\inst5|Add1~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~6_combout\ = (\inst5|B_MOD\(3) & ((\inst10|Q\(3) & (\inst5|Add1~5\ & VCC)) # (!\inst10|Q\(3) & (!\inst5|Add1~5\)))) # (!\inst5|B_MOD\(3) & ((\inst10|Q\(3) & (!\inst5|Add1~5\)) # (!\inst10|Q\(3) & ((\inst5|Add1~5\) # (GND)))))
-- \inst5|Add1~7\ = CARRY((\inst5|B_MOD\(3) & (!\inst10|Q\(3) & !\inst5|Add1~5\)) # (!\inst5|B_MOD\(3) & ((!\inst5|Add1~5\) # (!\inst10|Q\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011000010111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|B_MOD\(3),
	datab => \inst10|Q\(3),
	datad => VCC,
	cin => \inst5|Add1~5\,
	combout => \inst5|Add1~6_combout\,
	cout => \inst5|Add1~7\);

-- Location: LCCOMB_X31_Y12_N30
\inst5|Add1~23\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~23_combout\ = (\inst13|WideOr2~combout\ & (\inst5|Add0~6_combout\)) # (!\inst13|WideOr2~combout\ & ((\inst5|Add1~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|WideOr2~combout\,
	datac => \inst5|Add0~6_combout\,
	datad => \inst5|Add1~6_combout\,
	combout => \inst5|Add1~23_combout\);

-- Location: LCCOMB_X35_Y12_N4
\inst5|Sum[3]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(3) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Add1~23_combout\)) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Sum\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~23_combout\,
	datac => \inst5|Sum\(3),
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(3));

-- Location: LCCOMB_X36_Y13_N16
\inst5|Selector3~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~2_combout\ = (!\inst15|Q\(3) & (!\inst10|Q\(3) & (\inst13|yfsm.s0~regout\ & \inst13|yfsm.s4~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(3),
	datab => \inst10|Q\(3),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector3~2_combout\);

-- Location: LCCOMB_X36_Y13_N26
\inst5|Selector3~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~3_combout\ = (\inst5|Selector3~2_combout\) # ((!\inst13|yfsm.s0~regout\ & \inst5|Sum\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datab => \inst5|Sum\(3),
	datac => \inst5|Selector3~2_combout\,
	combout => \inst5|Selector3~3_combout\);

-- Location: LCCOMB_X35_Y13_N0
\inst5|Selector3~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~6_combout\ = (\inst15|Q\(3) & (((\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst10|Q\(3)))) # (!\inst15|Q\(3) & ((\inst10|Q\(3) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))) # (!\inst10|Q\(3) & 
-- ((!\inst13|WideOr0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(3),
	datab => \inst13|WideOr2~0_combout\,
	datac => \inst10|Q\(3),
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector3~6_combout\);

-- Location: LCCOMB_X31_Y12_N8
\inst5|Add1~22\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~22_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~4_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Add1~4_combout\,
	datac => \inst5|Add0~4_combout\,
	datad => \inst13|WideOr2~combout\,
	combout => \inst5|Add1~22_combout\);

-- Location: LCCOMB_X35_Y12_N14
\inst5|Sum[2]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(2) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Add1~22_combout\)) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Sum\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add1~22_combout\,
	datac => \inst5|Sum\(2),
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(2));

-- Location: LCCOMB_X35_Y12_N20
\inst5|Add2~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~4_combout\ = (\inst5|Sum\(2) & (\inst5|Add2~3\ $ (GND))) # (!\inst5|Sum\(2) & (!\inst5|Add2~3\ & VCC))
-- \inst5|Add2~5\ = CARRY((\inst5|Sum\(2) & !\inst5|Add2~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Sum\(2),
	datad => VCC,
	cin => \inst5|Add2~3\,
	combout => \inst5|Add2~4_combout\,
	cout => \inst5|Add2~5\);

-- Location: LCCOMB_X35_Y12_N22
\inst5|Add2~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~6_combout\ = (\inst5|Sum\(3) & (!\inst5|Add2~5\)) # (!\inst5|Sum\(3) & ((\inst5|Add2~5\) # (GND)))
-- \inst5|Add2~7\ = CARRY((!\inst5|Add2~5\) # (!\inst5|Sum\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Sum\(3),
	datad => VCC,
	cin => \inst5|Add2~5\,
	combout => \inst5|Add2~6_combout\,
	cout => \inst5|Add2~7\);

-- Location: LCCOMB_X36_Y13_N12
\inst5|Selector3~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~4_combout\ = (!\inst5|Selector3~0_combout\ & (\inst5|Selector1~2_combout\ & (\inst5|Add2~6_combout\ $ (\inst5|Selector3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector3~0_combout\,
	datab => \inst5|Selector1~2_combout\,
	datac => \inst5|Add2~6_combout\,
	datad => \inst5|Selector3~1_combout\,
	combout => \inst5|Selector3~4_combout\);

-- Location: LCCOMB_X36_Y13_N30
\inst5|Selector3~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~5_combout\ = (\inst5|Selector3~4_combout\) # ((\inst15|Q\(3) & (\inst10|Q\(3) & \inst5|Selector1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(3),
	datab => \inst10|Q\(3),
	datac => \inst5|Selector1~4_combout\,
	datad => \inst5|Selector3~4_combout\,
	combout => \inst5|Selector3~5_combout\);

-- Location: LCCOMB_X36_Y13_N0
\inst5|Selector3~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector3~7_combout\ = (\inst5|Selector3~3_combout\) # ((\inst5|Selector3~5_combout\) # ((\inst5|Selector0~2_combout\ & \inst5|Selector3~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector3~3_combout\,
	datac => \inst5|Selector3~6_combout\,
	datad => \inst5|Selector3~5_combout\,
	combout => \inst5|Selector3~7_combout\);

-- Location: LCCOMB_X36_Y13_N20
\inst5|Result[3]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(3) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector3~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(3),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector3~7_combout\,
	combout => \inst5|Result\(3));

-- Location: PIN_P2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(2),
	combout => \A~combout\(2));

-- Location: LCFF_X35_Y13_N21
\inst10|Q[2]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(2),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(2));

-- Location: LCCOMB_X35_Y13_N26
\inst5|Selector2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~0_combout\ = (\inst13|yfsm.s0~regout\ & (!\inst10|Q\(2) & (!\inst15|Q\(2) & \inst13|yfsm.s4~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst13|yfsm.s0~regout\,
	datab => \inst10|Q\(2),
	datac => \inst15|Q\(2),
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector2~0_combout\);

-- Location: LCCOMB_X35_Y13_N4
\inst5|Selector2~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~1_combout\ = (\inst5|Selector2~0_combout\) # ((\inst5|Sum\(2) & !\inst13|yfsm.s0~regout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(2),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector2~0_combout\,
	combout => \inst5|Selector2~1_combout\);

-- Location: LCCOMB_X35_Y13_N20
\inst5|Selector2~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~4_combout\ = (\inst15|Q\(2) & (((\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst10|Q\(2)))) # (!\inst15|Q\(2) & ((\inst10|Q\(2) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))) # (!\inst10|Q\(2) & 
-- ((!\inst13|WideOr0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(2),
	datab => \inst13|WideOr2~0_combout\,
	datac => \inst10|Q\(2),
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector2~4_combout\);

-- Location: LCCOMB_X35_Y13_N2
\inst5|Selector2~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~2_combout\ = (!\inst5|Selector3~0_combout\ & (\inst5|Selector1~2_combout\ & (\inst5|Selector3~1_combout\ $ (\inst5|Add2~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector3~1_combout\,
	datab => \inst5|Selector3~0_combout\,
	datac => \inst5|Add2~4_combout\,
	datad => \inst5|Selector1~2_combout\,
	combout => \inst5|Selector2~2_combout\);

-- Location: LCCOMB_X35_Y13_N28
\inst5|Selector2~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~3_combout\ = (\inst5|Selector2~2_combout\) # ((\inst5|Selector1~4_combout\ & (\inst10|Q\(2) & \inst15|Q\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector1~4_combout\,
	datab => \inst10|Q\(2),
	datac => \inst15|Q\(2),
	datad => \inst5|Selector2~2_combout\,
	combout => \inst5|Selector2~3_combout\);

-- Location: LCCOMB_X35_Y13_N18
\inst5|Selector2~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector2~5_combout\ = (\inst5|Selector2~1_combout\) # ((\inst5|Selector2~3_combout\) # ((\inst5|Selector0~2_combout\ & \inst5|Selector2~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector2~1_combout\,
	datac => \inst5|Selector2~4_combout\,
	datad => \inst5|Selector2~3_combout\,
	combout => \inst5|Selector2~5_combout\);

-- Location: LCCOMB_X35_Y13_N22
\inst5|Result[2]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(2) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector2~5_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Result\(2),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector2~5_combout\,
	combout => \inst5|Result\(2));

-- Location: LCCOMB_X33_Y12_N28
\inst2|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux0~0_combout\ = (\inst5|Result\(3) & (\inst5|Result\(0) & (\inst5|Result\(1) $ (\inst5|Result\(2))))) # (!\inst5|Result\(3) & (!\inst5|Result\(1) & (\inst5|Result\(0) $ (\inst5|Result\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux0~0_combout\);

-- Location: LCCOMB_X33_Y12_N6
\inst2|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux1~0_combout\ = (\inst5|Result\(1) & ((\inst5|Result\(0) & (\inst5|Result\(3))) # (!\inst5|Result\(0) & ((\inst5|Result\(2)))))) # (!\inst5|Result\(1) & (\inst5|Result\(2) & (\inst5|Result\(0) $ (\inst5|Result\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux1~0_combout\);

-- Location: LCCOMB_X33_Y12_N24
\inst2|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux2~0_combout\ = (\inst5|Result\(3) & (\inst5|Result\(2) & ((\inst5|Result\(1)) # (!\inst5|Result\(0))))) # (!\inst5|Result\(3) & (\inst5|Result\(1) & (!\inst5|Result\(0) & !\inst5|Result\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux2~0_combout\);

-- Location: LCCOMB_X33_Y12_N2
\inst2|Mux3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux3~0_combout\ = (\inst5|Result\(1) & ((\inst5|Result\(0) & ((\inst5|Result\(2)))) # (!\inst5|Result\(0) & (\inst5|Result\(3) & !\inst5|Result\(2))))) # (!\inst5|Result\(1) & (!\inst5|Result\(3) & (\inst5|Result\(0) $ (\inst5|Result\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100100100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux3~0_combout\);

-- Location: LCCOMB_X33_Y12_N8
\inst2|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux4~0_combout\ = (\inst5|Result\(1) & (\inst5|Result\(0) & (!\inst5|Result\(3)))) # (!\inst5|Result\(1) & ((\inst5|Result\(2) & ((!\inst5|Result\(3)))) # (!\inst5|Result\(2) & (\inst5|Result\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux4~0_combout\);

-- Location: LCCOMB_X33_Y12_N22
\inst2|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux5~0_combout\ = (\inst5|Result\(1) & (!\inst5|Result\(3) & ((\inst5|Result\(0)) # (!\inst5|Result\(2))))) # (!\inst5|Result\(1) & (\inst5|Result\(0) & (\inst5|Result\(3) $ (!\inst5|Result\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux5~0_combout\);

-- Location: LCCOMB_X33_Y12_N0
\inst2|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst2|Mux6~0_combout\ = (\inst5|Result\(0) & ((\inst5|Result\(3)) # (\inst5|Result\(1) $ (\inst5|Result\(2))))) # (!\inst5|Result\(0) & ((\inst5|Result\(1)) # (\inst5|Result\(3) $ (\inst5|Result\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(1),
	datab => \inst5|Result\(0),
	datac => \inst5|Result\(3),
	datad => \inst5|Result\(2),
	combout => \inst2|Mux6~0_combout\);

-- Location: LCCOMB_X35_Y12_N24
\inst5|Add2~8\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~8_combout\ = (\inst5|Sum\(4) & (\inst5|Add2~7\ $ (GND))) # (!\inst5|Sum\(4) & (!\inst5|Add2~7\ & VCC))
-- \inst5|Add2~9\ = CARRY((\inst5|Sum\(4) & !\inst5|Add2~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(4),
	datad => VCC,
	cin => \inst5|Add2~7\,
	combout => \inst5|Add2~8_combout\,
	cout => \inst5|Add2~9\);

-- Location: LCCOMB_X34_Y12_N26
\inst5|Selector5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~0_combout\ = \inst5|Add2~8_combout\ $ (\inst5|Selector3~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add2~8_combout\,
	datac => \inst5|Selector3~1_combout\,
	combout => \inst5|Selector5~0_combout\);

-- Location: PIN_U3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(4),
	combout => \A~combout\(4));

-- Location: LCFF_X34_Y12_N29
\inst10|Q[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(4),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(4));

-- Location: LCCOMB_X34_Y12_N28
\inst5|Selector5~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~1_combout\ = (\inst13|yfsm.s0~regout\ & (((!\inst10|Q\(4) & \inst13|yfsm.s4~regout\)))) # (!\inst13|yfsm.s0~regout\ & (\inst5|Sum\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(4),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst10|Q\(4),
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector5~1_combout\);

-- Location: PIN_AC13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(4),
	combout => \B~combout\(4));

-- Location: LCFF_X34_Y12_N31
\inst15|Q[4]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(4),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(4));

-- Location: LCCOMB_X34_Y12_N14
\inst5|Selector5~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~3_combout\ = (\inst15|Q\(4) & ((\inst10|Q\(4)) # ((!\inst13|yfsm.s0~regout\ & \inst5|Selector5~1_combout\)))) # (!\inst15|Q\(4) & (((\inst5|Selector5~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(4),
	datab => \inst15|Q\(4),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector5~1_combout\,
	combout => \inst5|Selector5~3_combout\);

-- Location: LCCOMB_X34_Y12_N12
\inst5|Selector5~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~2_combout\ = (\inst10|Q\(4) & ((\inst15|Q\(4) & (\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst15|Q\(4) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))))) # (!\inst10|Q\(4) & ((\inst15|Q\(4)) # 
-- ((!\inst13|WideOr0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011001110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(4),
	datab => \inst15|Q\(4),
	datac => \inst13|WideOr2~0_combout\,
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector5~2_combout\);

-- Location: LCCOMB_X34_Y12_N8
\inst5|Selector5~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~4_combout\ = (\inst5|Selector0~2_combout\ & ((\inst5|Selector5~1_combout\) # ((\inst5|Selector5~2_combout\)))) # (!\inst5|Selector0~2_combout\ & (\inst5|Selector5~1_combout\ & (\inst5|Selector5~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector5~1_combout\,
	datac => \inst5|Selector5~3_combout\,
	datad => \inst5|Selector5~2_combout\,
	combout => \inst5|Selector5~4_combout\);

-- Location: LCCOMB_X34_Y12_N30
\inst5|Selector5~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~5_combout\ = (\inst10|Q\(4) & (((\inst15|Q\(4))))) # (!\inst10|Q\(4) & (\inst13|yfsm.s0~regout\ & (!\inst15|Q\(4) & \inst13|yfsm.s4~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(4),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst15|Q\(4),
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector5~5_combout\);

-- Location: LCCOMB_X34_Y12_N10
\inst5|Selector5~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~6_combout\ = (\inst5|Selector1~4_combout\ & ((\inst5|Selector5~5_combout\) # ((\inst5|Sum\(4) & !\inst13|yfsm.s0~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(4),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst5|Selector5~5_combout\,
	datad => \inst5|Selector1~4_combout\,
	combout => \inst5|Selector5~6_combout\);

-- Location: LCCOMB_X34_Y12_N0
\inst5|Selector5~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector5~7_combout\ = (\inst5|Selector5~4_combout\) # ((\inst5|Selector5~6_combout\) # ((\inst5|Selector0~4_combout\ & \inst5|Selector5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~4_combout\,
	datab => \inst5|Selector5~0_combout\,
	datac => \inst5|Selector5~4_combout\,
	datad => \inst5|Selector5~6_combout\,
	combout => \inst5|Selector5~7_combout\);

-- Location: LCCOMB_X34_Y12_N16
\inst5|Result[4]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(4) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector5~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector5~7_combout\,
	combout => \inst5|Result\(4));

-- Location: PIN_V1,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(6),
	combout => \A~combout\(6));

-- Location: LCFF_X34_Y12_N21
\inst10|Q[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(6),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(6));

-- Location: PIN_C13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(5),
	combout => \B~combout\(5));

-- Location: LCFF_X33_Y13_N29
\inst15|Q[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(5));

-- Location: LCCOMB_X30_Y12_N14
\inst5|B_MOD[5]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(5) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (!\inst15|Q\(5))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((\inst5|B_MOD\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst15|Q\(5),
	datac => \inst5|B_MOD\(5),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(5));

-- Location: LCCOMB_X30_Y12_N16
\inst5|B_MOD[4]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|B_MOD\(4) = (GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & (!\inst15|Q\(4))) # (!GLOBAL(\inst5|Equal1~0clkctrl_outclk\) & ((\inst5|B_MOD\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst15|Q\(4),
	datac => \inst5|B_MOD\(4),
	datad => \inst5|Equal1~0clkctrl_outclk\,
	combout => \inst5|B_MOD\(4));

-- Location: PIN_B13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(6),
	combout => \B~combout\(6));

-- Location: LCFF_X34_Y13_N1
\inst15|Q[6]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(6),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(6));

-- Location: LCCOMB_X31_Y12_N6
\inst5|Add1~26\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add1~26_combout\ = (\inst13|WideOr2~combout\ & ((\inst5|Add0~12_combout\))) # (!\inst13|WideOr2~combout\ & (\inst5|Add1~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst13|WideOr2~combout\,
	datac => \inst5|Add1~12_combout\,
	datad => \inst5|Add0~12_combout\,
	combout => \inst5|Add1~26_combout\);

-- Location: LCCOMB_X35_Y12_N2
\inst5|Sum[6]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Sum\(6) = (GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & ((\inst5|Add1~26_combout\))) # (!GLOBAL(\inst1|Mux15~0clkctrl_outclk\) & (\inst5|Sum\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Sum\(6),
	datac => \inst5|Add1~26_combout\,
	datad => \inst1|Mux15~0clkctrl_outclk\,
	combout => \inst5|Sum\(6));

-- Location: LCCOMB_X35_Y12_N26
\inst5|Add2~10\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~10_combout\ = (\inst5|Sum\(5) & (!\inst5|Add2~9\)) # (!\inst5|Sum\(5) & ((\inst5|Add2~9\) # (GND)))
-- \inst5|Add2~11\ = CARRY((!\inst5|Add2~9\) # (!\inst5|Sum\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(5),
	datad => VCC,
	cin => \inst5|Add2~9\,
	combout => \inst5|Add2~10_combout\,
	cout => \inst5|Add2~11\);

-- Location: LCCOMB_X35_Y12_N28
\inst5|Add2~12\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~12_combout\ = (\inst5|Sum\(6) & (\inst5|Add2~11\ $ (GND))) # (!\inst5|Sum\(6) & (!\inst5|Add2~11\ & VCC))
-- \inst5|Add2~13\ = CARRY((\inst5|Sum\(6) & !\inst5|Add2~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Sum\(6),
	datad => VCC,
	cin => \inst5|Add2~11\,
	combout => \inst5|Add2~12_combout\,
	cout => \inst5|Add2~13\);

-- Location: LCCOMB_X34_Y12_N22
\inst5|Selector7~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~0_combout\ = \inst5|Add2~12_combout\ $ (\inst5|Selector3~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Add2~12_combout\,
	datac => \inst5|Selector3~1_combout\,
	combout => \inst5|Selector7~0_combout\);

-- Location: LCCOMB_X33_Y13_N20
\inst5|Selector7~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~5_combout\ = (\inst10|Q\(6) & (\inst15|Q\(6))) # (!\inst10|Q\(6) & (!\inst15|Q\(6) & (\inst13|yfsm.s4~regout\ & \inst13|yfsm.s0~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(6),
	datab => \inst15|Q\(6),
	datac => \inst13|yfsm.s4~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst5|Selector7~5_combout\);

-- Location: LCCOMB_X34_Y12_N4
\inst5|Selector7~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~6_combout\ = (\inst5|Selector1~4_combout\ & ((\inst5|Selector7~5_combout\) # ((\inst5|Sum\(6) & !\inst13|yfsm.s0~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(6),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst5|Selector7~5_combout\,
	datad => \inst5|Selector1~4_combout\,
	combout => \inst5|Selector7~6_combout\);

-- Location: LCCOMB_X34_Y12_N20
\inst5|Selector7~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~1_combout\ = (\inst13|yfsm.s0~regout\ & (((!\inst10|Q\(6) & \inst13|yfsm.s4~regout\)))) # (!\inst13|yfsm.s0~regout\ & (\inst5|Sum\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(6),
	datab => \inst13|yfsm.s0~regout\,
	datac => \inst10|Q\(6),
	datad => \inst13|yfsm.s4~regout\,
	combout => \inst5|Selector7~1_combout\);

-- Location: LCCOMB_X34_Y12_N24
\inst5|Selector7~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~3_combout\ = (\inst15|Q\(6) & ((\inst10|Q\(6)) # ((\inst5|Selector7~1_combout\ & !\inst13|yfsm.s0~regout\)))) # (!\inst15|Q\(6) & (((\inst5|Selector7~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(6),
	datab => \inst15|Q\(6),
	datac => \inst5|Selector7~1_combout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst5|Selector7~3_combout\);

-- Location: LCCOMB_X34_Y13_N12
\inst5|Selector7~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~2_combout\ = (\inst15|Q\(6) & (((\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst10|Q\(6)))) # (!\inst15|Q\(6) & ((\inst10|Q\(6) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))) # (!\inst10|Q\(6) & 
-- ((!\inst13|WideOr0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011001110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst15|Q\(6),
	datab => \inst10|Q\(6),
	datac => \inst13|WideOr2~0_combout\,
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector7~2_combout\);

-- Location: LCCOMB_X34_Y12_N6
\inst5|Selector7~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~4_combout\ = (\inst5|Selector0~2_combout\ & ((\inst5|Selector7~1_combout\) # ((\inst5|Selector7~2_combout\)))) # (!\inst5|Selector0~2_combout\ & (\inst5|Selector7~1_combout\ & (\inst5|Selector7~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector7~1_combout\,
	datac => \inst5|Selector7~3_combout\,
	datad => \inst5|Selector7~2_combout\,
	combout => \inst5|Selector7~4_combout\);

-- Location: LCCOMB_X34_Y12_N18
\inst5|Selector7~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector7~7_combout\ = (\inst5|Selector7~6_combout\) # ((\inst5|Selector7~4_combout\) # ((\inst5|Selector0~4_combout\ & \inst5|Selector7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~4_combout\,
	datab => \inst5|Selector7~0_combout\,
	datac => \inst5|Selector7~6_combout\,
	datad => \inst5|Selector7~4_combout\,
	combout => \inst5|Selector7~7_combout\);

-- Location: LCCOMB_X34_Y12_N2
\inst5|Result[6]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(6) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector7~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Result\(6),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector7~7_combout\,
	combout => \inst5|Result\(6));

-- Location: LCCOMB_X33_Y13_N28
\inst5|Selector6~5\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~5_combout\ = (\inst10|Q\(5) & (((\inst15|Q\(5))))) # (!\inst10|Q\(5) & (\inst13|yfsm.s4~regout\ & (!\inst15|Q\(5) & \inst13|yfsm.s0~regout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(5),
	datab => \inst13|yfsm.s4~regout\,
	datac => \inst15|Q\(5),
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst5|Selector6~5_combout\);

-- Location: LCCOMB_X34_Y13_N8
\inst5|Selector6~6\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~6_combout\ = (\inst5|Selector1~4_combout\ & ((\inst5|Selector6~5_combout\) # ((\inst5|Sum\(5) & !\inst13|yfsm.s0~regout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(5),
	datab => \inst5|Selector6~5_combout\,
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector1~4_combout\,
	combout => \inst5|Selector6~6_combout\);

-- Location: LCCOMB_X34_Y13_N4
\inst5|Selector6~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~2_combout\ = (\inst10|Q\(5) & ((\inst15|Q\(5) & (\inst13|WideOr2~0_combout\ & \inst13|WideOr0~0_combout\)) # (!\inst15|Q\(5) & ((\inst13|WideOr2~0_combout\) # (\inst13|WideOr0~0_combout\))))) # (!\inst10|Q\(5) & ((\inst15|Q\(5)) # 
-- ((!\inst13|WideOr0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011001110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(5),
	datab => \inst15|Q\(5),
	datac => \inst13|WideOr2~0_combout\,
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector6~2_combout\);

-- Location: PIN_U4,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\A[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_A(5),
	combout => \A~combout\(5));

-- Location: LCFF_X34_Y13_N29
\inst10|Q[5]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \A~combout\(5),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst10|Q\(5));

-- Location: LCCOMB_X34_Y13_N28
\inst5|Selector6~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~1_combout\ = (\inst13|yfsm.s0~regout\ & (((\inst13|yfsm.s4~regout\ & !\inst10|Q\(5))))) # (!\inst13|yfsm.s0~regout\ & (\inst5|Sum\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Sum\(5),
	datab => \inst13|yfsm.s4~regout\,
	datac => \inst10|Q\(5),
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst5|Selector6~1_combout\);

-- Location: LCCOMB_X34_Y13_N22
\inst5|Selector6~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~3_combout\ = (\inst15|Q\(5) & ((\inst10|Q\(5)) # ((!\inst13|yfsm.s0~regout\ & \inst5|Selector6~1_combout\)))) # (!\inst15|Q\(5) & (((\inst5|Selector6~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(5),
	datab => \inst15|Q\(5),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector6~1_combout\,
	combout => \inst5|Selector6~3_combout\);

-- Location: LCCOMB_X34_Y13_N20
\inst5|Selector6~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~4_combout\ = (\inst5|Selector6~1_combout\ & (((\inst5|Selector0~2_combout\) # (\inst5|Selector6~3_combout\)))) # (!\inst5|Selector6~1_combout\ & (\inst5|Selector6~2_combout\ & (\inst5|Selector0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector6~1_combout\,
	datab => \inst5|Selector6~2_combout\,
	datac => \inst5|Selector0~2_combout\,
	datad => \inst5|Selector6~3_combout\,
	combout => \inst5|Selector6~4_combout\);

-- Location: LCCOMB_X34_Y13_N18
\inst5|Selector6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~0_combout\ = \inst5|Selector3~1_combout\ $ (\inst5|Add2~10_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector3~1_combout\,
	datac => \inst5|Add2~10_combout\,
	combout => \inst5|Selector6~0_combout\);

-- Location: LCCOMB_X34_Y13_N30
\inst5|Selector6~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector6~7_combout\ = (\inst5|Selector6~6_combout\) # ((\inst5|Selector6~4_combout\) # ((\inst5|Selector0~4_combout\ & \inst5|Selector6~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~4_combout\,
	datab => \inst5|Selector6~6_combout\,
	datac => \inst5|Selector6~4_combout\,
	datad => \inst5|Selector6~0_combout\,
	combout => \inst5|Selector6~7_combout\);

-- Location: LCCOMB_X34_Y13_N14
\inst5|Result[5]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(5) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector6~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \inst5|Result\(5),
	datac => \En~clkctrl_outclk\,
	datad => \inst5|Selector6~7_combout\,
	combout => \inst5|Result\(5));

-- Location: LCCOMB_X35_Y13_N12
\inst5|Selector8~1\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~1_combout\ = (\inst13|yfsm.s0~regout\ & (!\inst10|Q\(7) & ((\inst13|yfsm.s4~regout\)))) # (!\inst13|yfsm.s0~regout\ & (((\inst5|Sum\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(7),
	datab => \inst5|Sum\(7),
	datac => \inst13|yfsm.s4~regout\,
	datad => \inst13|yfsm.s0~regout\,
	combout => \inst5|Selector8~1_combout\);

-- Location: PIN_A13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
\B[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "input",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => GND,
	padio => ww_B(7),
	combout => \B~combout\(7));

-- Location: LCFF_X35_Y13_N9
\inst15|Q[7]\ : cycloneii_lcell_ff
PORT MAP (
	clk => \Clk~clkctrl_outclk\,
	sdata => \B~combout\(7),
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	regout => \inst15|Q\(7));

-- Location: LCCOMB_X35_Y13_N16
\inst5|Selector8~3\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~3_combout\ = (\inst15|Q\(7) & ((\inst10|Q\(7)) # ((!\inst13|yfsm.s0~regout\ & \inst5|Selector8~1_combout\)))) # (!\inst15|Q\(7) & (((\inst5|Selector8~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(7),
	datab => \inst15|Q\(7),
	datac => \inst13|yfsm.s0~regout\,
	datad => \inst5|Selector8~1_combout\,
	combout => \inst5|Selector8~3_combout\);

-- Location: LCCOMB_X35_Y13_N6
\inst5|Selector8~2\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~2_combout\ = (\inst10|Q\(7) & ((\inst13|WideOr2~0_combout\ & ((\inst13|WideOr0~0_combout\) # (!\inst15|Q\(7)))) # (!\inst13|WideOr2~0_combout\ & (!\inst15|Q\(7) & \inst13|WideOr0~0_combout\)))) # (!\inst10|Q\(7) & (((\inst15|Q\(7)) # 
-- (!\inst13|WideOr0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101001011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst10|Q\(7),
	datab => \inst13|WideOr2~0_combout\,
	datac => \inst15|Q\(7),
	datad => \inst13|WideOr0~0_combout\,
	combout => \inst5|Selector8~2_combout\);

-- Location: LCCOMB_X35_Y13_N14
\inst5|Selector8~4\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~4_combout\ = (\inst5|Selector0~2_combout\ & ((\inst5|Selector8~1_combout\) # ((\inst5|Selector8~2_combout\)))) # (!\inst5|Selector0~2_combout\ & (\inst5|Selector8~1_combout\ & (\inst5|Selector8~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector0~2_combout\,
	datab => \inst5|Selector8~1_combout\,
	datac => \inst5|Selector8~3_combout\,
	datad => \inst5|Selector8~2_combout\,
	combout => \inst5|Selector8~4_combout\);

-- Location: LCCOMB_X35_Y12_N30
\inst5|Add2~14\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Add2~14_combout\ = \inst5|Add2~13\ $ (\inst5|Sum\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \inst5|Sum\(7),
	cin => \inst5|Add2~13\,
	combout => \inst5|Add2~14_combout\);

-- Location: LCCOMB_X34_Y13_N10
\inst5|Selector8~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~0_combout\ = \inst5|Selector3~1_combout\ $ (\inst5|Add2~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector3~1_combout\,
	datac => \inst5|Add2~14_combout\,
	combout => \inst5|Selector8~0_combout\);

-- Location: LCCOMB_X34_Y13_N6
\inst5|Selector8~7\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Selector8~7_combout\ = (\inst5|Selector8~6_combout\) # ((\inst5|Selector8~4_combout\) # ((\inst5|Selector0~4_combout\ & \inst5|Selector8~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Selector8~6_combout\,
	datab => \inst5|Selector0~4_combout\,
	datac => \inst5|Selector8~4_combout\,
	datad => \inst5|Selector8~0_combout\,
	combout => \inst5|Selector8~7_combout\);

-- Location: LCCOMB_X34_Y13_N0
\inst5|Result[7]\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst5|Result\(7) = (GLOBAL(\En~clkctrl_outclk\) & ((\inst5|Selector8~7_combout\))) # (!GLOBAL(\En~clkctrl_outclk\) & (\inst5|Result\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \En~clkctrl_outclk\,
	datab => \inst5|Result\(7),
	datad => \inst5|Selector8~7_combout\,
	combout => \inst5|Result\(7));

-- Location: LCCOMB_X64_Y5_N4
\inst3|Mux0~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux0~0_combout\ = (\inst5|Result\(6) & (!\inst5|Result\(5) & (\inst5|Result\(4) $ (!\inst5|Result\(7))))) # (!\inst5|Result\(6) & (\inst5|Result\(4) & (\inst5|Result\(5) $ (!\inst5|Result\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux0~0_combout\);

-- Location: LCCOMB_X64_Y5_N6
\inst3|Mux1~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux1~0_combout\ = (\inst5|Result\(5) & ((\inst5|Result\(4) & ((\inst5|Result\(7)))) # (!\inst5|Result\(4) & (\inst5|Result\(6))))) # (!\inst5|Result\(5) & (\inst5|Result\(6) & (\inst5|Result\(4) $ (\inst5|Result\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux1~0_combout\);

-- Location: LCCOMB_X64_Y5_N16
\inst3|Mux2~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux2~0_combout\ = (\inst5|Result\(6) & (\inst5|Result\(7) & ((\inst5|Result\(5)) # (!\inst5|Result\(4))))) # (!\inst5|Result\(6) & (!\inst5|Result\(4) & (\inst5|Result\(5) & !\inst5|Result\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux2~0_combout\);

-- Location: LCCOMB_X64_Y5_N26
\inst3|Mux3~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux3~0_combout\ = (\inst5|Result\(5) & ((\inst5|Result\(4) & (\inst5|Result\(6))) # (!\inst5|Result\(4) & (!\inst5|Result\(6) & \inst5|Result\(7))))) # (!\inst5|Result\(5) & (!\inst5|Result\(7) & (\inst5|Result\(4) $ (\inst5|Result\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux3~0_combout\);

-- Location: LCCOMB_X64_Y5_N12
\inst3|Mux4~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux4~0_combout\ = (\inst5|Result\(5) & (\inst5|Result\(4) & ((!\inst5|Result\(7))))) # (!\inst5|Result\(5) & ((\inst5|Result\(6) & ((!\inst5|Result\(7)))) # (!\inst5|Result\(6) & (\inst5|Result\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux4~0_combout\);

-- Location: LCCOMB_X64_Y5_N14
\inst3|Mux5~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux5~0_combout\ = (\inst5|Result\(4) & (\inst5|Result\(7) $ (((\inst5|Result\(5)) # (!\inst5|Result\(6)))))) # (!\inst5|Result\(4) & (!\inst5|Result\(6) & (\inst5|Result\(5) & !\inst5|Result\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux5~0_combout\);

-- Location: LCCOMB_X64_Y5_N0
\inst3|Mux6~0\ : cycloneii_lcell_comb
-- Equation(s):
-- \inst3|Mux6~0_combout\ = (\inst5|Result\(4) & ((\inst5|Result\(7)) # (\inst5|Result\(6) $ (\inst5|Result\(5))))) # (!\inst5|Result\(4) & ((\inst5|Result\(5)) # (\inst5|Result\(6) $ (\inst5|Result\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \inst5|Result\(4),
	datab => \inst5|Result\(6),
	datac => \inst5|Result\(5),
	datad => \inst5|Result\(7),
	combout => \inst3|Mux6~0_combout\);

-- Location: PIN_L3,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(0));

-- Location: PIN_L2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(1));

-- Location: PIN_L9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(2));

-- Location: PIN_L6,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux3~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(3));

-- Location: PIN_L7,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux4~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(4));

-- Location: PIN_P9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|ALT_INV_Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(5));

-- Location: PIN_N9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\id[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst4|Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_id(6));

-- Location: PIN_AB23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(0));

-- Location: PIN_V22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(1));

-- Location: PIN_AC25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(2));

-- Location: PIN_AC26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(3));

-- Location: PIN_AB26,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(4));

-- Location: PIN_AB25,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(5));

-- Location: PIN_Y24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\InB[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst5|ALT_INV_neg~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_InB(6));

-- Location: PIN_AC16,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[15]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(15));

-- Location: PIN_U20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[14]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(14));

-- Location: PIN_AD10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[13]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(13));

-- Location: PIN_F11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[12]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(12));

-- Location: PIN_U17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[11]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(11));

-- Location: PIN_V17,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[10]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(10));

-- Location: PIN_V9,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[9]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(9));

-- Location: PIN_A20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[8]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => GND,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(8));

-- Location: PIN_AE12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[7]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux8~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(7));

-- Location: PIN_Y12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux9~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(6));

-- Location: PIN_AD12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux10~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(5));

-- Location: PIN_AF13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux11~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(4));

-- Location: PIN_U12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux12~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(3));

-- Location: PIN_V11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux13~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(2));

-- Location: PIN_AE13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst5|Equal1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(1));

-- Location: PIN_AA12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\opps[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst1|Mux15~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_opps(0));

-- Location: PIN_AF10,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(0));

-- Location: PIN_AB12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(1));

-- Location: PIN_AC12,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(2));

-- Location: PIN_AD11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(3));

-- Location: PIN_AE11,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(4));

-- Location: PIN_V14,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(5));

-- Location: PIN_V13,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RA[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst2|ALT_INV_Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RA(6));

-- Location: PIN_V20,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[0]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux0~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(0));

-- Location: PIN_V21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[1]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(1));

-- Location: PIN_W21,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[2]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(2));

-- Location: PIN_Y22,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[3]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux3~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(3));

-- Location: PIN_AA24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[4]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux4~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(4));

-- Location: PIN_AA23,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[5]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|Mux5~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(5));

-- Location: PIN_AB24,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: 24mA
\RB[6]~I\ : cycloneii_io
-- pragma translate_off
GENERIC MAP (
	input_async_reset => "none",
	input_power_up => "low",
	input_register_mode => "none",
	input_sync_reset => "none",
	oe_async_reset => "none",
	oe_power_up => "low",
	oe_register_mode => "none",
	oe_sync_reset => "none",
	operation_mode => "output",
	output_async_reset => "none",
	output_power_up => "low",
	output_register_mode => "none",
	output_sync_reset => "none")
-- pragma translate_on
PORT MAP (
	datain => \inst3|ALT_INV_Mux6~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	devoe => ww_devoe,
	oe => VCC,
	padio => ww_RB(6));
END structure;


