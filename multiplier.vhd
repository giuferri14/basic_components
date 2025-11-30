library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity multiplier is
	generic(nbit:integer:=8);
	port(a, b: in signed(nbit-1 downto 0);
			multsn: in std_logic;
			prod: out signed(2*nbit-2 downto 0));
end;

architecture bh of multiplier is
signal temp: signed(2*nbit-1 downto 0);
signal prod2: signed(2*nbit-2 downto 0);

begin


process(a, b)
begin
temp <=a*b;
end process;

process(temp, multsn)
begin
	
	if(multsn='1') then
		prod2<=temp(2*nbit-2 downto 0);

	elsif(multsn='0') then
		prod2(2*nbit-2)<=temp(2*nbit-2);
		prod2(2*nbit-3 downto 0)<=temp(2*nbit-2 downto 1);
	end if;
end process;

process(prod2)
begin
prod<=prod2;
end process;
end bh;