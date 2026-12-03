## PLAN

**ed2**: modern line-oriented text editor

- **Standards**: C11 (decided)
- **Platforms**: Linux, BSD, Darwin

**MVP**

1. `a` `i` `d` `p` `n` `r` `w` `q` `\n`
2. basic line number addressing
3. `ed2 <file>`

**TO-DO**

1.  pure in mem, dynamic array of lines
2.  multiple buffers
3.  UTF-8 support
4.  multiple Undo/Redo
5.  interactive single line edit
6.  command history
7.  context check (grep -C)
8.  customizable prompt
    (buffer name/line number/unsave mark)
9.  Tree-sitter highlight

| cmd | desc | note |
| --- | --- | --- |
| `b` | buffer | |
| `B` | list buffer | |
| `U` | redo | |
| `C` | context | |
| `I` | interactive edit | |

modified FreeBSD ed test script `tests/ed_test.sh`

**Command Table**

| cmd | desc | note |
| --- | --- | --- |
| `a` | append | |
| `i` | insert | |
| `c` | change | |
| `d` | delete | |
| `j` | join | |
| `s` | substitute | |
| `m` | move | cut + paste |
| `t` | transfer | copy + paste |
| `u` | undo | |

| cmd | desc | note |
| --- | --- | --- |
| `p` | print | |
| `z` | scroll | print page or window |
| `l` | list | show invisible chars |
| `n` | number | num`\t`content, default=`.`|
| `=` | line number | only line number, default=`$` |
| `k` | mark | mark line with a-z |

| cmd | desc | note |
| --- | --- | --- |
| `g` | global | batch on match |
| `G` | interactive global | |
| `v` | invert | batch on non-match |
| `V` | interactive invert | |

| cmd | desc | note |
| --- | --- | --- |
| `P` | prompt | |
| `h` | help | |
| `H` | toggle help | |
| `!` | shell escape | |


| cmd | desc | note |
| --- | --- | --- |
| `e` | edit | |
| `E` | force edit | |
| `r` | read | |
| `w` | write | |
| `W` | append write | |
| `f` | filename | |
| `q` | quit | |
| `Q` | force quit | |

- Print suffix: `p` `l` `n`
- Empty command: `\n` will be `+1p` or `<addr>p`
- Comment: `#` for test

**CLI Flags**

- Silent mode: `-s` `-`
- Prompt: `-p <string>`
- Version: `--version`

**Notes**

1. If Non-TTY, keep POSIX behavior as default
