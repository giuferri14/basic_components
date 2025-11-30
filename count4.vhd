library ieee;
use ieee.std_logic_1164.all;

entity count4 is
port (clock_4, clear_4, enable_4 : in std_logic;
count_4 : out std_logic_vector(3 downto 0));
end;

architecture behavior_count4 of count4 is

component flipflopT
port(enable_T, clock_T, clear_T : in std_logic;
count_T : out std_logic);
end component;

signal enable_4_1, enable_4_2, enable_4_3 : std_logic;
signal insidecount : std_logic_vector(3 downto 0);

begin

ffT_1 : flipflopT port map (enable_4, clock_4, clear_4, insidecount(0));

enable_4_1 <= insidecount(0) and enable_4;


ffT_2 : flipflopT port map (enable_4_1, clock_4, clear_4, insidecount(1));

enable_4_2 <= insidecount(1) and enable_4_1;


ffT_3 : flipflopT port map (enable_4_2, clock_4, clear_4, insidecount(2));

enable_4_3 <= insidecount(2) and enable_4_2;


ffT_4 : flipflopT port map (enable_4_3, clock_4, clear_4, insidecount(3));

count_4 <= insidecount;

end behavior_count4;
