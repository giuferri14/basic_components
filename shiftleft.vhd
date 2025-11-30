library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shiftleft is
port(in_sl : in signed(9 downto 0);
clock_sl, reset_sl, enable_sl : in std_logic;
out_sl : out signed(9 downto 0));
end;

architecture behavior_shiftleft of shiftleft is

begin

process(reset_sl, clock_sl)
begin
if (reset_sl = '0') then
out_sl <= (others => '0');

elsif (clock_sl'event and clock_sl = '1') then
if enable_sl = '1' then
out_sl(9 downto 1) <= in_sl(8 downto 0);
out_sl(0) <= '0';
end if;
end if;
end process;
 
 end behavior_shiftleft;
