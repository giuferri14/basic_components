LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY converter IS
PORT ( v : IN UNSIGNED(3 DOWNTO 0); 
m : OUT STD_LOGIC_VECTOR(3 DOWNTO 0); -- m segnali in uscita al blocco comparatore/circuitA/multiplezer
z : OUT std_logic);
END converter;

architecture structure of converter is

component comparator
port (v_in : in unsigned(3 downto 0);
z_select : out std_logic);
end component;

component circuitA
port (v_bef : in unsigned(2 downto 0);
v_aft : out std_logic_vector(2 downto 0));
end component; 

signal v_A : std_logic_vector(3 downto 0); -- uscita intermedia dal circuit A che devo confrontare coi valori di v
signal z_mux : std_logic; -- z x utilizzo nei multiplexer -> definito out in std_logic non posso lavorarci

begin

comparator_loc : comparator port map (v, z_mux);
circuitA_loc : circuitA port map (v(2 downto 0), v_A(2 downto 0));

v_A(3) <= '0';
m(3) <= (not(z_mux) and (v(3))) or (z_mux and v_A(3));
m(2) <= (not(z_mux) and (v(2))) or (z_mux and v_A(2));
m(1) <= (not(z_mux) and (v(1))) or (z_mux and v_A(1));
m(0) <= (not(z_mux) and (v(0))) or (z_mux and v_A(0));

-- il multiplexer dà in uscita il numero identico all'ingresso se è <9, modifica gli ultimi tre bit per formare la cifra delle unità se è >9

z <= z_mux;

end structure;