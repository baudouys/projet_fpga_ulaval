

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity test_tx is
    Port ( TX : out std_logic;
           TOGGLE_TX : in STD_LOGIC;
           LED: out std_logic );
end test_tx;

architecture Behavioral of test_tx is

begin

TX <= TOGGLE_TX;
LED <= TOGGLE_TX;

end Behavioral;
