library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clockcounter is
port (clock50_clk : in std_logic;
clockcount : out std_logic);
end;

architecture behavior_clockcounter of clockcounter is

signal limit : unsigned(23 downto 0) := (others => '0'); -- deve raggiungere 50mln
signal insidecount : std_logic := '0';
signal resetclockcount : std_logic := '0';

begin

process(clock50_clk)
begin

if (clock50_clk'event and clock50_clk = '1') then
limit <= limit + 1;
-- if resetclockcount = '1' then
--limit <= (others => '0');
--insidecount <= '0';
if limit = "110001001001000000000000" then
insidecount <= not(insidecount);
limit <= (others => '0');
-- resetclockcount <= '1';
end if;
end if;

clockcount <= insidecount;

end process;

end behavior_clockcounter;