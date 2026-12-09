library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package types is
    type input_t is array (natural range <>) of std_logic_vector(7 downto 0);
    type list_t  is array (natural range <>) of integer;

    type words_tt is array (0 to 1024) of string (1 to 6);
    type words_t is record
        size : integer;
        data : words_tt;
    end record;
end package types;
