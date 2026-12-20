#!/usr/bin/env rakudo

# Prints the key_names table for debugging.c from the basic keycodes in
# tests/qmk/keycodes.h (the same names and values as QMK's keycodes.h).

for 'tests/qmk/keycodes.h'.IO.lines -> $line {
  if $line ~~ /^\s* (KC_\w+) \s* '=' \s* '0x' (<xdigit>+) ','/ -> ($name, $value) {
    say "  [$name] = \"$name\"," if :16(~$value) < 0xE8;
  }
}
