library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Clignotement_LED is
    Port (
        X               : in  STD_LOGIC_VECTOR(10 downto 0);
        Y               : in  STD_LOGIC_VECTOR(10 downto 0);
        h_found         : in  STD_LOGIC;
        clk             : in  STD_LOGIC;  -- Horloge pour le clignotement
        LED_1           : out STD_LOGIC;  -- Moteur gauche (aller a droite)
        LED_2           : out STD_LOGIC;  -- Moteur droite (aller a gauche)
        LED_3           : out STD_LOGIC;  -- Moteur arrière (aller en haut)
        LED_4           : out STD_LOGIC   -- Moteur avant (aller en bas)
    );
end Clignotement_LED;

architecture Behavioral of Clignotement_LED is
    -- Signaux internes
    signal X_signed : signed(10 downto 0);
    signal Y_signed : signed(10 downto 0);
    signal distance_x : natural range 0 to 1920;  -- Distance max en X = 1920
    signal distance_y : natural range 0 to 1080;  -- Distance max en Y = 1080
    signal Activation_moteur_1, Activation_moteur_2, Activation_moteur_3, Activation_moteur_4 : STD_LOGIC;

    -- Signaux de clignotement pour chaque LED
    signal clignotement_1 : STD_LOGIC := '0';
    signal clignotement_2 : STD_LOGIC := '0';
    signal clignotement_3 : STD_LOGIC := '0';
    signal clignotement_4 : STD_LOGIC := '0';

    -- Compteurs pour chaque signal de clignotement
    signal compteur_1 : natural range 0 to 10000 := 0;
    signal compteur_2 : natural range 0 to 10000 := 0;
    signal compteur_3 : natural range 0 to 10000 := 0;
    signal compteur_4 : natural range 0 to 10000 := 0;

    -- Seuil de clignotement pour chaque LED
    signal seuil_clignotement_1 : natural range 0 to 10000 := 10000;
    signal seuil_clignotement_2 : natural range 0 to 10000 := 10000;
    signal seuil_clignotement_3 : natural range 0 to 10000 := 10000;
    signal seuil_clignotement_4 : natural range 0 to 10000 := 10000;
