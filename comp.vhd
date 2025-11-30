library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comp is
port(num_in: in signed(9 downto 0);
limit : in signed(9 downto 0);
result: out std_logic);
end;

architecture behavior_comp of comp is
begin

process(num_in)
begin

if limit > "0000000000" then

if num_in < limit then
result <= '0';
else
result <= '1';
end if;

else
if num_in > limit then
result <= '0';
else
result <= '1';
end if;

end if;
end process;

end behavior_comp;

-- se è minore di cento l'uscita è zero
-- se è maggiore di cento l'uscita è uno -> tipwarning a 1