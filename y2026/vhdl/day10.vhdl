library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.utils.all;
use work.day10_rom.all;

entity day10 is
end entity day10;

architecture sim of day10 is
begin
    process
        subtype LONG is unsigned (63 downto 0);

        type dist_t is array (input_data'range) of integer;
        type offset_t is array (0 to 3) of integer;

        variable i : integer;
        variable j : integer;
        variable sum : integer;
        variable dist : dist_t := (others => 123456789);

        variable r_index : integer;
        variable w_index : integer;
        variable numbers : dist_t := (others => 0);

        variable offsets : offset_t := (1, -1, input_line_length + 1, -(input_line_length + 1));

        variable result_a1 : long;
        variable output_line : line;
    begin
        -- result_a1 <=
        sum := 0;
        result_a1 := to_unsigned(1, long'length);

        for start_index in 0 to input_length - 2 loop
            if input_data(start_index) = x"0A" and input_data(start_index + 1) = x"0A" then
                result_a1 := resize(result_a1 * sum, long'length);
                sum := 0;

                i := start_index + 2;
                j := i;
                while input_data(j) = input_data(i) loop
                    j := j + 1;
                end loop;
                offsets(2) := j - i + 1;
                offsets(3) := -offsets(2);
            end if;

            if input_data(start_index) /= x"40" then -- @
                next;
            end if;

            -- bfs
            r_index := 0;
            w_index := 0;

            numbers(w_index) := start_index;
            dist(start_index) := 0;
            w_index := w_index + 1;

            while r_index < w_index loop
                i := numbers(r_index);
                r_index := r_index + 1;

                for off_index in offsets'range loop
                    j := i + offsets(off_index);

                    if input_data(j) = x"2E" then -- .
                        if dist(i) + 1 < dist(j) then
                            dist(j) := dist(i) + 1;
                            numbers(w_index) := j;
                            w_index := w_index + 1;
                        end if;
                    end if;

                    if input_data(j) = x"53" then -- S
                        sum := sum + dist(i) + 1;
                        r_index := 123456789;
                        w_index := 0;
                    end if;
                end loop;
            end loop;
        end loop;

        result_a1 := resize(result_a1 * sum, long'length);
        sum := 0;

        write(output_line, string'("Result (a1): "));
        write(output_line, unsigned_to_dec_string(result_a1));
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
