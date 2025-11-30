library ieee;
use ieee.std_logic_1164.all;

entity dec is
port ( c : in std_logic_vector(1 downto 0);
sym : out std_logic_vector(6 downto 0));
end;

-- c(0) è c1, c(1) è c2

architecture structure of dec is
begin
-- ktab per sym(0) mi dà c1
sym(0) <= c(0);
-- ktab per sym(1) mi dà c2
sym(1) <= c(1);
-- ktab per sym(2) mi dà
sym(2) <= ((NOT (c(0))) AND (NOT (c(1)))) OR (c(0) AND c(1));
-- ktab per sym(3) mi dà
sym(3) <= (c(0) AND c(1));
-- ktab per sym(4) mi dà
sym(4) <= c(1);
-- ktab per sym(5) mi dà
sym(5) <= c(0);
-- ktab per sym(6) mi dà
sym(6) <= (c(0) AND c(1));
end structure;