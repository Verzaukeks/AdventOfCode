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

    function words_insert(
        words : words_t;
        word  : string (1 to 6)
    ) return words_t;

    function get_id_of_word(
        words : words_t;
        word  : string (1 to 6)
    ) return integer;

    function unsigned_to_dec_string(
        value : unsigned
    ) return string;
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

    function words_insert(
        words : words_t;
        word  : string (1 to 6)
    ) return words_t is
        variable result : words_t := words;
    begin
        if get_id_of_word(result, word) = -1 then
            result.data(result.size) := word;
            result.size := result.size + 1;
            return result;
        else
            return result;
        end if;
    end function words_insert;

    function get_id_of_word(
        words : words_t;
        word  : string (1 to 6)
    ) return integer is
    begin
        for i in 0 to words.size - 1 loop
            if words.data(i) = word then
                return i;
            end if;
        end loop;
        return -1;
    end function get_id_of_word;

    function unsigned_to_dec_string(
        value : unsigned
    ) return string is
        variable n      : unsigned(value'range) := value;
        variable result : string(1 to 20)       := (others => ' ');
        variable digits : integer               := 0;
    begin
        if n = 0 then
            return "0";
        end if;

        while n /= 0 loop
            result(result'high - digits) := character'val(character'pos('0') + to_integer(n mod 10));
            n := n / 10;
            digits := digits + 1;
        end loop;

        return result(result'high - digits + 1 to result'high);
    end function unsigned_to_dec_string;
end package body utils;
