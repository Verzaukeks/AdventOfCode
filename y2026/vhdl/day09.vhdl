library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use std.env.all;
use work.types.all;
use work.utils.all;
use work.day09_rom.all;

entity day09 is
end entity day09;

architecture sim of day09 is
    subtype LONG is unsigned (63 downto 0);

    signal t : character;
    signal b : character;
    signal l : character;
    signal r : character;

    signal t0 : boolean;
    signal t1 : boolean;
    signal b0 : boolean;
    signal b1 : boolean;
    signal l0 : boolean;
    signal l1 : boolean;
    signal r0 : boolean;
    signal r1 : boolean;

    signal i : character;
    signal o : character;
begin
    t1 <= t = '|' or t = 'F' or t = '7';
    b1 <= b = '|' or b = 'L' or b = 'J';
    l1 <= l = '-' or l = 'F' or l = 'L';
    r1 <= r = '-' or r = '7' or r = 'J';

    t0 <= not t1 and t /= '.';
    b0 <= not b1 and b /= '.';
    l0 <= not l1 and l /= '.';
    r0 <= not r1 and r /= '.';

    o <=
         i  when i /= '.'  else
        '|' when (t1 and b1) or (l0 and r0) else
        '-' when (l1 and r1) or (t0 and b0) else
        'F' when (r1 and b1) or (t0 and l0) else
        '7' when (l1 and b1) or (t0 and r0) else
        'L' when (t1 and r1) or (l0 and b0) else
        'J' when (t1 and l1) or (r0 and b0) else
        i;

    process
        variable flag : boolean;
        variable data : string (1 to input_length);
        variable dat2 : string (1 to input_length);

        variable f : long;
        variable chr : character;

        variable result_a1 : long := (others => '0');
        variable result_a2 : long := (others => '0');
        variable output_line : line;
    begin
        for j in 1 to input_length loop
            data(j) := character'val(to_integer(unsigned(input_data(j - 1))));
        end loop;

        -- result_a1 <=
        flag := true;
        while flag loop
            flag := false;

            for j in data'range loop
                t <= data(j - input_line_length - 1) when j - input_line_length - 1 >= 1 else '#';
                b <= data(j + input_line_length + 1) when j + input_line_length + 1 <= input_length else '#';
                l <= data(j - 1) when j - 1 >= 1 else '#';
                r <= data(j + 1) when j + 1 <= input_length else '#';
                i <= data(j);

                wait for 1 ns;

                if i /= o then
                    data(j) := o;
                    flag := true;
                end if;
            end loop;
        end loop;

        for x in 0 to input_line_length - 1 loop
        for y in 0 to input_line_length - 1 loop
            chr := data(x + y * (input_line_length + 1) + 1);
            f := to_unsigned(x * 1000 + y + 1, f'length);
            f :=
                resize(f *  2, f'length) when chr = '|' else
                resize(f *  3, f'length) when chr = '-' else
                resize(f *  5, f'length) when chr = 'F' else
                resize(f *  7, f'length) when chr = '7' else
                resize(f * 11, f'length) when chr = 'L' else
                resize(f * 13, f'length) when chr = 'J' else
                to_unsigned(0, f'length);
            result_a1 := result_a1 + f;
        end loop;
        end loop;

        write(output_line, string'("Result (a1): "));
        write(output_line, unsigned_to_dec_string(result_a1));
        writeline(output, output_line);

        finish;
    end process;
end architecture sim;
