library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity add_sub is
port(a_as, b_as : in signed(9 downto 0);
--addorsub : in std_logic;
result_as : out signed(9 downto 0));
end;

architecture behavior_addsub of add_sub is
begin

result_as <= a_as - b_as;

end behavior_addsub;