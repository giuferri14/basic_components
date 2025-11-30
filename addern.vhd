library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity addern is
	generic(nbit:integer:=8);
	port(a, b: in signed(nbit-1 downto 0);
			sumout:out signed(nbit downto 0);
			addnsub: in std_logic);
			
end;

architecture bh of addern is


begin

process(a, b, addnsub) 
begin

if(addnsub='0') then
	sumout<=signed(a(nbit-1)&a) + signed(b(nbit-1)& b);
else sumout<=signed(a(nbit-1)&a)-signed(b(nbit-1)& b);
end if;
end process;



end bh;