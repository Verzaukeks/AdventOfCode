#!/usr/bin/python3
import argparse
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("input")
parser.add_argument("output")
parser.add_argument("entity")
args = parser.parse_args()

data = Path(args.input).read_bytes()
# entries = [f'        {index} => x"{byte:02X}"' for index, byte in enumerate(data)]
# entries.append('        others => x"00"')
entries = [f'x"{byte:02X}"' for byte in data]
initializer = ",".join(entries)


vhdl = f"""library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.types.all;

package {args.entity} is
    constant input_length : integer := {len(data)};
    constant input_line_length : integer := {data.index(10)};

    subtype input_type is input_t(0 to input_length - 1);

    signal input_data : input_type := (
{initializer}
    );
end package {args.entity};
"""

Path(args.output).write_text(vhdl, encoding="utf-8")
