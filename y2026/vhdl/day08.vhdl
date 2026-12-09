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
    subtype LONG is unsigned (63 downto 0);
    constant OFFSET : long := x"00005AF3107A4000"; -- 100000000000000

    function get_step_of(i : LONG; seed_length : natural) return LONG is
        subtype WIDE is unsigned(127 downto 0);
        variable d : WIDE;
        variable n : WIDE;
        variable x : WIDE;
        variable y : WIDE;
    begin
        d := resize(i, d'length) - to_unsigned(seed_length, d'length);
        n := resize(1 + 8 * (d - 1), n'length);
        x := shift_left(to_unsigned(1, x'length), 64);
        loop
            y := shift_right(x + n / x, 1);
            exit when y >= x;
            x := y;
        end loop;
        return resize(shift_right(x - 1, 1) + 1, LONG'length);
    end function;

begin
    process
        variable i : integer;
        variable step : integer;

        variable seed_length : integer;
        variable password_start  : integer;
        variable password_length : integer;

        variable generation : string (1 to 2026);
        variable gen_length : integer := 0;

        variable big_i : long;
        variable big_step : long;
        variable big_prev_length : long;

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

        for big_i_offset in 0 to password_length - 1 loop
            big_i := OFFSET + password_start + big_i_offset;

            while big_i > gen_length loop
                big_step := get_step_of(big_i, seed_length);

                big_prev_length :=
                    to_unsigned(seed_length, big_prev_length'length)
                    + resize((big_step - 1) * big_step / 2, big_prev_length'length);

                big_i := resize(2 * big_step - (big_i - big_prev_length), big_i'length);
            end loop;

            write(output_line, generation(to_integer(big_i)));
        end loop;

        writeline(output, output_line);
        finish;
    end process;
end architecture sim;
