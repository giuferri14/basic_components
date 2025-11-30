library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mem is
port(address_mem : in std_logic_vector(15 downto 0);
data_in : in std_logic_vector(15 downto 0);
CS, WR, RD, clock_mem : in std_logic;
data_out : out std_logic_vector(15 downto 0);
address_deb : out std_logic_vector(15 downto 0));
end;

architecture behavior_mem of mem is

type mem_array is array (0 to 65535) of std_logic_vector(15 downto 0);
signal cell : mem_array;

begin

process(clock_mem, CS, WR, RD)
begin
if CS = '1' then
	if (clock_mem'event and clock_mem = '1') then
		if WR = '1' then
			cell(to_integer(unsigned(address_mem))) <= data_in;

		elsif RD = '1' then
			data_out <= cell(to_integer(unsigned(address_mem)));
		else
			data_out <= (others => '0');
		end if;

	end if;
end if;
end process;

address_deb <= address_mem;

end behavior_mem;