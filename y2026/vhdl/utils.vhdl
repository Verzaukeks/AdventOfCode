library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.types.all;

package utils is
    function read_number(
        input_data : input_t;
        index      : natural;
        digits     : positive
    ) return integer;
end package utils;

package body utils is
    function read_number(
        input_data : input_t;
        index      : natural;
        digits     : positive
    ) return integer is
        variable value : integer := 0;
    begin
        for j in 0 to digits - 1 loop
            value := value * 10
                    + to_integer(unsigned(input_data(input_data'low + index + j)))
                    - 48;
        end loop;
        return value;
    end function read_number;
end package body utils;
