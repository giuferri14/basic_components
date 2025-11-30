library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity tristate is
	GENERIC(nbit:integer:=8);
	PORT(en: in std_logic;
			din: in signed(nbit-1 downto 0);
			dout: out signed(nbit-1 downto 0));
end;

architecture bh of tristate is
begin

process(en, din)
begin
	if(en='1') then dout<=din;
	else dout<=(others=>'Z');
	end if;
end process;
end bh;