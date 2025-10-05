LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;
entity ALU is -- ALU unit includes Reg. 3
port (Reg1, Reg2 : in std_logic_vector(7 downto 0); -- 8-bit inputs A & B from Reg. 1 & Reg. 2
		opcode : in std_logic_vector(15 downto 0); -- 8-bit opcode from Decoder
		neg: OUT STD_LOGIC;
		R1, R2: out std_logic_vector(3 downto 0) );
end ALU;
architecture calculation of ALU is
SIGNAL Sum : STD_LOGIC_VECTOR(8 DOWNTO 0);   
SIGNAL B_MOD, Result: STD_LOGIC_VECTOR(7 DOWNTO 0);
begin
	process (Reg1, Reg2, opcode)
	begin
		neg <= '0';
		case opcode is
			when "0000000000000001" =>
				Sum <= ('0' & Reg1) + ('0' & Reg2);
				Result <= Sum(7 DOWNTO 0);
			when "0000000000000010" =>
			 -- Modify Y based on Cin (acts as Add/Sub control)
			 B_MOD <= NOT Reg2;               -- XOR Y with Cin to subtract

			 -- Perform addition or subtraction based on Y_modified and Cin
			 Sum <= ('0' & Reg1) + ('0' & B_MOD);                       -- Concatenate '0' for 5-bit sum

			 -- Assign the result to output S (lower 4 bits of the sum)
			 
			 IF (Sum(7) = '1') THEN
				neg <= '1';
				Result <= NOT (Sum(7 DOWNTO 0) + Sum(8));
			 ELSE 
				Result <= Sum(7 DOWNTO 0) + Sum(8);
			 END IF;
			when "0000000000000100" =>
			Result <= not Reg1;
			when "0000000000001000" =>
			Result <= not(Reg1 and Reg2);
			when "0000000000010000" =>
			Result <= not (Reg1 or Reg2);
			when "0000000000100000" =>
			Result <= Reg1 and Reg2;
			when "0000000001000000" =>
			Result <= Reg1 XOR Reg2;
			when "0000000010000000" =>
			Result <= Reg1 OR Reg2;
			when "0000000100000000" =>
				Result <= (Reg1(3 downto 0) & "0000") + ("0000" & Reg1(7 downto 4)) - "10000000";
			when "0000001000000000" =>
			 Result <= Reg2 XOR Reg1 - "1000";
			when "0000010000000000" =>
			Result(0) <= Reg2(7);
			Result(1) <= Reg2(6);
			Result(2) <= Reg2(5);
			Result(3) <= Reg2(4);
			Result(4) <= Reg2(3);
			Result(5) <= Reg2(2);
			Result(6) <= Reg2(1);
			Result(7) <= Reg2(0);

			when "0000100000000000" =>
			 -- Perform addition or subtraction based on Y_modified and Cin
			 Sum <= ('0' & Reg1) + ('0' & Reg2) + "11111101"  - "1000";                       -- Concatenate '0' for 5-bit sum

			 -- Assign the result to output S (lower 4 bits of the sum)
			 IF (Sum(7) = '1') THEN
				neg <= '1';
				Result <= NOT (Sum(7 DOWNTO 0) + Sum(8));
			 ELSE 
				Result <= Sum(7 DOWNTO 0) + Sum(8);
			 END IF;
			when "0001000000000000" =>
			Result(1 DOWNTO 0) <= Reg1(7 downto 6);
			Result(7 downto 2) <= Reg2(5 downto 0);
			when "0010000000000000" =>
			Result(0) <= not Reg2(0);
			Result(1) <= Reg2(1);
			Result(2) <= not Reg2(2);
			Result(3) <= Reg2(3);
			Result(4) <= not Reg2(4);
			Result(5) <= Reg2(5);
			Result(6) <= not Reg2(6);
			Result(7) <= Reg2(7);
			
			when "0100000000000000" =>
			Result(3 DOWNTO 0) <= Reg1(3 downto 0) - "1000";
			Result(7 downto 4) <= Reg2(7 downto 4);
			when "1000000000000000" =>
			Result(7 downto 6) <= "00";
			Result(5 downto 0) <= Reg2(7 downto 2);
			when others =>
			-- Don’t care, do nothing
		end case;
		R1 <= Result(3 DOWNTO 0);
		R2 <= Result(7 DOWNTO 4);
	end process ;
end calculation ;