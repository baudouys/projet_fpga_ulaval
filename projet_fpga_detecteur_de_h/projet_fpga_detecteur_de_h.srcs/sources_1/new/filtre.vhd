library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity h_filter is
  generic (
    N : integer := 16  -- taille de la fenêtre glissante
  );
  port (
    pixelClk : in  std_logic;
    vid_pVSync : in  std_logic;
    x_in : in  std_logic_vector(10 downto 0);
    y_in : in  std_logic_vector(10 downto 0);
    h_found_in : in  std_logic;
    x_out : out std_logic_vector(10 downto 0);
    y_out : out std_logic_vector(10 downto 0);
    h_found_out : out std_logic
  );
end h_filter;

architecture rtl of h_filter is

  -- Buffers FIFO circulaires
  type buf_t is array(0 to N-1) of unsigned(10 downto 0);
  signal buf_x : buf_t := (others => (others => '0'));
  signal buf_y : buf_t := (others => (others => '0'));

  signal sum_x_f : unsigned(21 downto 0) := (others => '0');
  signal sum_y_f : unsigned(21 downto 0) := (others => '0');

  signal idx : integer range 0 to N-1 := 0;

  -- Compte le nombre de frames sans détection
  signal miss_count : integer range 0 to N := 0;

  -- Sorties internes filtrées
  signal fx : unsigned(10 downto 0) := (others => '0');
  signal fy : unsigned(10 downto 0) := (others => '0');
  signal h_found_f : std_logic := '0';

begin

  process(pixelClk)
  begin
    if rising_edge(pixelClk) then

      if vid_pVSync = '1' then

        if h_found_in = '1' then
          miss_count <= 0;
          -- Mise à jour de la moyenne glissante
          sum_x_f <= sum_x_f - resize(buf_x(idx), sum_x_f'length) + resize(unsigned(x_in), sum_x_f'length);

          sum_y_f <= sum_y_f - resize(buf_y(idx), sum_y_f'length) + resize(unsigned(y_in), sum_y_f'length);

          -- Écrase la plus vieille valeur
          buf_x(idx) <= unsigned(x_in);
          buf_y(idx) <= unsigned(y_in);

          -- gestion indice fifo
          if idx = N-1 then
            idx <= 0;
          else
            idx <= idx + 1;
          end if;

          -- Moyenne glissante (division par N via shift si N = puissance de 2) N=8, donc >> 3
          fx <= sum_x_f(14 downto 4);
          fy <= sum_y_f(14 downto 4);

          h_found_f <= '1';

        else
          -- Aucune détection sur cette frame
          if miss_count < N then
            miss_count <= miss_count + 1;
          end if;

          -- Si on a perdu N frames consécutives ? reset filtres
          if miss_count = N then
            fx <= (others => '0');
            fy <= (others => '0');
            h_found_f <= '0';
          end if;

        end if;
      end if;

    end if;
  end process;

  -- Sorties
  x_out <= std_logic_vector(fx);
  y_out <= std_logic_vector(fy);
  h_found_out <= h_found_f;

end rtl;
