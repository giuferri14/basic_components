library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity downcounter is
port (clock_dc, reset_dc, enable_dc : in std_logic;
count_dc : out integer range 0 to 1023;
terminalcount_d : out std_logic);
end;

architecture behavior_downcounter of downcounter is

signal q : integer range 0 to 1023 := 1023; -- q

begin

process(clock_dc)
begin

if (clock_dc'event and clock_dc = '1') then
if reset_dc = '0' then
q <= 1023;
terminalcount_d <= '0';
elsif enable_dc = '1' then
if q = 0 then
terminalcount_d <= '1';
else
q <= q - 1;
end if;
end if;
end if;

end process;

count_dc <= q;

end behavior_downcounter;