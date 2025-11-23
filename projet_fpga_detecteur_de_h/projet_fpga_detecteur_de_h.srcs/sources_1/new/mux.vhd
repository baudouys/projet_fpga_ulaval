library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux is
  Port ( MODE : in std_logic;
         A, B : in std_logic;
         Q : out std_logic );
end mux;

architecture Behavioral of mux is

begin

Q <= A when MODE = '0' else B;

end Behavioral;
