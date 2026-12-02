library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.day02_rom.all;

entity day02 is
end entity day02;

architecture sim of day02 is
begin
    process
        variable c : CHARACTER;
        variable p : integer;
        variable pos : integer := 0;
        variable result_a1 : integer := 0;

        type cnt_t is array (0 to 5) of integer;
        variable cnt : cnt_t := (others => 0);
        variable result_a2 : integer := 0;

        variable output_line : line;
    begin
        wait for 1 ns;

        -- result_a1 <=
        for i in input_data'range loop
            c := character'val(to_integer(unsigned(input_data(i))));
            p :=
                0 when c = 'r' else
                1 when c = 'o' else
                2 when c = 'y' else
                3 when c = 'g' else
                4 when c = 'b' else
                5 when c = 'v' else
                -1;

            if p /= -1 then
                result_a1 :=
                    result_a1 + (p - pos)     when p > pos else
                    result_a1 + 6             when p = pos else
                    result_a1 + (p + 6 - pos) when p < pos else
                    result_a1;
                pos := p;
                cnt(p) := cnt(p) + 1;
            end if;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, result_a1);
        writeline(output, output_line);

        -- result_a2 <=
        result_a2 := -5;
        for i in 0 to 5 loop
            result_a2 := result_a2 + 6 * cnt(i);
        end loop;

        write(output_line, string'("Result (b2): "));
        write(output_line, result_a2);
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
