library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_color_region_detector is
end tb_color_region_detector;

architecture sim of tb_color_region_detector is
  -- constantes de simulation
  constant FRAME_W  : integer := 640;
  constant FRAME_H  : integer := 480;

  -- signaux reliés au DUT
  signal pixelClk   : std_logic := '0';
  signal vid_pHSync : std_logic := '0';
  signal vid_pVSync : std_logic := '0';
  signal vid_pVDE   : std_logic := '0';
  signal vid_pData  : std_logic_vector(23 downto 0) := (others => '0');
  signal LED_R, LED_G, LED_B : std_logic_vector(1 downto 0);

  -- pour simuler un pixel rouge dominant
  constant RED_PIXEL   : std_logic_vector(23 downto 0) := x"FF0000";
  constant GREEN_PIXEL : std_logic_vector(23 downto 0) := x"00FF00";
  constant BLUE_PIXEL  : std_logic_vector(23 downto 0) := x"0000FF";
  constant BLACK_PIXEL : std_logic_vector(23 downto 0) := x"000000";

begin
  ------------------------------------------------------------------
  -- Horloge pixel (25 MHz)
  ------------------------------------------------------------------
  process
  begin
    pixelClk <= '0';
    wait for 20 ns;
    pixelClk <= '1';
    wait for 20 ns;
  end process;

  ------------------------------------------------------------------
  -- Instanciation du module à tester
  ------------------------------------------------------------------
  uut: entity work.color_region_detector
    port map (
      pixelClk   => pixelClk,
      vid_pHSync => vid_pHSync,
      vid_pVSync => vid_pVSync,
      vid_pVDE   => vid_pVDE,
      vid_pData  => vid_pData,
      LED_R      => LED_R,
      LED_G      => LED_G,
      LED_B      => LED_B
    );

  ------------------------------------------------------------------
  -- Génération du flux vidéo simplifié
  ------------------------------------------------------------------
  process
    variable x, y : integer;
  begin
    for frame in 0 to 5 loop  -- simuler 6 frames
      vid_pVSync <= '0';
      for y in 0 to FRAME_H-1 loop
        vid_pHSync <= '0';
        for x in 0 to FRAME_W-1 loop
          vid_pVDE <= '1';

          -- définir zone centrale rouge
          if (x > FRAME_W/3 and x < 2*FRAME_W/3) and
             (y > FRAME_H/3 and y < 2*FRAME_H/3) then
            vid_pData <= RED_PIXEL;
          else
            vid_pData <= BLACK_PIXEL;
          end if;

          wait until rising_edge(pixelClk);
        end loop;

        -- fin de ligne
        vid_pVDE <= '0';
        vid_pHSync <= '1';
        wait until rising_edge(pixelClk);
        vid_pHSync <= '0';
      end loop;

      -- fin de frame
      vid_pVSync <= '1';
      wait until rising_edge(pixelClk);
      vid_pVSync <= '0';
      wait for 200 us;  -- intervalle entre frames
    end loop;

    wait;
  end process;

end sim;
