library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.day03_rom.all;

entity day03 is
end entity day03;

architecture sim of day03 is
begin
    process
        variable dx : integer := 0;
        variable dy : integer := 0;

        variable result_a1 : integer := 0;
        variable result_a2 : integer := 0;

        variable output_line : line;
    begin
        wait for 1 ns;

        -- result_a1 <=
        for y in 0 to input_line_length - 2 loop
        for x in 0 to input_line_length - 2 loop
        if input_data(y * (input_line_length + 1) + x) = x"23" then
            for d in 1 to input_line_length - 1 loop
            if x + d < input_line_length and y + d < input_line_length then
                if
                    input_data((y    ) * (input_line_length + 1) + x + d) = x"23" and
                    input_data((y + d) * (input_line_length + 1) + x    ) = x"23" and
                    input_data((y + d) * (input_line_length + 1) + x + d) = x"23"
                then
                    result_a1 := result_a1 + 1;
                end if;
            end if;
            end loop;
        end if;
        end loop;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, result_a1);
        writeline(output, output_line);

        -- result_a2 <=
        for y in 0 to input_line_length - 2 loop
        for x in 0 to input_line_length - 2 loop
        if input_data(y * (input_line_length + 1) + x) = x"23" then
            for yy in y     to input_line_length - 1 loop
            for xx in x + 1 to input_line_length - 1 loop
            if input_data(yy * (input_line_length + 1) + xx) = x"23" then
                dx := -(yy - y);
                dy := +(xx - x);
                if
                    0 <= x + dx and x + dx < input_line_length and
                    0 <= y + dy and y + dy < input_line_length and
                    input_data((y + dy) * (input_line_length + 1) + x + dx) = x"23"
                then
                    if
                        0 <= xx + dx and xx + dx < input_line_length and
                        0 <= yy + dy and yy + dy < input_line_length and
                        input_data((yy + dy) * (input_line_length + 1) + xx + dx) = x"23"
                    then
                        result_a2 := result_a2 + 1;
                    end if;
                end if;
            end if;
            end loop;
            end loop;
        end if;
        end loop;
        end loop;

        write(output_line, string'("Result (b2): "));
        write(output_line, result_a2);
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
