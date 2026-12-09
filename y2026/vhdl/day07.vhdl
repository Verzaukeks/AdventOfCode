library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.utils.all;
use work.day07_rom.all;

entity day07 is
end entity day07;

architecture sim of day07 is
    type nums_t is array (0 to 1000) of integer;
begin
    process
        variable i : integer := 0;
        variable j : integer;
        variable ox : integer;
        variable oy : integer;
        variable flag : boolean;

        variable word : string (1 to 6);
        variable word_i : integer;
        variable word_j : integer;
        variable word_k : integer;
        variable words : words_t := (
            size => 0,
            data => (others => (others => ' '))
        );

        variable nx : nums_t := (others => -1);
        variable ny : nums_t := (others => -1);

        variable output_line : line;
    begin
        -- fill words
        i := 0;
        while i < input_length loop
            j := i;
            word := (others => ' ');
            while input_data(j) /= x"20" loop
                word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                j := j + 1;
            end loop;
            words := words_insert(words, word);
            i := j + 4;

            -- at
            if input_data(i) = x"61" then
            end if;

            -- between
            if input_data(i) = x"62" then
                i := i + 8;

                j := i;
                word := (others => ' ');
                while input_data(j) /= x"20" loop
                    word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                    j := j + 1;
                end loop;
                words := words_insert(words, word);
                i := j + 5;

                j := i;
                word := (others => ' ');
                while input_data(j) /= x"0A" loop
                    word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                    j := j + 1;
                end loop;
                words := words_insert(words, word);
                i := j;
            end if;

            -- offset
            if input_data(i) = x"2B" or input_data(i) = x"2D" then
                j := 1 when input_data(i) = x"2B" else -1;
                while input_data(i) /= x"2C" loop
                    i := i + 1;
                end loop;
                i := i + 1;

                j := 1 when input_data(i) = x"2B" else -1;
                while input_data(i) /= x"20" loop
                    i := i + 1;
                end loop;
                i := i + 6;

                j := i;
                word := (others => ' ');
                while input_data(j) /= x"0A" loop
                    word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                    j := j + 1;
                end loop;
                words := words_insert(words, word);
                i := j;
            end if;

            -- goto next line
            while input_data(i) /= x"0A" loop
                i := i + 1;
            end loop;
            i := i + 1;
        end loop;

        -- find positions
        flag := true;
        while flag loop
            i := 0;
            flag := false;

            while i < input_length loop
                j := i;
                word := (others => ' ');
                while input_data(j) /= x"20" loop
                    word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                    j := j + 1;
                end loop;
                word_i := get_id_of_word(words, word);
                i := j + 4;

                -- at
                if input_data(i) = x"61" and nx(word_i) = -1 then
                    i := i + 3;
                    nx(word_i) := read_number(input_data, i, 6);
                    while input_data(i) /= x"2C" loop
                        i := i + 1;
                    end loop;
                    i := i + 1;
                    ny(word_i) := read_number(input_data, i, 6);
                    flag := true;
                end if;

                -- between
                if input_data(i) = x"62" then
                    i := i + 8;

                    j := i;
                    word := (others => ' ');
                    while input_data(j) /= x"20" loop
                        word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                        j := j + 1;
                    end loop;
                    word_j := get_id_of_word(words, word);
                    i := j + 5;

                    j := i;
                    word := (others => ' ');
                    while input_data(j) /= x"0A" loop
                        word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                        j := j + 1;
                    end loop;
                    word_k := get_id_of_word(words, word);
                    i := j;

                    if nx(word_i) = -1 and nx(word_j) /= -1 and nx(word_k) /= -1 then
                        nx(word_i) := (nx(word_j) + nx(word_k)) / 2;
                        ny(word_i) := (ny(word_j) + ny(word_k)) / 2;
                        flag := true;
                    end if;

                    if nx(word_i) /= -1 and nx(word_j) = -1 and nx(word_k) /= -1 then
                        nx(word_j) := nx(word_i) * 2 - nx(word_k);
                        ny(word_j) := ny(word_i) * 2 - ny(word_k);
                        flag := true;
                    end if;

                    if nx(word_i) /= -1 and nx(word_j) /= -1 and nx(word_k) = -1 then
                        nx(word_k) := nx(word_i) * 2 - nx(word_j);
                        ny(word_k) := ny(word_i) * 2 - ny(word_j);
                        flag := true;
                    end if;
                end if;

                -- offset
                if input_data(i) = x"2B" or input_data(i) = x"2D" then
                    j := 1 when input_data(i) = x"2B" else -1;
                    ox := j * read_number(input_data, i + 1, 6);
                    while input_data(i) /= x"2C" loop
                        i := i + 1;
                    end loop;
                    i := i + 1;

                    j := 1 when input_data(i) = x"2B" else -1;
                    oy := j * read_number(input_data, i + 1, 6);
                    while input_data(i) /= x"20" loop
                        i := i + 1;
                    end loop;
                    i := i + 6;

                    j := i;
                    word := (others => ' ');
                    while input_data(j) /= x"0A" loop
                        word(j - i + 1) := character'val(to_integer(unsigned(input_data(j))));
                        j := j + 1;
                    end loop;
                    word_j := get_id_of_word(words, word);
                    i := j;

                    if nx(word_i) = -1 and nx(word_j) /= -1 then
                        nx(word_i) := nx(word_j) + ox;
                        ny(word_i) := ny(word_j) + oy;
                        flag := true;
                    end if;

                    if nx(word_i) /= -1 and nx(word_j) = -1 then
                        nx(word_j) := nx(word_i) - ox;
                        ny(word_j) := ny(word_i) - oy;
                        flag := true;
                    end if;
                end if;

                -- goto next line
                while input_data(i) /= x"0A" loop
                    i := i + 1;
                end loop;
                i := i + 1;
            end loop;
        end loop;

        -- print
        word := "SHOVEL";
        word_i := get_id_of_word(words, word);

        write(output_line, string'("Result (a1): "));
        write(output_line, nx(word_i));
        write(output_line, string'(","));
        write(output_line, ny(word_i));
        writeline(output, output_line);

        -- result_a2 <=
        word := ("TVT", others => ' ');
        word_i := get_id_of_word(words, word);

        write(output_line, string'("Result (a2): "));
        write(output_line, nx(word_i));
        write(output_line, string'(","));
        write(output_line, ny(word_i));
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
