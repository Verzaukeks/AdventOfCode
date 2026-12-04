library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.day04_rom.all;

entity day04 is
end entity day04;

architecture sim of day04 is
    signal a : CHARACTER;
    signal b : CHARACTER;
    signal c : CHARACTER;
    signal d : CHARACTER;
    signal e : CHARACTER;
    signal f : CHARACTER;
    signal g : CHARACTER;
    signal h : CHARACTER;

    signal c11 : CHARACTER;
    signal c21 : CHARACTER;
    signal c22 : CHARACTER;
    signal c31 : CHARACTER;
    signal c32 : CHARACTER;

    signal r1 : std_logic;
    signal r2 : std_logic;
    signal r3 : std_logic;
    signal r4 : std_logic;
    signal r5 : std_logic;
    signal r6 : std_logic;
    signal r7 : std_logic;

    signal r : integer;
begin
    c11 <=
        a when a /= '?' else
        b when b /= '?' else
        c when c /= '?' else
        d when d /= '?' else
        e when e /= '?' else
        f when f /= '?' else
        g when g /= '?' else
        h when h /= '?' else
        'r';
    c21 <=
        a when a /= '?' else
        c when c /= '?' else
        e when e /= '?' else
        g when g /= '?' else
        'r';
    c22 <=
        b when b /= '?' else
        d when d /= '?' else
        f when f /= '?' else
        h when h /= '?' else
        'r';
    c31 <=
        a when a /= '?' else
        d when d /= '?' else
        g when g /= '?' else
        'r';
    c32 <=
        b when b /= '?' else
        e when e /= '?' else
        h when h /= '?' else
        'r';

    r1 <= '1' when
        (a = '?' or a = c11) and
        (b = '?' or b = c11) and
        (c = '?' or c = c11) and
        (d = '?' or d = c11) and
        (e = '?' or e = c11) and
        (f = '?' or f = c11) and
        (g = '?' or g = c11) and
        (h = '?' or h = c11) else '0';
    r2 <= '1' when
        (a = '?' or a = c21) and
        (b = '?' or b = c22) and
        (c = '?' or c = c21) and
        (d = '?' or d = c22) and
        (e = '?' or e = c21) and
        (f = '?' or f = c22) and
        (g = '?' or g = c21) and
        (h = '?' or h = c22) else '0';
    r3 <= '1' when
        (a = '?' or a = c31) and
        (b = '?' or b = c32) and
        (d = '?' or d = c31) and
        (e = '?' or e = c32) and
        (g = '?' or g = c31) and
        (h = '?' or h = c32) and
        (c = '?' or f = '?' or c = f) else '0';
    r4 <= '1' when
        (a = '?' or e = '?' or a = e) and
        (b = '?' or f = '?' or b = f) and
        (c = '?' or g = '?' or c = g) and
        (d = '?' or h = '?' or d = h) else '0';
    r5 <= '1' when
        (a = '?' or f = '?' or a = f) and
        (b = '?' or g = '?' or b = g) and
        (c = '?' or h = '?' or c = h) else '0';
    r6 <= '1' when
        (a = '?' or g = '?' or a = g) and
        (b = '?' or h = '?' or b = h) else '0';
    r7 <= '1' when
        (a = '?' or h = '?' or a = h) else '0';

    r <=
        1 when r1 else
        2 when r2 else
        3 when r3 else
        4 when r4 else
        5 when r5 else
        6 when r6 else
        7 when r7 else
        8;

    process
        variable i       : integer;
        variable index   : integer;
        variable w_index : integer;

        variable cc   : character;
        variable char : std_logic_vector(7 downto 0);

        variable result_a1 : integer := 0;
        variable good : boolean;

        variable output_line : line;
    begin
        wait for 1 ns;

        -- result_a1 <=
        index := 0;
        while index < input_length loop
            a <= '?';
            b <= '?';
            c <= '?';
            d <= '?';
            e <= '?';
            f <= '?';
            g <= '?';
            h <= '?';

            a <= character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if b /= LF then
            b <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            c <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            d <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            e <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            f <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            g <= cc;

            cc := character'val(to_integer(unsigned(input_data(index))));
            index := index + 1;
            if cc /= LF then
            h <= cc;

            index := index +1;

            end if;
            end if;
            end if;
            end if;
            end if;
            end if;
            end if;
            wait for 1 ns;

            result_a1 := result_a1 + r;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, result_a1);
        writeline(output, output_line);

        -- result_a2 <=
        index := 0;
        w_index := 0;
        while index < input_length loop
            if input_data(index) = x"0A" then
                index := index + 1;
            else
                input_data(w_index) <= input_data(index);
                index := index + 1;
                w_index := w_index + 1;
            end if;
        end loop;
        wait for 1 ns;

        for result_a2 in 1 to w_index loop
            i := 0;
            good := true;

            while i < result_a2 and good loop
                index := i + result_a2;
                char := input_data(i);

                while index < w_index and good loop
                    if char = x"3F" then
                        char := input_data(index);
                    else if input_data(index) /= x"3F" and input_data(index) /= char then
                        good := false;
                    end if; end if;
                    index := index + result_a2;
                end loop;

                i := i + 1;
            end loop;

            if good then
                write(output_line, string'("Result (b2): "));
                write(output_line, result_a2);
                writeline(output, output_line);
                finish;
            end if;
        end loop;

        finish;
    end process;
end architecture sim;
