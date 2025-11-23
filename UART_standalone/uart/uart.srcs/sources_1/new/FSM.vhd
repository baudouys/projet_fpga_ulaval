library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_arith.all;  
use ieee.std_logic_unsigned.all;


entity transmetteur_UART is
  generic( data_in_size : integer := 10 );
  Port ( RESET : in std_logic;
         CLK : in std_logic;
         START : in std_logic;
         DATA_IN : in std_logic_vector(data_in_size - 1 downto 0);
         OCCUPE : out std_logic;
         TERMINE : out std_logic;
         TX : out std_logic;
         TOGGLE_TX: in std_logic
);
end transmetteur_UART;

architecture Behavioral of transmetteur_UART is

type States is (IDLE, LOADING, STARTING_BIT, DATA_BITS, END_BIT, END_STATE);
signal state_current_fsm : States;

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

signal ENABLE : std_logic;
signal MODE : std_logic;
signal INPUT : std_logic;
signal LOAD : std_logic_vector(9 downto 0);
signal OUTPUT : std_logic_vector(9 downto 0);

signal compteur : std_logic_vector(15 downto 0);
signal compteur_2 : std_logic_vector(15 downto 0);

signal bit_count : std_logic_vector(31 downto 0);
signal data_reg : std_logic_vector(data_in_size - 1 downto 0);

signal bits_to_send_slv : std_logic_vector(31 downto 0);

begin

inst_reg_dec : rdc_load_Nbits 
generic map ( N => 10 )
port map(
    RESET => RESET,
    CLK => CLK,
    ENABLE => ENABLE,
    MODE => MODE,
    INPUT => INPUT,
    LOAD => LOAD,
    OUTPUT => OUTPUT
);

bits_to_send_slv <= conv_std_logic_vector(data_in_size, 32);

process(RESET, CLK, START, DATA_IN)
begin
    if RESET = '1' then
        MODE <= '0';
        ENABLE <= '0';
        LOAD <= (others => '1');
        compteur <= x"196E";
        compteur_2 <= x"0008";
        OCCUPE <= '0';
        TERMINE <= '0';
        INPUT <= '1';
        bit_count <= (others => '0');
        data_reg <= (others => '0');
        state_current_fsm <= IDLE;
    elsif rising_edge(CLK) then
        case state_current_fsm is
            when IDLE =>
                MODE <= '0';
                ENABLE <= '0';
                LOAD <= (others => '1');
                OCCUPE <= '0';
                compteur <= x"196E";
                compteur_2 <= x"0008";
                TERMINE <= '0';
                bit_count <= (others => '0');
                if START = '1' then
                    data_reg <= DATA_IN;
                    bit_count <= bits_to_send_slv;
                    state_current_fsm <= LOADING;
                else
                    state_current_fsm <= IDLE;
                end if;
            when LOADING =>
                OCCUPE <= '1';
                MODE <= '1';
                ENABLE <= '1';
                LOAD <= '1' & data_reg(7 downto 0) & '0';
                state_current_fsm <= STARTING_BIT;
            when STARTING_BIT =>
                MODE <= '0';
                ENABLE <= '0';
                compteur <= compteur - 1;
                if compteur = x"196E" then
                    state_current_fsm <= STARTING_BIT;
                elsif compteur = x"0" then
                    state_current_fsm <= DATA_BITS;
                    compteur <= x"196E";
                else
                    state_current_fsm <= STARTING_BIT;
                end if;
            when DATA_BITS =>
                compteur <= compteur - 1;
                if compteur = x"196E" then
                    ENABLE <= '1';
                    state_current_fsm <= DATA_BITS;
                elsif compteur = x"0" then
                    compteur <= x"196E";
                    compteur_2 <= compteur_2 - 1;
                    state_current_fsm <= DATA_BITS;
                else
                    ENABLE <= '0';
                    state_current_fsm <= DATA_BITS;
                end if;
                
                if compteur_2 = x"0" then
                    state_current_fsm <= END_BIT;
                else
                    state_current_fsm <= DATA_BITS;
                end if;
                
                
            when END_BIT =>
                compteur <= compteur - 1;
                if compteur = x"196E" then
                    ENABLE <= '1';
                    state_current_fsm <= END_BIT;
                elsif compteur = x"0" then
                    state_current_fsm <= END_STATE;
                    compteur <= x"196E";
                else
                    ENABLE <= '0';
                    state_current_fsm <= END_BIT;
                end if;
            when END_STATE =>
                if bit_count > x"00000008" then 
                    bit_count <= bit_count - x"00000008";
                    
                    data_reg <= "00000000" & data_reg(data_in_size - 1 downto 8);
                    compteur_2 <= x"0008";
                    state_current_fsm <= LOADING;
                else
                    TERMINE <= '1';
                    state_current_fsm <= IDLE;
                end if;
            
            when others =>
                state_current_fsm <= IDLE;
         
        end case;
    end if;
end process;

TX <= OUTPUT(0);


end Behavioral;
