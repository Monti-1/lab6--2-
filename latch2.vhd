LIBRARY ieee;
USE ieee.std_logic_1164.all;
entity latch2 IS
port (B : in std_logic_vector(7 downto 0) ; -- 8-bit A input
		clk : in std_logic;
		Q : out std_logic_vector(7 downto 0)) ; -- 8-bit output
end latch2;

architecture behavior of latch2 is
begin
	process (clk)
	begin
		if (clk'EVENT AND clk = '1') then
			Q <= B ;
		end if ;
	end process;
end behavior;