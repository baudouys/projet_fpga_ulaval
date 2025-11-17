---------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date: 11/16/2025 04:51:07 PM
-- Design Name:
-- Module Name: module_marqueur_de_H - Behavioral
-- Project Name:
-- Target Devices:
-- Tool Versions:
-- Description:
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity module_marqueur_de_H is
    generic (
    H_ACTIVE : integer := 1600;
    V_ACTIVE : integer := 1200;
    DOT_HALF_SIZE : integer := 5 -- doit etre impair
    );
    Port ( h_found : in STD_LOGIC;
           position_x : in STD_LOGIC_vector(10 downto 0);
           position_y : in STD_LOGIC_vector(10 downto 0);
           Data_in : in STD_LOGIC_vector(23 downto 0);
           Data_out : out STD_LOGIC_vector(23 downto 0);
           vid_pVSync : in std_logic;
           vid_pHSync : in std_logic;
           vid_pVDE : in STD_LOGIC;
           clk : in STD_LOGIC);
end module_marqueur_de_H;

architecture rtl of module_marqueur_de_H is


-- Pixel rouge (plus facile a implementer)
constant RED_PIXEL : std_logic_vector(23 downto 0):= x"FF0000";


-- Signaux de compteur de position du pixel courant (dans la zone active)
signal x_count : integer range 0 to H_ACTIVE-1 := 0;
signal y_count : integer range 0 to V_ACTIVE-1 := 0;

-- Signaux de positon du pixel detecter
signal pos_x_int : integer range 0 to H_ACTIVE-1 := 0;
signal pos_y_int : integer range 0 to V_ACTIVE-1 := 0;

-- Signaux si on dessine le pixel courant en rouge
signal draw_red : std_logic:='0';


-- Signaux de Test (avant d'avoir les vrais entrees sans la presence du detecteur)


signal position_x_test : std_logic_vector(10 downto 0):="01100100000";
signal position_y_test : std_logic_vector(10 downto 0):="01000011100";


begin

-- Si on trouve le h, mettre les valeurs des vecteurs x et y d'entrée sous forme d'integer
process(clk)
begin
    if rising_edge(clk) then
        if (h_found='1') then
            pos_x_int <= to_integer(unsigned(position_x));
            pos_y_int <= to_integer(unsigned(position_y));
        end if;
    end if;
end process;

    -- gestion position pixel
    process (clk)
    begin
        if rising_edge(clk) then
            if vid_pVSync = '1' then
                x_count <= 0;
            elsif vid_pHSync = '1' then
                x_count <= 0;
            elsif vid_pVDE = '1' then
                x_count <= x_count + 1;
            end if;
        end if;
    end process;

    -- gestion position pixel
    process (vid_pHSync)
    begin
        if rising_edge(vid_pHSync) then
            if vid_pVSync = '1' then
                y_count <= 0;
            else
                y_count<=y_count+1;
            end if;
        end if;
    end process;


-- Choisir si il faut mettre du rouge
process(clk)
begin
    if rising_edge(clk) then
        if (vid_pVDE = '1' and h_found = '1') then
            if (x_count >= pos_x_int - DOT_HALF_SIZE) and
               (x_count <= pos_x_int + DOT_HALF_SIZE) and
               (y_count >= pos_y_int - DOT_HALF_SIZE) and
               (y_count <= pos_y_int + DOT_HALF_SIZE) then
               draw_red <= '1';
            else
               draw_red <= '0';
            end if;
        else
            draw_red <= '0';
        end if;                   
    end if;
end process;

--Selection de couleur de la sortie
process(clk)
begin
    if rising_edge(clk) then
        if (vid_pVDE = '1' and draw_red = '1') then
            data_out <= RED_PIXEL;
        else
            data_out <= data_in;    
        end if;
    end if;
end process;        
end rtl;