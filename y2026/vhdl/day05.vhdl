library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.day05_rom.all;

entity day05 is
end entity day05;

package buttons is
    function append(num: integer; A: integer) return integer;
    function multiply(num: integer; A: integer) return integer;
    function divide(num: integer; A: integer) return integer;
    function replace(num: integer; A: character; B: character) return integer;
    function oct(num: integer) return integer;
    function bksp(num: integer) return integer;
    function clamp(prev: integer; num: integer) return integer;
end package buttons;

package body buttons is
    function append  (num: integer; A: integer) return integer is begin return num * 10 + A; end function append;
    function multiply(num: integer; A: integer) return integer is begin return num * A;      end function multiply;
    function divide  (num: integer; A: integer) return integer is begin return num / A;      end function divide;
    function bksp    (num: integer)             return integer is begin return num / 10;     end function bksp;

    function oct(num: integer) return integer is
        variable value  : integer         := num;
        variable result : string (1 to 5) := (others => '0');
    begin
        for i in result'reverse_range loop
            result(i) := character'val(character'pos('0') + (value mod 8));
            value := value / 8;
        end loop;
        return integer'value(result);
    end function oct;

    function replace(num: integer; A: character; B: character) return integer is
        variable value  : integer         := num;
        variable result : string (1 to 4) := (4 => '0', others => ' ');
    begin
        for i in result'reverse_range loop
            if value > 0 then
                result(i) := character'val(character'pos('0') + (value mod 10));
                value := value / 10;
            end if;
        end loop;
        for i in result'range loop
            if result(i) = A then
                result(i) := B;
            end if;
        end loop;
        return integer'value(result);
    end function replace;

    function clamp(prev: integer; num: integer) return integer is begin
        if num > 9999 then
            return prev;
        else
            return num;
        end if;
    end function clamp;
end package body buttons;

use work.buttons.all;

architecture sim of day05 is
    type numbers_t is array (0 to 9999) of integer;
begin
    process
        variable n : integer := 0;
        variable i : integer := 0;
        variable j : integer := 0;
        variable k : integer := 0;
        variable numbers : numbers_t;

        variable result_a1 : integer := 0;
        variable result_a2 : integer := 0;
        variable output_line : line;
    begin
        wait for 1 ns;

        -- result_a1 <=
        k := 0;
        numbers(k) := n;
        k := k + 1;

        -- 1 to 3 operations
        for l in 1 to 3 loop
            j := k;

            while i < j loop
                n := numbers(i);

                --numbers(k + 0) := append(n, 9);
                --numbers(k + 1) := multiply(n, 9);
                --numbers(k + 2) := divide(n, 2);
                --numbers(k + 3) := replace(n, '1', '9');
                --numbers(k + 4) := oct(n);
                --numbers(k + 5) := bksp(n);
                --k := k + 6;

                numbers(k + 0) := multiply(n, 6);
                numbers(k + 1) := replace(n, '1', '9');
                numbers(k + 2) := append(n, 9);
                numbers(k + 3) := append(n, 3);
                numbers(k + 4) := replace(n, '0', '4');
                numbers(k + 5) := oct(n);
                numbers(k + 6) := bksp(n);
                numbers(k + 7) := divide(n, 3);
                numbers(k + 8) := multiply(n, 5);
                k := k + 9;

                i := i + 1;
            end loop;
        end loop;

        -- sort
        for round in 0 to k - 1 loop
            for ii in 0 to k - 2 loop
                if numbers(ii) > numbers(ii + 1) then
                    n := numbers(ii);
                    numbers(ii) := numbers(ii + 1);
                    numbers(ii + 1) := n;
                end if;
            end loop;
        end loop;

        -- make unique / set
        i := 1;
        j := 1;
        while j < k loop
            if numbers(j) /= numbers(j - 1) then
                numbers(i) := numbers(j);
                i := i + 1;
            end if;
            j := j + 1;
        end loop;
        k := i;

        -- sum
        for ii in 0 to k - 1 loop
            result_a1 := result_a1 + numbers(ii);
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, result_a1);
        writeline(output, output_line);

        -- result_a2 <=
        numbers := (others => 0);
        numbers(0) := 1;
        j := 0;
        k := 1;

        -- 1 to ... operations
        while j < k loop
            for ii in numbers'range loop
                if numbers(ii) > 0 then
                    --numbers(clamp(ii, append(i, 9)))         := 1;
                    --numbers(clamp(ii, multiply(i, 9)))       := 1;
                    --numbers(clamp(ii, divide(i, 2)))         := 1;
                    --numbers(clamp(ii, replace(i, '1', '9'))) := 1;
                    --numbers(clamp(ii, oct(i)))               := 1;
                    --numbers(clamp(ii, bksp(i)))              := 1;

                    numbers(clamp(ii, multiply(ii, 6)))       := 1;
                    numbers(clamp(ii, replace(ii, '1', '9'))) := 1;
                    numbers(clamp(ii, append(ii, 9)))         := 1;
                    numbers(clamp(ii, append(ii, 3)))         := 1;
                    numbers(clamp(ii, replace(ii, '0', '4'))) := 1;
                    numbers(clamp(ii, oct(ii)))               := 1;
                    numbers(clamp(ii, bksp(ii)))              := 1;
                    numbers(clamp(ii, divide(ii, 3)))         := 1;
                    numbers(clamp(ii, multiply(ii, 5)))       := 1;
                end if;
            end loop;

            -- count
            j := k;
            k := 0;
            for ii in numbers'range loop
                k := k + numbers(ii);
            end loop;
        end loop;

        -- sum
        for ii in numbers'range loop
            if numbers(ii) > 0 then
                result_a2 := result_a2 + ii;
            end if;
        end loop;

        write(output_line, string'("Result (a2): "));
        write(output_line, result_a2);
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
