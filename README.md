
**umapper** is a modification to QMK for when you run up against the limits of QMK layouts.

It implements [totalmapper](https://github.com/ellbur/totalmapper)-style layouts in keyboard firmware: any key as a modifier, absorbing modifiers (with `except_next`), `requires_fresh`, and keys that do not repeat. totalmapper's special repeat keys are not supported, since timed repeat events sent from the keyboard are not reliable; such keys just do not repeat. Layouts are compiled to C with [umapper-layout-generation](https://github.com/ellbur/umapper-layout-generation).

## Using it in a QMK keyboard

Copy this directory into the root of a QMK tree as `umapper/`, put the generated layout in `umapper/layout-definitions.c`, and add to the keymap's `rules.mk`:

```make
SRC += $(TOP_DIR)/umapper/main.c
SRC += $(TOP_DIR)/umapper/mapping.c
SRC += $(TOP_DIR)/umapper/layout-definitions.c
```

Then call `umapper_init()` once and send basic keycodes through `umapper_process_key(keycode, pressed)`. See [s76-launch-3-0-with-umapper](https://github.com/ellbur/s76-launch-3-0-with-umapper) (`keyboards/system76/launch_3/keymaps/default/process_action_remap.c`) for a working example.

`layout-definitions.c` in this repository is the super-dvorak layout used on the Launch 3.

## Tests

Tests build outside QMK, with `tests/qmk/keycodes.h` standing in for QMK's `keycodes.h`:

```sh
./run-test tests/test-super-dvorak.c
```
