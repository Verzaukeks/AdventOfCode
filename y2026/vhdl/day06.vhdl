library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.utils.all;
use work.day06_rom.all;

entity day06 is
end entity day06;

architecture sim of day06 is
    constant MAX_NUMBER : integer := 2026;
    constant ROOT       : integer := 41;

    subtype adj_t is list_t (0 to 4);
    type adjl_t is array (1 to MAX_NUMBER) of adj_t;
    type dist_t is array (1 to MAX_NUMBER) of integer;
begin
    process
        variable i : integer;
        variable col : integer;
        variable node_a : integer;
        variable node_b : integer;
        variable node_c : integer;

        variable adjl : adjl_t := (others => (others => 0));
        variable dist : dist_t := (others => 123456789);

        variable nx  : dist_t := (others => -1);
        variable ny  : dist_t := (others => -1);
        variable row : dist_t := (others => -1);

        variable r_index : integer;
        variable w_index : integer;
        variable numbers : list_t (0 to MAX_NUMBER) := (others => 0);

        variable offset_x : integer;
        variable offset_y : integer;

        variable output_line : line;
    begin
        wait for 1 ns;

        -- parse adjl
        i := 0;
        while i < input_length loop -- foreach line
            node_a := read_number(input_data, i, 4);
            while input_data(i) /= x"2D" loop
                i := i + 1;
            end loop;
            while input_data(i) /= x"0A" loop -- foreach edge
                i := i + 1;
                node_b := read_number(input_data, i, 4);
                while input_data(i) /= x"2C" and input_data(i) /= x"0A" loop
                    i := i + 1;
                end loop;
                adjl(node_a) := append_to_list(adjl(node_a), node_b);
                adjl(node_b) := append_to_list(adjl(node_b), node_a);
            end loop;
            i := i + 1;
        end loop;

        -- result_a1 <=
        r_index := 0;
        w_index := 0;

        for node in 1 to MAX_NUMBER loop
            if adjl(node)(0) = 2 then
                dist(node) := 0;
                numbers(w_index) := node;
                w_index := w_index + 1;
            end if;
        end loop;

        while r_index < w_index loop
            node_a := numbers(r_index);
            r_index := r_index + 1;

            for j in 1 to adjl(node_a)(0) loop
                node_b := adjl(node_a)(j);

                if dist(node_a) + 1 < dist(node_b) then
                    dist(node_b) := dist(node_a) + 1;
                    numbers(w_index) := node_b;
                    w_index := w_index + 1;
                end if;
            end loop;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, numbers(w_index - 1));
        writeline(output, output_line);

        -- result_a2 <=
        for try_number in 0 to 3 loop
        for try_direction in 1 to 2 loop
            nx  := (others => -1);
            ny  := (others => -1);
            row := (others => -1);

            nx(numbers(try_number)) := 1;
            ny(numbers(try_number)) := 1;
            row(1) := numbers(try_number);

            -- first row
            col := 2;
            while col <= ROOT loop
                node_a := row(col - 2) when col - 2 > 0 else -1;
                node_b := row(col - 1);

                if col = 2 then
                    i := adjl(node_b)(try_direction);
                else
                    for index in 1 to adjl(node_b)(0) loop
                        node_c := adjl(node_b)(index);
                        if node_c /= node_a and ((adjl(node_c)(0) = 3 and col < ROOT) or (adjl(node_c)(0) = 2 and col = ROOT)) then
                            i := node_c;
                        end if;
                    end loop;
                end if;

                node_c := i;
                nx(node_c) := col;
                ny(node_c) := 1;
                row(col) := node_c;
                col := col + 1;
            end loop;

            -- following rows
            while adjl(row(1))(0) /= 2 or ny(row(1)) = 1 loop
                col := 1;
                while row(col) /= -1 loop
                    node_a := row(col);
                    node_b := -1;

                    for index in 1 to adjl(node_a)(0) loop
                        node_c := adjl(node_a)(index);
                        if nx(node_c) = -1 and ny(node_c) = -1 then
                            node_b := node_c;
                        end if;
                    end loop;

                    nx(node_b) := nx(node_a);
                    ny(node_b) := ny(node_a) + 1;
                    row(col) := node_b;
                    col := col + 1;
                end loop;
            end loop;

            offset_x := 47 - nx(1);
            offset_y := 30 - ny(1);

            if
                nx(2) + offset_x = 29 and ny(2) + offset_y = 59 and
                nx(3) + offset_x = 56 and ny(3) + offset_y = 35
            then

                write(output_line, string'("Result (a2): "));
                write(output_line, nx(2026) + offset_x);
                write(output_line, string'(","));
                write(output_line, ny(2026) + offset_y);
                writeline(output, output_line);
            end if;
        end loop;
        end loop;

        finish;
    end process;
end architecture sim;
