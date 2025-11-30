library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shiftright2 is
port(in_sr : in signed(9 downto 0);
clock_sr, reset_sr, enable_sr : in std_logic;
out_sr : out signed(9 downto 0));
end;

architecture behavior_shiftright2 of shiftright2 is

signal toleft : signed(1 downto 0);

begin

process(in_sr)
begin
if in_sr > "0000000000" then
toleft <= "00";
else
toleft <= "11";
end if;
end process;

process(reset_sr, clock_sr)
begin
if (reset_sr = '0') then
out_sr <= (others => '0');

elsif (clock_sr'event and clock_sr = '1') then
if enable_sr = '1' then
out_sr(7 downto 0) <= in_sr(9 downto 2);
out_sr(9 downto 8) <= toleft;
end if;
end if;
end process;
 
end behavior_shiftright2;