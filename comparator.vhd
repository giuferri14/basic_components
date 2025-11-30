library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparator is
port (v_in : in unsigned(3 downto 0); -- numero immesso nel circuito
z_select : out std_logic); -- segnale selettore dei multiplexer
end;

architecture behavior of comparator is

signal nine : unsigned(3 downto 0); -- segnale che rappresenta il nove per la comparazione
signal a, b, c, d, e : std_logic; -- segnali intermedi che rappresentano i vari and del circuito

begin

nine <= "1001";
a <= (v_in(0) AND NOT(nine(0))) AND (NOT(v_in(1) XOR nine(1))) AND (NOT(v_in(2) XOR nine(2))) AND (NOT(v_in(3) XOR nine(3)));
b <= (v_in(1) AND NOT(nine(1))) AND (NOT(v_in(2) XOR nine(2))) AND (NOT(v_in(3) XOR nine(3)));
c <= (v_in(2) AND NOT(nine(2))) AND (NOT(v_in(3) XOR nine(3)));
d <= (v_in(3) AND NOT(nine(3)));

z_select <= a OR b OR c OR d; -- uscita è il segnale di select dei multiplexer

end behavior;

