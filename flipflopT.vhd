library ieee;
use ieee.std_logic_1164.all;

entity flipflopT is
port(enable_T, clock_T, clear_T : in std_logic;
count_T : out std_logic);
end;

architecture behavior_ffT of flipflopT is

signal insidecount : std_logic := '0';

begin

process (clock_T, clear_T, enable_T)

variable count_int : std_logic := '0';

begin
if (clock_T'event and clock_T = '1') then
if (clear_T = '1') then
if (enable_T = '1') then
count_int := not(count_int);
insidecount <= count_int;
end if;
end if;
--else
--count_int := '0';
end if;
end process;

count_T <= insidecount;

end behavior_ffT;