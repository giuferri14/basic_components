library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bintodec is
port(bin : in std_logic_vector(15 downto 0);
dec : out integer range 0 to 65535);
end;

architecture behavior_bintodec of bintodec is

begin

process(bin)

variable index : integer := 0;

begin

index := 0;

for i in 0 to 15 loop

if bin(i) = '1' then
index := index + 2**(i);
end if;

end loop;

dec <= index;

end process;

end behavior_bintodec;