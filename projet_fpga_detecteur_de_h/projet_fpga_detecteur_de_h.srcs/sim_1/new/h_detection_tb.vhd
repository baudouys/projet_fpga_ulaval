library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity h_detection_tb is
end h_detection_tb;

architecture sim of h_detection_tb is

    signal pixelClk   : std_logic := '0';
    signal vid_pHSync : std_logic := '0';
    signal vid_pVSync : std_logic := '0';
    signal vid_pVDE   : std_logic := '0';
    signal vid_pData  : std_logic_vector(23 downto 0) := (others=>'0');

    signal led_r, led_g, led_b : std_logic_vector(1 downto 0);
    signal led_test : std_logic_vector(3 downto 0);
    signal cx, cy : std_logic_vector(10 downto 0);

    constant FRAME_W : integer := 1600;
    constant FRAME_H : integer := 1000;

begin

    -- DUT
    UUT : entity work.h_detection
        port map (
            pixelClk => pixelClk,
            vid_pHSync => vid_pHSync,
            vid_pVSync => vid_pVSync,
            vid_pVDE => vid_pVDE,
            vid_pData => vid_pData,
            LED_R => led_r,
            LED_G => led_g,
            LED_B => led_b,
            LED_TEST => led_test,
            x => cx,
            y => cy
        );

    -- Clock 125 MHz
    pixelClk <= not pixelClk after 4 ns;

    -- Stimulus
    process
        variable x : integer := 0;
        variable y : integer := 0;
    begin

        wait for 20 ns;

        -- 3 frames
        for frame in 0 to 2 loop

            vid_pVSync <= '1';
            wait for 100 ns;
            vid_pVSync <= '0';

            for y in 0 to FRAME_H-1 loop
                vid_pHSync <= '1';
                vid_pVDE <= '0';
                wait for 50 ns;
                vid_pHSync <= '0';

                for x in 0 to FRAME_W-1 loop
                    vid_pVDE <= '1';

                    if (x >= 95 and x <= 105 and
                        y >= 45 and y <= 55) then
                        vid_pData <= x"FF00FF"; -- jaune
                    else
                        vid_pData <= x"000000";
                    end if;

                    wait for 8 ns;
                end loop;

                vid_pVDE <= '0';
            end loop;
        end loop;

        wait;
    end process;

end sim;
