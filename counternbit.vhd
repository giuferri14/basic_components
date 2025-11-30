library ieee;
use ieee.std_logic_1164.all;

entity counternbit is
generic( nbit: integer :=4);

port(enable, clock, clear: in std_logic; --ingressi
		output: out std_logic_vector(nbit-1 downto 0); --conteggio su nbit
		tc: out std_logic);--uscita di terminal count
end counternbit;


architecture behaviour of counternbit is

component t_ff is
port( t, clock, clear: in std_logic;
		q, qn: buffer std_logic:='0');
end component;



SIGNAL t, outc, not_output: std_logic_vector(nbit-1 DOWNTO 0):=(others=>'0'); 


begin

t(0) <= enable;
contatore: FOR i IN 0 TO nbit-1 GENERATE
				
				if_first: IF(i=0) GENERATE
					
					firstflipflop: T_FF PORT MAP (t(i), clock, clear, outc(i), not_output(i));
					END GENERATE if_first;
					
				if_others: IF(i>0) GENERATE
					t(i) <= outc(i-1) AND t(i-1);
					otherflipflop: T_FF PORT MAP (t(i), clock, clear, outc(i), not_output(i));
					END GENERATE if_others;
				
			END GENERATE contatore;
			
			tc<= outc(nbit-1) and t(nbit-1);
			output<=outc;
end behaviour;