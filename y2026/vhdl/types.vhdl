library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package types is
    type input_t is array (natural range <>) of std_logic_vector(7 downto 0);
    type list_t  is array (natural range <>) of integer;
end package types;
