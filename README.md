# PL 语言编译程序扩充实验

本仓库包含老师提供的 PL 编译程序源码、Linux/ARM64 可运行文件、扩充后的测试程序、生成结果和运行说明。

## 使用环境

- 虚拟机：UTM
- 操作系统：Ubuntu 20.04.5 LTS ARM64
- 编译器：GCC/G++ 7.5.0
- Flex：2.6.4
- Bison：3.5.1
- QtSpim：9.1.9 已安装在虚拟机 `/usr/local/bin/qtspim`

## 目录说明

```text
pl_lab/
  C/src/PL/                 PL 编译器源码
  C/src/interpret/          目标代码解释器源码
  bin/linux-arm64/          已编译可运行文件
    plc                     PL 编译器
    plrun                   PL 目标代码解释器
  tests/
    extended_statements.pl  扩充语句测试程序
    outputs/                测试生成的 .lst/.pld/.lab 文件
  Makefile                  构建与测试脚本
  README-extension.md       实验扩充说明
dist/
  pl_lab_runnable_linux_arm64.tar.gz
```

## 已完成扩充

在原 PL 编译程序基础上，扩充了以下语句：

- `for i := a to b do ...`
- `for i := a downto b do ...`
- `repeat ... until ...`
- `case ... of ... otherwise ... end`

相关修改覆盖词法分析、递归下降语法分析、语义检查和中间代码生成。

## 直接运行

在 Ubuntu 虚拟机中：

```bash
cd ~/pl_lab
./bin/linux-arm64/plc tests/extended_statements.pl
./bin/linux-arm64/plrun tests/extended_statements.pld
```

期望输出：

```text
Your Output:14
Your Output:100
```

## 从源码重新构建

```bash
cd ~/pl_lab
make clean
make
make test
```

`make test` 会重新编译测试程序并用解释器执行。

## 演示建议

```bash
cd ~/pl_lab
cat README-extension.md
cat tests/extended_statements.pl
make clean
make test
```

测试逻辑：

- `for` 计算 `1 + 2 + 3 + 4 + 5 = 15`
- `repeat-until` 将 `sum` 减到 `14`
- `case` 匹配 `14` 分支，把 `c` 赋值为 `100`
- 最终输出 `14` 和 `100`
