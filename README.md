<div align="center">

<img src="images/sztu.png" alt="深圳技术大学校徽" width="84">

# 深圳技术大学本科毕业论文（设计）LaTeX 模板

**Shenzhen Technology University Undergraduate Thesis LaTeX Template**

[![Engine](https://img.shields.io/badge/Engine-XeLaTeX-003F88?style=flat-square)](https://www.tug.org/xetex/) [![BibTeX](https://img.shields.io/badge/Citation-GB%2FT%207714--2015-003F88?style=flat-square)](https://github.com/CTeX-org/gbt7714-bibtex-style) [![License](https://img.shields.io/badge/License-MIT-2E6B4E?style=flat-square)](LICENSE)

[设计原则](#设计原则与规范依据) · [版式规格](#装订顺序与版式规格) · [快速开始](#快速开始) · [目录结构](#工程目录结构) · [配置说明](#元数据与版式配置) · [问题反馈](#问题反馈与交流) · [许可协议](#开源许可与版权说明)

</div>

## 设计原则与规范依据

本模板依据深圳技术大学教务部印发的[《本科生毕业论文（设计）撰写规范及要求》](official_documents/本科生毕业论文（设计）撰写规范及要求.doc)编制。规范未作明文限定的版面细节（如封面多行题名居中下划线、页眉分隔线、表格字号、定理证明环境及跨平台字库回退），按国内学术出版惯例设定。

> [!NOTE]
> 仓库随附的[《本科论文格式范例（2026）》](official_documents/本科论文格式范例2026.docx)仅供感官参考，不作为排版依据。该 Word 范例存在多处与明文规范不符之处（如三级标题误设为四号而非小三号、英文摘要混用中文字体且未设加粗、页脚总页数统计错位等）；凡与《撰写规范》冲突处，均以《撰写规范》条文为准。若所在学院另有经教务部备案的实施细则，可在配置文件中按需调整。

<div align="center">
<table>
  <thead>
    <tr>
      <th align="center">封面版式预览</th>
      <th align="center">正文三级标题与引文版式预览</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><a href="sztuthesis_main.pdf"><img src="images/cover.jpg" alt="封面版式预览" width="360"></a></td>
      <td align="center"><a href="sztuthesis_main.pdf"><img src="images/preview_body.jpg" alt="正文版式预览" width="360"></a></td>
    </tr>
  </tbody>
</table>
<sub>点击预览图可查阅完整示例文档 <a href="sztuthesis_main.pdf"><code>sztuthesis_main.pdf</code></a></sub>
</div>

## 装订顺序与版式规格

模板严格按照《撰写规范》规定的装订次序与排版参数封装底层样式，核心规格如下表所示：

| 装订部分 | 《撰写规范》明文要求与本模板设定 | 页码 |
| :--- | :--- | :---: |
| **1.&#8288;&nbsp;封面** | 教务部统一版式；题名二号楷体加粗居中（多行自动居中），信息栏三号楷体加粗居中 | 无 |
| **2.&#8288;&nbsp;诚信&#8288;声明** | 学校统一正文与落款格式，自动填入单行题名，预留手签与日期空间 | 无 |
| **3.&#8288;&nbsp;目录** | 单独成页；四号宋体、1.5 倍行距、引导点两端对齐；章、节、小节阶梯缩进 | 无 |
| **4.&#8288;&nbsp;中文&#8288;摘要** | 主标题二号华文中宋加粗居中（副标题四号宋体）；`【】`内四号楷体加粗、外小四号楷体，1.5 倍行距、两端对齐 | `I` |
| **5.&#8288;&nbsp;英文&#8288;摘要** | 题名二号 Times New Roman 加粗居中；`【】`内四号加粗、外小四号 Times New Roman，1.5 倍行距、两端对齐 | `II` |
| **6.&#8288;&nbsp;论文&#8288;正文** | 层次采用 `1.` / `1.1` / `1.1.1`；一至三级标题依次为小二、三号、小三号黑体加粗；正文小四号宋体，1.5 倍行距、段前段后 0.5 行、两端对齐 | 阿拉伯数字 |
| **7.&#8288;&nbsp;图表&#8288;公式** | 按章编序（如`图 2-1`、`表 2-1`、`(3-1)`、`算法 3-1`）；图题居下、表题居上，题名与表内文字均为五号宋体 | 续正文 |
| **8.&#8288;&nbsp;参考&#8288;文献** | 符合 GB/T 7714—2015 顺序编码制；默认小四号楷体顶格`【参考文献】`，条目五号楷体顶格、1.5 倍行距、两端对齐 | 续正文 |
| **9.&#8288;&nbsp;致谢** | 标题与一级标题一致（小二号黑体加粗居中），正文小四号宋体、1.5 倍行距、段前段后 0.5 行、两端对齐 | 续正文 |
| **10.&#8288;&nbsp;附录** | 非必需，装订于致谢之后；自动按`附录 A`、`附录 B`编排，图表与公式独立按`A-1`编号 | 续正文 |

## 快速开始

### 1. 编译环境要求

请安装完整的现代 TeX 发行版（建议 2022 年及以后版本）：

- **Windows / Linux**：安装 [TeX Live](https://www.tug.org/texlive/)（国内网络可通过[清华大学开源软件镜像站](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/Images/)或[阿里云镜像站](https://mirrors.aliyun.com/CTAN/systems/texlive/Images/)获取 `texlive.iso` 离线镜像）。
- **macOS**：安装 [MacTeX](https://www.tug.org/mactex/)。

模板内置跨平台字体自动匹配机制：在 Windows 环境下默认调用标准中易字库（`SimSun`、`SimHei`、`KaiTi`、`FangSong`）与 `Times New Roman`；在缺少上述字库的 macOS 或 Linux 环境中，自动回退至系统对应字库或 TeX Live 内置的 Fandol 与 TeX Gyre 开源字库，无需手工修改类文件即可正常编译。

### 2. 编译方式

#### 命令行构建（Windows Git Bash / macOS / Linux）

仓库根目录已配置 `.latexmkrc`、`build.sh` 与 `Makefile`，任选其一执行即可生成 `sztuthesis_main.pdf`：

```bash
# 推荐：增量编译（自动调用 latexmk 与 xelatex）
bash build.sh

# 先清理全部中间辅助文件，再执行冷启动全量编译
bash build.sh --clean

# 清理编译产生的辅助文件（保留已生成的 PDF）
bash texclear.sh
```

若系统装有 `make` 与 `texcount`，亦可使用：

```bash
make              # 编译生成 sztuthesis_main.pdf
make pvc          # 监听文件变更并持续自动编译
make wordcount    # 统计论文纯中文字数与总字数
make clean        # 清理编译中间文件
```

#### Visual Studio Code（推荐桌面编辑环境）

1. 在 VS Code 扩展市场中安装 **LaTeX Workshop**（扩展标识符：`James-Yu.latex-workshop`）。
2. 直接使用 VS Code 打开本仓库根目录。仓库内置的 [`.vscode/settings.json`](.vscode/settings.json) 已完成主文档锁定与 `latexmk (xelatex)` 编译链配置，无需修改全局设置。
3. 打开任意章节文件编辑后，按 <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>B</kbd>（macOS 为 <kbd>⌘</kbd>+<kbd>⌥</kbd>+<kbd>B</kbd>）触发编译；按 <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>V</kbd> 打开内置 PDF 预览，按住 <kbd>Ctrl</kbd>（macOS 为 <kbd>⌘</kbd>）点击 PDF 任意位置可反向跳转至对应源码行。

#### Overleaf 在线平台

将本仓库打包为 `.zip` 压缩包（或执行 `make zip` 生成 `thesis.zip`）并上传至 Overleaf 新建项目。由于根目录已提供 [`.latexmkrc`](.latexmkrc)，平台将自动识别并采用 `XeLaTeX` 引擎完成编译。

#### TeXstudio / Texifier 等传统编辑器

将项目根文档（Root Document）指定为 `sztuthesis_main.tex`，默认编译器设为 **XeLaTeX**，文献处理工具设为 **BibTeX**。首次引入或增删参考文献时，按 `XeLaTeX → BibTeX → XeLaTeX → XeLaTeX` 顺序完整执行一轮即可解析全部交叉引用。

## 工程目录结构

日常撰写论文仅需编辑 `content/` 目录下的章节文件、`images/` 目录下的插图以及 `thesis-references.bib` 文献库，一般无需改动文档类与主控文件：

```text
SZTU-Thesis-Latex-Template/
├── SZTUthesis.cls              # 文档类定义文件（封装全部页面几何、字体、标题与环境样式）
├── sztuthesis_main.tex         # 论文主控入口文件（组织各部分装订顺序）
├── thesis-references.bib       # BibTeX 参考文献数据库
├── content/                    # 论文内容源码目录
│   ├── info.tex                # 论文元数据与版式微调开关（题名、作者、导师、关键词等）
│   ├── abstractcn.tex          # 中文摘要正文
│   ├── abstracten.tex          # 英文摘要正文
│   ├── content.tex             # 论文各章正文（大型论文可按章拆分为多个 .tex 后在主文件引入）
│   ├── acknowledgements.tex    # 致谢正文
│   └── appendix.tex            # 附录内容（非必需，无附录时可在主文件中注释）
├── images/                     # 插图资源目录（已加入图形搜索路径，插图时可直接写文件名）
├── fonts/                      # 随附标题专用字库目录（华文中宋）
├── official_documents/         # 学校《撰写规范及要求》原文及参考格式范例
├── gbt7714.sty                 # GB/T 7714—2015 文献引用宏包
├── gbt7714-numerical.bst       # GB/T 7714—2015 顺序编码制著录样式
├── .latexmkrc                  # latexmk 与 Overleaf 自动化编译配置
├── .vscode/                    # VS Code (LaTeX Workshop) 工作区工程配置
├── build.sh / Makefile         # 跨平台编译与字数统计脚本
└── texclear.sh                 # 编译中间文件安全清理脚本
```

## 元数据与版式配置

所有论文基本信息与可选版式微调项统一集中在 [`content/info.tex`](content/info.tex) 的 `\sztusetup{...}` 接口中配置：

```tex
\sztusetup{
  title-cn         = {深圳技术大学本科毕业论文（设计）\\LaTeX 模板排版规范与示例},
  % subtitle-cn    = {——副标题示例（无副标题请保持注释）},
  title-en         = {Undergraduate Thesis Template for SZTU},
  author           = {郭小侠},
  student-id       = {2022001001},
  department       = {大数据与互联网学院},
  major            = {物联网工程},
  supervisor       = {郭大侠},
  supervisor-title = {副教授},
  date             = {2026年5月18日},
  keywords-cn      = {毕业论文；结构化排版；国家标准；文档工程},
  keywords-en      = {undergraduate thesis; structured typesetting; GB/T 7714},
}
```

针对各学院备案实施细则或答辩评审阶段的不同需求，`\sztusetup` 提供以下可选配置键（保持默认即可满足学校通用规范）：

| 配置键 | 可选值（粗体为默认值） | 功能说明 |
| :--- | :--- | :--- |
| `subtitle-cn` / `subtitle-en` | 字符串（默认为空） | 设置摘要页中英文副标题（中文四号宋体居中，英文四号 Times New Roman 居中） |
| `cover-style` | **`default`** \| `hse` | 切换封面信息栏字段排列预设（`hse` 对应姓名、学号、专业、学院顺序） |
| `cover-fields` | 逗号分隔字段列表 | 自定义封面字段顺序或增补 `sub-supervisor`（副指导教师）栏目 |
| `bib-heading` | **`bracket`** \| `section` | `bracket` 采用《撰写规范》明文规定的小四号楷体顶格`【参考文献】`；`section` 采用小二号黑体居中`参考文献` |
| `page-style` | **`total`** \| `page` \| `plain` | 正文页脚页码格式：`第 X 页，共 Y 页` / `第 X 页` / 纯数字 `X` |
| `chapter-break` | **`true`** \| `false` | 控制正文各章（`\section`）是否自动另起新页 |
| `color-links` | **`false`** \| `true` | `false` 将目录、引文及网址链接统一设为黑色（适合打印与归档提交）；`true` 启用彩色链接以便电子审阅 |
| `blind-review` | **`false`** \| `true` | 开启盲审匿名模式，自动隐去封面上的作者姓名、学号及指导教师信息 |

> [!TIP]
> 封面中文题名较长时，若不插入 `\\`，模板将在达到版心宽度上限时自动折行并保持各行居中；若希望按语义词汇精确控制断行位置，可在 `title-cn` 中手动插入 `\\`（如上例所示），模板会自动计算最宽行尺寸并生成等宽居中的双行下划线，同时自动剔除页眉与诚信声明中的换行符。

## 写作参考要点

编译后的示例文档 [`sztuthesis_main.pdf`](sztuthesis_main.pdf)（对应源码 [`content/content.tex`](content/content.tex) 与 [`content/appendix.tex`](content/appendix.tex)）已完整展示常见学术排版要素的标准写法：

- **插图编排**：优先选用 `.pdf` 矢量图或 300 dpi 以上 `.png` / `.jpg` 位图置于 `images/` 目录。常规插图推荐使用 `\begin{figure}[htbp]` 交由引擎优化版面；确需严格固定在两段文字之间时，可使用 `\begin{figure}[H]`。多子图并排请使用 `subfigure` 环境。
- **学术表格**：推荐使用 `booktabs` 宏包提供的 `\toprule`、`\midrule`、`\bottomrule` 绘制标准三线表；含长文本列可使用 `tabularx`，跨页长表可使用 `longtable`。`table` 与 `longtable` 内部文字已由文档类自动设为五号宋体。
- **公式、定理与算法**：重要公式使用 `equation`、`align` 环境并通过 `\eqref{...}` 引用；预置 `definition`、`theorem`、`lemma`、`corollary`、`assumption`、`example` 与 `proof` 环境；伪代码使用 `algorithm` 搭配 `algpseudocode` 编排，程序源码使用 `lstlisting` 环境。
- **文献著录细节**：《撰写规范》要求本科毕业论文参考文献不少于 10 篇，其中外文文献不少于 2 篇。在 `thesis-references.bib` 中录入英文文献时，题名内的专有名词缩写（如 `{LaTeX}`、`{PID}`、`{FPGA}`、`{IEEE}`）请使用花括号包裹，防止按国家标准句首大写规则转换时被转为小写。若论文需要单独编排尾注性质的“注释”，可在参考文献前使用 `\begin{thesisnotes} ... \end{thesisnotes}` 环境。

## 问题反馈与交流

本仓库**仅接受 [Issue](https://github.com/SZTU-ACM/SZTU-Thesis-Latex-Template/issues)，不接受 Pull Request**。

- **缺陷报告与规范更新**：如发现版式偏差、编译异常，或学校及各学院发布新版撰写规范，请提交 [Issue](https://github.com/SZTU-ACM/SZTU-Thesis-Latex-Template/issues) 并附相应条文说明或最小复现示例，由维护者核实后统一修订。
- **日常使用交流**：LaTeX 环境安装与排版问题可加入深圳技术大学学位论文 LaTeX 交流 QQ 群（群号：`710337475`）：

  <img src="images/qq_group.png" alt="SZTU 学位论文 LaTeX 交流群（710337475）" width="248">

## 开源许可与版权说明

- **模板源码许可**：本仓库中的文档类代码（`SZTUthesis.cls`）、示例 `.tex` 源码、配置文件及构建脚本基于 [MIT License](LICENSE) 开源协议发布。使用者可自由使用、修改并将其用于个人毕业论文撰写，编译生成的论文文档不受任何开源传染性条款约束。
- **第三方组件与专有资源声明**：
  1. 参考文献样式文件 `gbt7714.sty` 与 `gbt7714-numerical.bst` 源自 [CTeX-org/gbt7714-bibtex-style](https://github.com/CTeX-org/gbt7714-bibtex-style)（作者 Zeping Lee），依 [LPPL-1.3c](https://www.latex-project.org/lppl.txt) 协议随附分发；
  2. 深圳技术大学校徽与校名标准字图形（`images/school_title.pdf`、`images/sztu.png`）的知识产权归深圳技术大学所有，仅限本校师生在毕业论文（设计）及相关教学科研活动中使用，不得用于商业用途或不当修改；
  3. 随附规范参考文档（`official_documents/`）及标题专用字库文件（`fonts/STZhongsong.ttf`）的权利归原权利人所有，仅用于保障本地规范核对与跨平台编译一致性，不纳入本仓库 MIT 许可协议的再授权范围。
