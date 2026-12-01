## PLAN

**ed2**: modern line-oriented text editor

C17 or C23 (undecided)

**TO-DO**

1.  纯内存动态行数组
2.  多文件/多缓冲区
3.  UTF-8 支持
4.  多级 Undo/Redo
5.  交互式单行编辑
6.  命令历史
7.  上下文查看 (grep -C)
8.  自定义提示符 (缓冲区名/行号/未保存标记)
9.  Tree-sitter 语法高亮 (分离/默认不加载)

| cmd | desc | note |
| --- | --- | --- |
| `b` | buffer | |
| `B` | list buffer | |
| `U` | redo | |
| `C` | context | |
| `I` | interactive edit | |

借用 FreeBSD ed 测试脚本 `tests/ed_test.sh`

**MVP**

1. `a` `i` `c` `d` `p` `n` `r` `w` `q` 
2. `ed2 <file>`
3. 基础行号寻址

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
- Empty command: `+1p` or `<addr>p`
- Comment: `#` for test

**CLI Flags**

- Silent mode: `-s` `-`
- Prompt: `-p <string>`
- Version: `--version`

**Notes**

1. 非 TTY 严格保持纯文本 POSIX 行为
