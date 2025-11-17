library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity h_detection is
  port (
    pixelClk   : in  STD_LOGIC;
    vid_pHSync : in  STD_LOGIC;
    vid_pVSync : in  STD_LOGIC;
    vid_pVDE   : in  STD_LOGIC;
    vid_pData  : in  STD_LOGIC_VECTOR(23 downto 0);
    LED_R      : out STD_LOGIC_VECTOR(1 downto 0);
    LED_G      : out STD_LOGIC_VECTOR(1 downto 0);
    LED_B      : out STD_LOGIC_VECTOR(1 downto 0);
    LED_TEST   : out STD_LOGIC_VECTOR(3 downto 0);
    x : out STD_LOGIC_VECTOR(10 downto 0);
    y : out STD_LOGIC_VECTOR(10 downto 0);
    h_found : out std_logic
  );
end h_detection;

architecture rtl of h_detection is

    signal jaune_count : unsigned(31 downto 0) := (others => '0');
    signal vid_pVSync_prev : std_logic := '0';
    
    -- Accumulateurs pour le centre de masse
    signal sum_x : unsigned(31 downto 0) := (others => '0');
    signal sum_y : unsigned(31 downto 0) := (others => '0');

    -- Résultat final
    signal center_x : unsigned(10 downto 0) := (others => '0');
    signal center_y : unsigned(10 downto 0) := (others => '0');
    
    constant FRAME_WIDTH : integer := 1600;
    constant FRAME_HEIGHT : integer := 1200;
    
    signal xcount : integer := 0;
    signal ycount : integer := 0;

begin
    
    -- gestion position pixel
    process (pixelClk)
    begin
        if rising_edge(pixelClk) then
            if vid_pVSync = '1' then
                xcount <= 0;
            elsif vid_pHSync = '1' then
                xcount <= 0;
            elsif vid_pVDE = '1' then
                xcount <= xcount + 1;
            end if;
        end if;
    end process;

    -- gestion position pixel
    process (vid_pHSync)
    begin
        if rising_edge(vid_pHSync) then
            if vid_pVSync = '1' then
                ycount <= 0;
            else
                ycount<=ycount+1;
            end if;
        end if;
    end process;

    process (pixelClk)
    begin
        if rising_edge(pixelClk) then
            vid_pVSync_prev <= vid_pVSync;
            if vid_pVSync_prev='0' and vid_pVSync='1' then
                if jaune_count > 10 then
                    center_x <= resize(sum_x / jaune_count, 11);
                    center_y <= resize(sum_y / jaune_count, 11);
                    h_found  <= '1';
                else
                    h_found<='0';
                end if;
                sum_x <= (others => '0');
                sum_y <= (others => '0');
                jaune_count <= (others => '0');
            elsif vid_pVDE='1' then
                if unsigned(vid_pData(23 downto 16)) > 144 and unsigned(vid_pData(15 downto 8)) < 80 and unsigned(vid_pData(7 downto 0)) > 144 then
                    jaune_count <= jaune_count + 1;
                    sum_x <= sum_x + to_unsigned(xcount, 32);
                    sum_y <= sum_y + to_unsigned(ycount, 32);
                else
                end if;
            end if;
        end if;
    end process;
    
    x <= std_logic_vector(center_x);
    y <= std_logic_vector(center_y);
    
end rtl;
