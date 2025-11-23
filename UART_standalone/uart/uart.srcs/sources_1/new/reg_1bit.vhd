library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity reg_1bit is
  Port ( RESET : in std_logic;
         CLK : in std_logic;
         ENABLE : in std_logic;
         D : in std_logic;
         Q : out std_logic );
end reg_1bit;

architecture Behavioral of reg_1bit is

begin

process(RESET, CLK, ENABLE, D)
begin
    if RESET = '1' then
        Q <= '1';
    elsif rising_edge(CLK) then
        if ENABLE = '1' then
            Q <= D;
        end if;
    end if;
end process;

end Behavioral;
