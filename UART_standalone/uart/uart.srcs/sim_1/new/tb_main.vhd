library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library std;
use std.textio.all;
use ieee.std_logic_textio.all;


entity tb_main is
--  Port ( );
end tb_main;

architecture Behavioral of tb_main is

component rdc_load_Nbits is
    generic ( N : integer := 16 );
    Port ( RESET : in STD_LOGIC;
           CLK : in STD_LOGIC;
           ENABLE : in STD_LOGIC;
           MODE : in STD_LOGIC;
           INPUT : in STD_LOGIC;
           LOAD : in STD_LOGIC_VECTOR (N - 1 downto 0);
           OUTPUT : out STD_LOGIC_VECTOR (N - 1 downto 0));
end component rdc_load_Nbits;

component transmetteur_UART is
  generic ( data_in_size : integer := 16 );
  Port ( RESET : in std_logic;
         CLK : in std_logic;
         START : in std_logic;
         DATA_IN : in std_logic_vector(data_in_size - 1 downto 0);
         OCCUPE : out std_logic;
         TERMINE : out std_logic;
         TX : out std_logic
);
end component transmetteur_UART;

constant clk_period : time := 8 ns;
constant baud_period : time := 52083 ns;

constant DATA_SIZE       : integer := 8;
signal TEST_DATA       : std_logic_vector(DATA_SIZE-1 downto 0) := x"AB"; 

signal RESET : std_logic;
signal CLK : std_logic;
signal ENABLE : std_logic;
signal MODE : std_logic;
signal INPUT : std_logic := '0';
signal LOAD : std_logic_vector(3 downto 0);
signal OUTPUT : std_logic_vector(3 downto 0);

signal DATA_IN : std_logic_vector(DATA_SIZE - 1 downto 0);
signal START : std_logic;
signal OCCUPE : std_logic;
signal TERMINE : std_logic;
signal TX : std_logic;

begin

process 
begin

    CLK <= '1';
    wait for clk_period / 2;
    CLK <= '0';
    wait for clk_period / 2;
    
end process;


process
    constant FRAME_BITS : integer := 10;
    constant NUM_CHUNKS : integer := (DATA_SIZE + 7) / 8; 
    
    variable expected_bits : std_logic_vector(FRAME_BITS - 1 downto 0); 
    
    variable current_data_chunk : std_logic_vector(7 downto 0);
    variable l : line;
    variable v_padded_data : std_logic_vector((NUM_CHUNKS * 8) - 1 downto 0);
begin
    v_padded_data := (others => '0');
    v_padded_data(DATA_SIZE - 1 downto 0) := TEST_DATA;
    
    DATA_IN <= TEST_DATA;
    RESET   <= '1';
    START   <= '0';
    wait for 5 * CLK_PERIOD;

    RESET <= '0';
    
    START <= '1';
    wait for CLK_PERIOD;
    START <= '0';
    
    while OCCUPE = '0' loop
        wait for CLK_PERIOD;
    end loop;
    
    report "--- Starting multi-byte transmission (" & integer'image(NUM_CHUNKS) & " chunks) ---" severity note;

    for chunk_idx in 0 to NUM_CHUNKS - 1 loop
        l := new string'("");
        current_data_chunk := v_padded_data((chunk_idx * 8) + 7 downto (chunk_idx * 8));

        expected_bits(0) := '0'; 
        for i in 0 to 7 loop
            expected_bits(i+1) := current_data_chunk(i); 
        end loop;
        expected_bits(9) := '1';
        
        write(l, current_data_chunk);
        report "Checking CHUNK " & integer'image(chunk_idx) & " for data: " & l.all severity note;
        
        for i in 0 to FRAME_BITS - 1 loop
            wait for BAUD_PERIOD / 2;
            assert TX = expected_bits(i)
            report "TX ERROR in CHUNK " & integer'image(chunk_idx) & 
                   " at bit " & integer'image(i) &
                   ". Expected=" & std_logic'image(expected_bits(i)) &
                   ", Got=" & std_logic'image(TX)
            severity failure;
            wait for BAUD_PERIOD / 2;
        end loop;
        
        report "Chunk " & integer'image(chunk_idx) & " OK!" severity note;
       
        
    end loop;
    
    while TERMINE = '0' loop
        wait for CLK_PERIOD;
    end loop;

    report "--- All Frames Sent Successfully! ---" severity note;

    wait;
end process;

--dut : rdc_load_Nbits 
--generic map ( N => 4 )
--port map(
--    RESET => RESET,
--    CLK => CLK,
--    ENABLE => ENABLE,
--    MODE => MODE,
--    INPUT => INPUT,
--    LOAD => LOAD,
--    OUTPUT => OUTPUT
--);

dut : transmetteur_UART 
generic map ( data_in_size => DATA_SIZE )
port map(
    RESET => RESET,
    CLK => CLK,
    START => START,
    DATA_IN => DATA_IN,
    OCCUPE => OCCUPE,
    TERMINE => TERMINE,
    TX => TX
);




end Behavioral;
