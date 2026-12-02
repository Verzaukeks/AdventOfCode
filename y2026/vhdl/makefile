
GHDL = ghdl
GHDL_FLAGS = --work=work --workdir=build --std=08

DAYS := day01 day02 day03 day04 day05 day06 \
        day07 day08 day09 day10 day11 day12

SUPPORT := types.vhdl utils.vhdl

.PHONY: all clean $(DAYS)

all: clean $(DAYS)

$(DAYS):
	@test -f "$@.vhdl" || { echo "Missing source file: $@.vhdl"; exit 1; }
	@python3 file_to_rom.py "../inputs/d$(patsubst day%,%,$@).txt" "$@_rom.vhdl" "$@_rom"
	@mkdir -p "build"
	@$(GHDL) -a $(GHDL_FLAGS) $(SUPPORT) $@_rom.vhdl $@.vhdl
	@$(GHDL) -e $(GHDL_FLAGS) $@
	@$(GHDL) -r $(GHDL_FLAGS) $@

clean:
	@rm -rf build
	@rm day*_rom.vhdl
