LIBRARY ieee;
USE ieee.std_logic_1164.all;
entity latch1 IS
port (A : in std_logic_vector(7 downto 0) ; -- 8-bit A input
		clk : in std_logic;
		Q : out std_logic_vector(7 downto 0)) ; -- 8-bit output
end latch1;

architecture behavior of latch1 is
begin
	process (clk)
	begin
		if (clk'EVENT AND clk = '1') then
			Q <= A ;
		end if ;
	end process;
end behavior;