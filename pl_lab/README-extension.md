# PL 编译程序扩充说明

## 已完成内容

1. 将老师提供的旧 Visual C++/MFC 代码移植到 Ubuntu 20.04 + GCC 7.5.0：
   - 移除 `conio.h`、`iostream.h`、`Afxtempl.h` 依赖。
   - 用轻量 `SYMLIST` 替代 MFC `CList`。
   - 兼容 `stricmp`、`iscsymf`、`iscsym`。
   - 修复 Linux 换行行号、字符串结尾空间、解释器 `main` 和常量声明等问题。

2. 扩充词法分析：
   - 新增保留字：`for`、`to`、`downto`、`repeat`、`until`、`case`、`otherwise`。
   - 新增对应符号类型，并加入语句开始符号集合。

3. 扩充递归下降语法分析和语法制导翻译：
   - `for i := a to b do S`
   - `for i := a downto b do S`
   - `repeat S {; S} until E`
   - `case E of C: S {; C: S} [otherwise S] end`

4. 扩充中间代码生成：
   - `for` 使用初始化、条件判断、循环体、步进、回跳的控制流翻译。
   - `repeat` 采用后测循环，条件为假时回跳。
   - `case` 使用临时单元保存选择表达式，对每个常量分支生成比较和跳转。

## 构建

```bash
make
```

生成：

```text
build/plc
build/plrun
```

## 测试

```bash
make test
```

测试程序：`tests/extended_statements.pl`

期望输出：

```text
Your Output:14
Your Output:100
```

## 新增语法示例

```pascal
program extended;
var i,sum,c: integer;
begin
  sum := 0;
  for i := 1 to 5 do sum := sum + i;
  repeat
    sum := sum - 1
  until sum = 14;
  case sum of
    14: c := 100;
    15: c := 200;
    otherwise c := 300
  end;
  call write(sum);
  call write(c)
end.
```
