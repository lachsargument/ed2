## ed2 PLAN

**ed2**: modern line-oriented text editor

C17 or C23 (undecided)

**TODO**

1.  多文件/多缓冲区
2.  UTF-8 支持
3.  多级 Undo/Redo
4.  交互式单行编辑
5.  命令历史
6.  上下文查看(grep -C)
7.  默认开启 H
8.  自定义格式提示符(缓冲区名/行号/未保存标记)
9.  替换存储后段(纯内存结构)
10. Tree-sitter 语法高亮

借用 BSD ed 测试集

最小可用实现:

`r` `w` `a` `d` `p` `n` `q`, 基础行号寻址.
