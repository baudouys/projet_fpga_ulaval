library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rdc_load_Nbits is
    generic ( N : integer := 16 );
    Port ( RESET : in STD_LOGIC;
           CLK : in STD_LOGIC;
           ENABLE : in STD_LOGIC;
           MODE : in STD_LOGIC;
           INPUT : in STD_LOGIC;
           LOAD : in STD_LOGIC_VECTOR (N - 1 downto 0);
           OUTPUT : out STD_LOGIC_VECTOR (N - 1 downto 0));
end rdc_load_Nbits;

architecture Behavioral of rdc_load_Nbits is

component mux is
  Port ( MODE : in std_logic;
         A, B : in std_logic;
         Q : out std_logic );
end component mux;


component reg_1bit is
  Port ( RESET : in std_logic;
         CLK : in std_logic;
         ENABLE : in std_logic;
         D : in std_logic;
         Q : out std_logic );
end component reg_1bit;

signal q_int : std_logic_vector(N - 1 downto 0);
signal d_int : std_logic_vector(N - 1 downto 0);

begin

mux_0 : mux port map (MODE => MODE, A => INPUT, B => LOAD(N-1), Q => d_int(N-1));
mux_i : for i in N - 2 downto 0 generate
    mux_ii : mux port map (MODE => MODE, A => q_int(i + 1), B => LOAD(i), Q => d_int(i));
end generate;

reg_i : for i in N - 1 downto 0 generate
    reg : reg_1bit port map (RESET => RESET, CLK => CLK, ENABLE => ENABLE, D => d_int(i), Q => q_int(i));
end generate;

OUTPUT <= q_int;


end Behavioral;
