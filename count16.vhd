library ieee;
use ieee.std_logic_1164.all;

entity count16 is
port (clock_16, clear_16, enable_16 : in std_logic;
count_16 : out std_logic_vector(15 downto 0));
end;

architecture behavior_count16 of count16 is

component flipflopT
port(enable_T, clock_T, clear_T : in std_logic;
count_T : out std_logic);
end component;

signal insidecount_16 : std_logic_vector(15 downto 0);
signal enable_i : std_logic_vector(16 downto 0);

begin

enable_i(0) <= enable_16;

gen : for i in 0 to 15 generate
ffT_i : flipflopT port map (enable_i(i), clock_16, clear_16, insidecount_16(i));
enable_i(i+1) <= insidecount_16(i) and enable_i(i);
end generate;

count_16 <= insidecount_16;

end behavior_count16;