library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.types.all;

package utils is
    function read_number(
        input_data : input_t;
        index      : natural;
        max_digits : positive
    ) return integer;

    function append_to_list(
        list : list_t;
        num  : integer
    ) return list_t;

    function does_list_contain(
        list : list_t;
        num  : integer
    ) return boolean;
end package utils;

package body utils is
    function read_number(
        input_data : input_t;
        index      : natural;
        max_digits : positive
    ) return integer is
        variable digit : integer := 0;
        variable value : integer := 0;
    begin
        for j in 0 to max_digits - 1 loop
            digit := to_integer(unsigned(input_data(input_data'low + index + j))) - 48;
            if 0 <= digit and digit <= 9 then
                value := value * 10 + digit;
            else
                return value;
            end if;
        end loop;
        return value;
    end function read_number;

    function append_to_list(
        list : list_t;
        num  : integer
    ) return list_t is
        variable result : list_t (list'range) := list;
    begin
        result(0) := result(0) + 1;
        result(result(0)) := num;
        return result;
    end function append_to_list;

    function does_list_contain(
        list : list_t;
        num  : integer
    ) return boolean is begin
        for i in 1 to list(0) loop
            if list(i) = num then
                return true;
            end if;
        end loop;
        return false;
    end function does_list_contain;
end package body utils;
