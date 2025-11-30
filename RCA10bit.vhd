library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RCA10bit is
port (ci_RCA : in std_logic;
a_RCA, b_RCA : in signed(9 downto 0);
s_RCA : out signed(9 downto 0);
co_RCA : out std_logic);
end;

architecture behavior_RCA of RCA10bit is

component FA1bit
port (ci : in std_logic;
a, b : in std_logic;
s : out std_logic;
co : out std_logic);
end component;

signal ci_int : std_logic_vector(8 downto 0);
signal b_neg : signed(9 downto 0);

begin

b_neg <= not(b_RCA);

FA_1 : FA1bit port map (ci_RCA, a_RCA(0), b_neg(0), s_RCA(0), ci_int(0));
FA_2 : FA1bit port map (ci_int(0), a_RCA(1), b_neg(1), s_RCA(1), ci_int(1));
FA_3 : FA1bit port map (ci_int(1), a_RCA(2), b_neg(2), s_RCA(2), ci_int(2));
FA_4 : FA1bit port map (ci_int(2), a_RCA(3), b_neg(3), s_RCA(3), ci_int(3));
FA_5 : FA1bit port map (ci_int(3), a_RCA(4), b_neg(4), s_RCA(4), ci_int(4));
FA_6 : FA1bit port map (ci_int(4), a_RCA(5), b_neg(5), s_RCA(5), ci_int(5));
FA_7 : FA1bit port map (ci_int(5), a_RCA(6), b_neg(6), s_RCA(6), ci_int(6));
FA_8 : FA1bit port map (ci_int(6), a_RCA(7), b_neg(7), s_RCA(7), ci_int(7));
FA_9 : FA1bit port map (ci_int(7), a_RCA(8), b_neg(8), s_RCA(8), ci_int(8));
FA_10 : FA1bit port map (ci_int(8), a_RCA(9), b_neg(9), s_RCA(9), co_RCA);

end behavior_RCA;