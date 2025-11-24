library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Controleur de l'activation des moteurs
-- Active les moteurs gauche, droite, avant ou arriere suivant la position (X,Y) par rapport a (0,0)

entity Controleur_moteur is
    Port (
        X               : in  STD_LOGIC_VECTOR(10 downto 0);
        Y               : in  STD_LOGIC_VECTOR(10 downto 0);
        h_found         : in  STD_LOGIC;
        Activation_moteur_1 : out STD_LOGIC; -- Moteur gauche pour aller a droite
        Activation_moteur_2 : out STD_LOGIC; -- Moteur droite pour aller a gauche
        Activation_moteur_3 : out STD_LOGIC; -- Moteur arriere pour aller en haut de l'image
        Activation_moteur_4 : out STD_LOGIC  -- Moteur avant pour aller en bas de l'image
    );
end Controleur_moteur;

architecture Behavioral of Controleur_moteur is
    signal X_int : integer range -2**15 to 2**15-1; -- X sur 16 bits
    signal Y_int : integer range -2**15 to 2**15-1; -- Y sur 16 bits
begin
    -- Conversion des entrees en entiers signes
    X_int <= to_integer(signed(X));
    Y_int <= to_integer(signed(Y));

    process(X_int, Y_int, h_found)
    begin
        if h_found = '1' then
            -- Activation des moteurs en fonction de X et Y

            if X_int > 0 then -- A droite
                Activation_moteur_1 <= '1';
                Activation_moteur_2 <= '0';
            elsif X_int < 0 then -- A gauche
                Activation_moteur_1 <= '0';
                Activation_moteur_2 <= '1';
            else -- Sur la bonne colonne (X = 0)
                Activation_moteur_1 <= '0';
                Activation_moteur_2 <= '0';
            end if;

            if Y_int > 0 then -- En haut
                Activation_moteur_3 <= '1';
                Activation_moteur_4 <= '0';
            elsif Y_int < 0 then -- En bas
                Activation_moteur_3 <= '0';
                Activation_moteur_4 <= '1';
            else -- Sur la bonne ligne (Y = 0)
                Activation_moteur_3 <= '0';
                Activation_moteur_4 <= '0';
            end if;

	    else -- Si H pas trouve
	        Activation_moteur_1 <= '0';
            Activation_moteur_2 <= '0';
            Activation_moteur_3 <= '0';
            Activation_moteur_4 <= '0';
        end if;
    end process;

end Behavioral;
