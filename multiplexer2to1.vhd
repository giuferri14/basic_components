LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY multiplexer2to1 IS
PORT (s : IN STD_LOGIC;
x, y : IN std_logic_vector(2 downto 0);
m : OUT STD_LOGIC_VECTOR(2 downto 0));
END multiplexer2to1;

ARCHITECTURE behaviour OF multiplexer2to1 IS

BEGIN

with s select
m <= x when '0',
y when others;

END behaviour; 