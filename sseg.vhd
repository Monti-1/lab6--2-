LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY sseg IS
    PORT (
        bcd  : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);  -- 4-bit BCD input (0 to F)
        neg  : IN  STD_LOGIC;
        leds : OUT STD_LOGIC_VECTOR(0 TO 6);     -- 7-segment display output
        ledn : OUT STD_LOGIC_VECTOR(0 TO 6)      -- Negative indicator
    );
END sseg;

ARCHITECTURE Behavior OF sseg IS
BEGIN
    PROCESS (bcd, neg)
    BEGIN
        -- Control for negative sign (ledn)
        IF (neg = '0') THEN
            ledn <= NOT "0000000";  -- All segments off for no negative sign
        ELSE
            ledn <= NOT "0000001";  -- Display negative sign
        END IF;

        -- BCD to 7-segment display decoder
        CASE bcd IS
            WHEN "0000" => leds <= NOT "1111110";  -- Display 0
            WHEN "0001" => leds <= NOT "0110000";  -- Display 1
            WHEN "0010" => leds <= NOT "1101101";  -- Display 2
            WHEN "0011" => leds <= NOT "1111001";  -- Display 3
            WHEN "0100" => leds <= NOT "0110011";  -- Display 4
            WHEN "0101" => leds <= NOT "1011011";  -- Display 5
            WHEN "0110" => leds <= NOT "1011111";  -- Display 6
            WHEN "0111" => leds <= NOT "1110000";  -- Display 7
            WHEN "1000" => leds <= NOT "1111111";  -- Display 8
            WHEN "1001" => leds <= NOT "1111011";  -- Display 9
            WHEN "1010" => leds <= NOT "1110111";  -- Display A
            WHEN "1011" => leds <= NOT "0011111";  -- Display B
            WHEN "1100" => leds <= NOT "1001110";  -- Display C
            WHEN "1101" => leds <= NOT "0111101";  -- Display D
            WHEN "1110" => leds <= NOT "1001111";  -- Display E
            WHEN "1111" => leds <= NOT "1000111";  -- Display F
            WHEN OTHERS => leds <= NOT "0000000";  -- Turn off display for invalid input
        END CASE;
    END PROCESS;
END Behavior;
