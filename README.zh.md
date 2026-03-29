# LuaLaTeX 量子场论压力测试基准

以粒子物理学**标准模型** (Standard Model) 量子场论为叙事主线，系统性地
压力测试 LuaLaTeX (TeX Live 2026) 的排版能力——涵盖 OpenType 数学字体、
Feynman 图自动布局、3D 绘图、Lua 脚本引擎、中西文混排等核心场景。

> [English](README.md)

---

## 项目结构

```
.
├── main.tex                  # 主文档入口
├── preamble.tex              # 导言区加载器（薄 wrapper）
├── preamble/
│   ├── layout.tex            #   版面 · 色彩 · 章节格式
│   ├── packages.tex          #   数学 · 物理 · 图形 · 表格宏包
│   ├── theorems.tex          #   tcolorbox 定理环境
│   └── refs-macros.tex       #   hyperref · cleveref · 文献 · 便捷命令
├── chapters/
│   ├── ch01-symmetry.tex     #   第 1 章  规范对称性与群结构
│   ├── ch02-lagrangian.tex   #   第 2 章  标准模型拉格朗日量
│   ├── ch03-pathintegral.tex #   第 3 章  路径积分与泛函方法
│   ├── ch04-feynman.tex      #   第 4 章  Feynman 图与散射振幅
│   ├── ch05-renorm.tex       #   第 5 章  重整化与跑动耦合常数
│   ├── ch06-pheno.tex        #   第 6 章  粒子唯象与精密测量
│   ├── ch07-lua.tex          #   第 7 章  LuaTeX 引擎深度测试
│   ├── ch08-fonts.tex        #   第 8 章  字体与 OpenType 数学排版
│   └── app-references.tex    #   附录    交叉引用与参考文献系统
├── reference.bib             # 参考文献数据库（12 条）
├── .latexmkrc                # Latexmk 构建配置
├── .gitattributes            # Git 属性（如行尾处理）
├── .gitignore                # Git 忽略规则
├── build/                    # 编译中间文件（.aux, .log, …）
└── output/                   # 最终产物（main.pdf, SyncTeX）
```

## 前置依赖

| 依赖 | 最低版本 | 说明 |
|------|---------|------|
| TeX Live | 2026 | 完整安装，含 LuaHBTeX 1.24.0 |
| Biber | 2.21+ | 参考文献后端 |
| LXGW 字体集 | — | `fontset=lxgw` 所需的霞鹜系列 OpenType 字体 |

## 构建方法

### 命令行

```bash
# 完整构建（自动多遍 lualatex + biber）
latexmk main.tex

# 清理中间文件
latexmk -c main.tex

# 清理全部（含 PDF）
latexmk -C main.tex
```

`.latexmkrc` 已配置：`$pdf_mode = 4`（LuaLaTeX）、`$out_dir = 'output'`、
`$aux_dir = 'build'`，无需额外参数。

### VS Code (LaTeX Workshop)

1. 安装推荐扩展 `james-yu.latex-workshop`（项目已含 `.vscode/extensions.json`）
2. 打开项目文件夹
3. 选择 **latexmk (latexmkrc)** 或 **latexmk (lualatex)** recipe 构建
4. 编译产物 → `output/main.pdf`

## 宏包覆盖

本文档覆盖以下宏包 / 工具的压力测试：

`unicode-math` · `mathtools` · `tikz-cd` · `nicematrix` · `physics2` ·
`derivative` · `tikz-feynman` · `simplewick` · `witharrows` · `cancel` ·
`slashed` · `pgfplots`（极坐标 / 3D / fillbetween / xbar） ·
`tabularray` · `siunitx` · `tcolorbox` · `lua-ul` · `luacode` ·
`hologo` · `microtype` · `marginnote` · `biblatex`（GB/T 7714-2015）·
`cleveref` · `hyperref`

## 许可

本项目仅用于排版引擎测试与教学演示。物理内容引自公开文献。
