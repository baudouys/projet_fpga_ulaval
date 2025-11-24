library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Generateur_Trame_UART is
    Port (
        clk         : in  STD_LOGIC;       -- Horloge
        reset       : in  STD_LOGIC;       -- Reset
        h_found     : in  STD_LOGIC;       -- Indique si le point est trouve
        x           : in  STD_LOGIC_VECTOR(10 downto 0); -- Position x du point (11 bits)
        y           : in  STD_LOGIC_VECTOR(10 downto 0); -- Position y du point (11 bits)
        trame_bus   : out STD_LOGIC_VECTOR(23 downto 0) -- Bus de sortie de 24 bits
        -- start       : out STD_LOGIC        -- Signal indiquant qu'on est pret a envoyer la trame (inclus dans le bus)
    );
end Generateur_Trame_UART;

architecture Behavioral of Generateur_Trame_UART is
    -- Registres pour stocker les données à envoyer
    signal x_reg : STD_LOGIC_VECTOR(10 downto 0);
    signal y_reg : STD_LOGIC_VECTOR(10 downto 0);
    signal h_found_reg : STD_LOGIC;
begin
    process(clk, reset)
        variable trame_temp : STD_LOGIC_VECTOR(23 downto 0);
    begin
        if reset = '1' then
            trame_bus <= (others => '0');
            -- start <= '0';
        elsif rising_edge(clk) then
            -- Chargement des entrées dans les registres
            x_reg <= x;
            y_reg <= y;
            h_found_reg <= h_found;

            -- Construction de la trame : [start, h_found, x(10..0), y(10..0)]
            trame_temp(23) := '1';  -- start (une fois les chargements termines, la trame est prete a etre envoyee)
            trame_temp(22) := h_found_reg;  -- h_found
            trame_temp(21 downto 11) := x_reg(10 downto 0);  -- 11 bits de x
            trame_temp(10 downto 0) := y_reg(10 downto 0);  -- 11 bits de y

            trame_bus <= trame_temp;
            -- start <= '1';
        end if;
    end process;
end Behavioral;
