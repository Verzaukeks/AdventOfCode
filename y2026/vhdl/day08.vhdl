library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.utils.all;
use work.day08_rom.all;

entity day08 is
end entity day08;

architecture sim of day08 is
    type LONG is range 0 to 200000000000000;
    constant OFFSET : long := 100000000000000;
begin
    process
        variable i : integer;
        variable step : integer;

        variable seed_length : integer;
        variable password_start  : integer;
        variable password_length : integer;

        variable generation : string (1 to 2026);
        variable gen_length : integer := 0;

        variable output_line : line;
    begin
        -- parse
        i := 6;
        while input_data(i) /= x"0A" loop
            generation(i - 5) := character'val(to_integer(unsigned(input_data(i))));
            gen_length := gen_length + 1;
            i := i + 1;
        end loop;
        i := i + 17;
        seed_length := gen_length;
        password_start := read_number(input_data, i, 5);
        while input_data(i) /= x"0A" loop
            i := i + 1;
        end loop;
        i := i + 18;
        password_length := read_number(input_data, i, 5);

        -- result_a1 <=
        step := 0;
        while gen_length < password_start + password_length loop
            step := step + 1;
            for j in (2 * step - 1) downto step loop
                gen_length := gen_length + 1;
                generation(gen_length) := generation(j);
            end loop;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, generation(password_start to (password_start + password_length - 1)));
        writeline(output, output_line);

        -- result_a2 <=
        write(output_line, string'("Result (a2): "));
        --for j in 1 to password_length loop
        --    i := 100000000000000 + password_start + j;
        --    while i > seed_length loop
        --        i := ...;
        --    end loop;
        --    write(output_line, generation(i));
        --end loop;
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
