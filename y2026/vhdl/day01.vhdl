library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.day01_rom.all;
use work.utils.read_number;

entity day01 is
end entity day01;

architecture sim of day01 is
    constant stride : integer := 4;
    constant length : integer := input_length / stride;

    type numbers_t is array (0 to length - 1) of integer;

    signal s_clk   : std_logic := '0';
    signal s_stage : integer   := 0;

    signal numbers     : numbers_t;
    signal numbers_tmp : numbers_t;
    signal amount      : numbers_t;
    signal amount_norm : numbers_t;

    signal result_a1 : integer := 0;
    signal result_a2 : integer := 0;
begin
    -- sort
    sort_pass : for i in 0 to length - 1 generate
        numbers(i) <=
            read_number(input_data, i * stride, stride - 1) when s_clk = '0' and s_stage = 0 else
            amount_norm(i) * 1000 + numbers_tmp(i)          when s_clk = '0' and s_stage = length + 1 and amount_norm(i) > 0 else
            0                                               when s_clk = '0' and s_stage = length + 1 and amount_norm(i) = 0 else
            1000000                                         when s_clk = '0' and s_stage = length * 2 + 1 and numbers_tmp(i) = 0 else
            numbers_tmp(i)                                  when s_clk = '0' else
            numbers(i);
    end generate sort_pass;

    sort_pass_tmp : for i in 1 to length - 2 generate
        numbers_tmp(i) <=
            numbers(i + 1) when s_clk = '1' and (s_stage mod 2  = i mod 2) and (i + 1 < length) and (numbers(i) > numbers(i + 1)) else
            numbers(i - 1) when s_clk = '1' and (s_stage mod 2 /= i mod 2) and (i     > 0     ) and (numbers(i) < numbers(i - 1)) else
            numbers(i)     when s_clk = '1' else
            numbers_tmp(i);
    end generate sort_pass_tmp;

    numbers_tmp(0) <=
        numbers(0 + 1) when s_clk = '1' and (s_stage mod 2  = 0 mod 2) and (0 + 1 < length) and (numbers(0) > numbers(0 + 1)) else
        numbers(0)     when s_clk = '1' else
        numbers_tmp(0);

    numbers_tmp(length - 1) <=
        numbers(length - 1 - 1) when s_clk = '1' and (s_stage mod 2 /= length - 1 mod 2) and (length - 1     > 0     ) and (numbers(length - 1) < numbers(length - 1 - 1)) else
        numbers(length - 1)     when s_clk = '1' else
        numbers_tmp(length - 1);

    -- count
    amount(0) <= 1 when s_stage <= length else amount(0);
    amount_norm(length - 1) <= amount(length - 1) when s_clk = '1' else amount_norm(length - 1);

    count_numbers : for i in 1 to length - 1 generate
        amount(i) <= amount(i - 1) + 1 when numbers(i) = numbers(i - 1) else 1;
    end generate count_numbers;

    norm_count : for i in 0 to length - 2 generate
        amount_norm(i) <= amount_norm(i) when s_clk = '0' else amount(i) when numbers(i) /= numbers(i + 1) else 0;
    end generate norm_count;

    -- top 3 best items
    result_a1 <= result_a1 when s_stage /= length * 2 else
        (numbers(length - 1) mod 1000) * (numbers(length - 2) mod 1000) * (numbers(length - 3) mod 1000);

    -- bottom 3 worst items
    result_a2 <= result_a1 when s_stage /= length * 3 else
        (numbers(0) mod 1000) * (numbers(1) mod 1000) * (numbers(2) mod 1000);

    -- print
    process
        variable output_line : line;
    begin
        wait for 1 ns;

         --simulate clock
        for i in 0 to length * 3 loop
            s_clk <= '0';
            wait for 5 ns;
            s_clk <= '1';
            wait for 5 ns;
            s_stage <= s_stage + 1;
        end loop;

        --for i in 0 to length - 1 loop
        --    write(output_line, i);
        --    write(output_line, string'(": "));
        --    write(output_line, numbers(i));
        --    write(output_line, string'(": "));
        --    write(output_line, amount_norm(i));
        --    writeline(output, output_line);
        --end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, result_a1);
        writeline(output, output_line);

        write(output_line, string'("Result (b2): "));
        write(output_line, result_a2);
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
