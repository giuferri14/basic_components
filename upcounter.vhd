library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity upcounter is
port (clock_uc, reset_uc, enable_uc : in std_logic;
count_uc : out integer range 0 to 1023;
terminalcount_u : out std_logic);
end;

architecture behavior_upcounter of upcounter is

signal q : integer range 0 to 1023 := 0; -- q

begin

process(clock_uc)
begin

if (clock_uc'event and clock_uc = '1') then
if reset_uc = '0' then
q <= 0;
terminalcount_u <= '0';
elsif enable_uc = '1' then
if q = 1023 then
terminalcount_u <= '1';
else
q <= q + 1;
end if;
end if;
end if;

end process;

count_uc <= q;

end behavior_upcounter;