begin
    -- Conversion des entrees en signed pour calculer la distance
    X_signed <= signed(X);
    Y_signed <= signed(Y);

    -- Signaux d'activation des moteurs avec l'instanciation du controleur de moteur
    controleur: entity work.Controleur_moteur
        port map (
            X => X,
            Y => Y,
            h_found => h_found,
            Activation_moteur_1 => Activation_moteur_1, -- Moteur gauche pour aller a droite
            Activation_moteur_2 => Activation_moteur_2, -- Moteur droite pour aller a gauche
            Activation_moteur_3 => Activation_moteur_3, -- Moteur arriere pour aller en haut de l'image
            Activation_moteur_4 => Activation_moteur_4  -- Moteur avant pour aller en bas de l'image
        );

    -- Calcul des distances en X et en Y
    process(X_signed, Y_signed)
    begin
        -- Distance absolue en X
        if to_integer(X_signed) > 0 then
            distance_x <= to_integer(X_signed);
        else
            distance_x <= -to_integer(X_signed);
        end if;

        -- Distance absolue en Y
        if to_integer(Y_signed) > 0 then
            distance_y <= to_integer(Y_signed);
        else
            distance_y <= -to_integer(Y_signed);
        end if;
    end process;

    -- Determination du seuil de clignotement pour chaque LED
    process(distance_x, distance_y, Activation_moteur_1, Activation_moteur_2, Activation_moteur_3, Activation_moteur_4)
    begin
        -- LED1 (moteur gauche, aller a droite) : depend de la distance en X si X est positif
        if Activation_moteur_1 = '1' then
            if distance_x > 0 then
                if (10000 - (distance_x * 5)) > 100 then -- facteur de 5 pour ajuster la sensibilite
                    seuil_clignotement_1 <= 10000 - (distance_x * 5);
                else
                    seuil_clignotement_1 <= 100; -- Clignotement tres rapide, on est loin de H en X
                end if;
            else
                seuil_clignotement_1 <= 10000; -- Clignotement tres lent, on est sur le point H
            end if;
        else
            seuil_clignotement_1 <= 10000;
        end if;

        -- LED2 (moteur droite, aller a gauche) : depend de la distance en X si X est negatif
        if Activation_moteur_2 = '1' then
            if distance_x > 0 then
                if (10000 - (distance_x * 5)) > 100 then -- facteur de 5 pour ajuster la sensibilite
                    seuil_clignotement_2 <= 10000 - (distance_x * 5);
                else
                    seuil_clignotement_2 <= 100; -- Clignotement tres rapide, on est loin de H en X
                end if;
            else
                seuil_clignotement_2 <= 10000; -- Clignotement tres lent, on est sur le point H
            end if;
        else
            seuil_clignotement_2 <= 10000;
        end if;

        -- LED3 (moteur arriere, aller en haut) : depend de la distance en Y si Y est positif
        if Activation_moteur_3 = '1' then
            if distance_y > 0 then
                if (10000 - (distance_y * 9)) > 100 then -- facteur de 9 pour ajuster la sensibilite
                    seuil_clignotement_3 <= 10000 - (distance_y * 9);
                else
                    seuil_clignotement_3 <= 100; -- Clignotement tres rapide, on est loin de H en Y
                end if;
            else
                seuil_clignotement_3 <= 10000; -- Clignotement tres lent, on est sur le point H
            end if;
        else
            seuil_clignotement_3 <= 10000;
        end if;

        -- LED4 (moteur avant, aller en bas) : depend de la distance en Y si Y est negatif
        if Activation_moteur_4 = '1' then
            if distance_y > 0 then
                if (10000 - (distance_y * 9)) > 100 then -- facteur de 9 pour ajuster la sensibilite
                    seuil_clignotement_4 <= 10000 - (distance_y * 9);
                else
                    seuil_clignotement_4 <= 100; -- Clignotement tres rapide, on est loin de H en Y
                end if;
            else
                seuil_clignotement_4 <= 10000; -- Clignotement tres lent, on est sur le point H
            end if;
        else
            seuil_clignotement_4 <= 10000;
        end if;
    end process;

    -- Generation des signaux de clignotement pour chaque LED
    process(clk, seuil_clignotement_1, seuil_clignotement_2, seuil_clignotement_3, seuil_clignotement_4)
    begin
        if rising_edge(clk) then
            -- Clignotement pour LED_1
            if compteur_1 = seuil_clignotement_1 then
                clignotement_1 <= not clignotement_1;
                compteur_1 <= 0;
            elsif compteur_1 > seuil_clignotement_1 then
                compteur_1 <= 0;
            else
                compteur_1 <= compteur_1 + 1;
            end if;

            -- Clignotement pour LED_2
            if compteur_2 = seuil_clignotement_2 then
                clignotement_2 <= not clignotement_2;
                compteur_2 <= 0;
            elsif compteur_2 > seuil_clignotement_2 then
                compteur_2 <= 0;
            else
                compteur_2 <= compteur_2 + 1;
            end if;

            -- Clignotement pour LED_3
            if compteur_3 = seuil_clignotement_3 then
                clignotement_3 <= not clignotement_3;
                compteur_3 <= 0;
            elsif compteur_3 > seuil_clignotement_3 then
                compteur_3 <= 0;
            else
                compteur_3 <= compteur_3 + 1;
            end if;

            -- Clignotement pour LED_4
            if compteur_4 = seuil_clignotement_4 then
                clignotement_4 <= not clignotement_4;
                compteur_4 <= 0;
            elsif compteur_4 > seuil_clignotement_4 then
                compteur_4 <= 0;
            else
                compteur_4 <= compteur_4 + 1;
            end if;
        end if;
    end process;

    -- Activation des LEDs en fonction des signaux d'activation et du clignotement
    LED_1 <= Activation_moteur_1 and clignotement_1;
    LED_2 <= Activation_moteur_2 and clignotement_2;
    LED_3 <= Activation_moteur_3 and clignotement_3;
    LED_4 <= Activation_moteur_4 and clignotement_4;

end Behavioral;
