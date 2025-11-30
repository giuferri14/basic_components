library ieee;
use ieee.std_logic_1164.all;

-- indico i segnali sw e ledr che sono quelli del led esterno
entity multiplexer4to1 is
port( s, u, v, w, x: in std_logic_vector(1 downto 0);
m : out std_logic_vector(1 downto 0));
end;

architecture structure of multiplexer4to1 is

begin 

-- il multiplexer seleziona il valore di m

with s select
m <= u when "00",
v when "01",
w when "10",
x when others;

end structure;
