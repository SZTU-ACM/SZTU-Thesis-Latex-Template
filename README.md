<div align="center">

<img src="template/assets/sztu.png" alt="深圳技术大学校徽" width="84">

# SZTU-Thesis

**深圳技术大学学位论文与毕业设计全流程 LaTeX 模板库**

[![Engine](https://img.shields.io/badge/Engine-XeLaTeX-003F88?style=flat-square)](https://www.tug.org/xetex/) [![BibTeX](https://img.shields.io/badge/Citation-GB%2FT%207714--2015-003F88?style=flat-square)](https://github.com/CTeX-org/gbt7714-bibtex-style) [![License](https://img.shields.io/badge/License-MIT-2E6B4E?style=flat-square)](LICENSE)

[目录结构](#仓库结构与职责划分) · [全流程清单](#本科全流程文档清单) · [三步上手](#三步上手) · [编译与工具](#编译方式与工具脚本) · [配置参考](#全局配置与常用语法) · [问题反馈](#问题反馈与交流) · [许可说明](#开源许可与版权说明)

</div>

## 设计依据与适用范围

本仓库面向深圳技术大学学位论文与毕业设计全过程文档排版需求编制，顶层按培养层次划分为 [`本科/`](本科/) 与 [`研究生/`](研究生/)（预留扩展）两部分。

本科部分以教务部印发的[《深圳技术大学本科生毕业论文（设计）撰写规范及要求》](template/official_documents/本科生毕业论文（设计）撰写规范及要求.doc)及配套过程管理表格为唯一强制性版式依据；规范未作明文限定的细节按国内学术出版惯例设定。

> [!NOTE]
> 随附的[《本科论文格式范例（2026）》](template/official_documents/本科论文格式范例2026.docx)仅供感官参考，不作为排版标准。该范例中存在三级标题误用四号（规范明文为小三号）、英文摘要混用中文字体且未设加粗、页脚总页数统计错位等偏差；凡与《撰写规范》文字表述冲突处，一律以《撰写规范》条文为准。

<div align="center">
<table>
  <thead>
    <tr>
      <th align="center">毕业论文封面预览</th>
      <th align="center">毕业论文正文预览</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><a href="本科/05-毕业论文/main.pdf"><img src="template/assets/preview_thesis_cover.jpg" alt="毕业论文封面预览" width="360"></a></td>
      <td align="center"><a href="本科/05-毕业论文/main.pdf"><img src="template/assets/preview_thesis_body.jpg" alt="毕业论文正文预览" width="360"></a></td>
    </tr>
  </tbody>
</table>
<p><img src="template/assets/preview_forms_grid.jpg" alt="本科毕设全流程部分表格版式预览" width="748"></p>
<sub>点击各子目录内的 <code>main.pdf</code> 可直接查阅对应文档的完整示例成品</sub>
</div>

## 仓库结构与职责划分

仓库严格分离**用户填写文件**与**底层样式文件**。日常使用只需修改 `本科/` 目录下的公共配置文件与各阶段 `内容.tex`（或论文 `chapters/`），无需改动 `template/` 与各目录的 `main.tex`：

```text
SZTU-Thesis/
├── 本科/                         # 本科毕业设计工作区（日常仅在此目录编辑）
│   ├── 00-全局信息配置.tex       # 填写一次个人与课题信息，01–13 全部自动同步
│   ├── 01-任务书/                # 各阶段目录仅含：内容.tex（填写）+ main.tex + main.pdf
│   ├── 02-开题报告/
│   ├── 03-指导过程记录表/
│   ├── 04-中期检查表/
│   ├── 05-毕业论文/              # 含 chapters/（各章正文）、figures/、references.bib
│   ├── 06-指导教师评审表/
│   ├── 07-评阅人评审表/
│   ├── 08-答辩汇报幻灯片/
│   ├── 09-答辩记录表/
│   ├── 10-成绩考核表/
│   ├── 11-答辩修改意见表/
│   ├── 12-优秀毕业论文推荐表/
│   └── 13-档案袋封面/
├── 研究生/                       # 预留研究生学位论文与培养环节文档目录
├── template/                     # 底层文档类、表格宏包、校徽字库与规范原文（请勿修改）
└── tools/                        # 跨平台编译、清理、VS Code 初始化与 Overleaf 打包脚本
```

| 文件类别 | 所在路径 | 是否需要用户修改 |
| :--- | :--- | :---: |
| 全局课题与个人信息 | `本科/00-全局信息配置.tex` | **需要（仅填一次）** |
| 各阶段表格与幻灯片正文 | `本科/01..13-*/内容.tex` | **需要** |
| 毕业论文各章正文与文献 | `本科/05-毕业论文/chapters/*.tex`、`references.bib` | **需要** |
| 各文档编译入口 | `本科/01..13-*/main.tex` | 不建议修改 |
| 底层文档类、宏包与字库 | `template/` | 请勿修改 |
| 编译与环境配置辅助脚本 | `tools/`（提供 `.bat` 与 `.sh` 双版本） | 不建议修改 |

## 本科全流程文档清单

`本科/` 目录按秋季立项至次年春季答辩归档的实际时间顺序编号组织：

| 序号 | 目录路径 | 适用阶段 | 说明与填写要点 |
| :---: | :--- | :--- | :--- |
| `01` | [`本科/01-任务书`](本科/01-任务书/) | 课题下达 | 含封面、毕业论文须知及跨页任务表；支持选题性质与来源矢量勾选 |
| `02` | [`本科/02-开题报告`](本科/02-开题报告/) | 开题审定 | 支持多页自动断页闭合，框内可直接插入插图、三线表、公式与代码块 |
| `03` | [`本科/03-指导过程记录表`](本科/03-指导过程记录表/) | 全程指导 | 按条调用 `\AddGuidanceRecord{日期}{内容}`，超页自动续表头，支持切换《进展情况记录表》题名 |
| `04` | [`本科/04-中期检查表`](本科/04-中期检查表/) | 中期检查 | 含目录与进展详述跨页框，教师评价栏支持按序号自动勾选方框或留空打印 |
| `05` | [`本科/05-毕业论文`](本科/05-毕业论文/) | 查重与终稿 | 完整包含封面、诚信声明、目录、中英摘要、三级标题正文、GB/T 7714 文献、致谢与附录 |
| `06` | [`本科/06-指导教师评审表`](本科/06-指导教师评审表/) | 答辩前评阅 | 自动填入学院、专业、题目、学生与导师信息；评语与成绩留空时可打印空白表 |
| `07` | [`本科/07-评阅人评审表`](本科/07-评阅人评审表/) | 答辩前评阅 | 送审前保持评阅人及评语为空即可直接导出带学生表头的待评阅表 |
| `08` | [`本科/08-答辩汇报幻灯片`](本科/08-答辩汇报幻灯片/) | 答辩陈述 | 16:9 宽屏 Beamer 简报，自动同步全局题目、作者与导师信息 |
| `09` | [`本科/09-答辩记录表`](本科/09-答辩记录表/) | 答辩现场 | 答辩前注释问答条目可导出带表头空表交秘书；答辩后通过 `\AddDefenseQA` 录入问答 |
| `10` | [`本科/10-成绩考核表`](本科/10-成绩考核表/) | 成绩评定 | 答辩前可导出填好表头的空表；答辩后可填入答辩小组意见与整数总评成绩 |
| `11` | [`本科/11-答辩修改意见表`](本科/11-答辩修改意见表/) | 定稿复核 | 答辩委员会要求改题或作较大修改时填写，随终稿提交并装入档案袋 |
| `12` | [`本科/12-优秀毕业论文推荐表`](本科/12-优秀毕业论文推荐表/) | 推优申报 | 获推荐参评校级优秀本科毕业论文（设计）时填写（一式三份） |
| `13` | [`本科/13-档案袋封面`](本科/13-档案袋封面/) | 纸质装袋 | 自动填入学院、专业、姓名、学号与导师，核对 1–9 项归档材料后打印贴袋 |

## 三步上手

1. **安装编译环境**：安装 2022 年及以后版本的 [TeX Live](https://www.tug.org/texlive/)（Windows / Linux，国内可通过[清华大学镜像站](https://mirrors.tuna.tsinghua.edu.cn/CTAN/systems/texlive/Images/)下载 `texlive.iso`）或 [MacTeX](https://www.tug.org/mactex/)（macOS）。模板优先匹配 Windows 标准中易字库与 Times New Roman，缺少商业字库的 macOS / Linux 环境会自动回退至系统字库或 TeX Live 内置开源字库。
2. **填写一次全局信息**：打开 [`本科/00-全局信息配置.tex`](本科/00-全局信息配置.tex)，填入本人的题目、姓名、学号、学院、专业、班级与指导教师信息。
3. **按阶段编辑对应文档**：进入当前阶段子目录（如 `本科/02-开题报告/` 或 `本科/05-毕业论文/`），编辑其中的 `内容.tex`（毕业论文编辑 `chapters/` 与 `references.bib`），编译 `main.tex` 即得 `main.pdf`。

## 编译方式与工具脚本

[`tools/`](tools/) 目录同时提供原生 Windows 批处理脚本（`.bat`）与 macOS / Linux / Git Bash 脚本（`.sh`），所有本地生成的编辑器配置与压缩包均已列入 `.gitignore`，不会污染版本控制状态。

### Visual Studio Code（推荐桌面环境）

1. 安装扩展 **LaTeX Workshop**（`James-Yu.latex-workshop`），使用 VS Code 打开本仓库根目录。
2. 首次使用时执行一次本地配置初始化脚本（按需在本地生成 `.vscode/settings.json`，后续调整个人编辑器偏好不会产生 Git 修改冲突）：
   - **Windows（CMD / PowerShell / 双击运行）**：`.\tools\setup-vscode.bat`
   - **macOS / Linux / Git Bash**：`bash tools/setup-vscode.sh`
3. 打开任意阶段目录下的 `内容.tex` 或论文 `chapters/*.tex` 编辑保存（文件首行已声明 `%!TEX root` 指向对应 `main.tex`），按 <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>B</kbd>（macOS 为 <kbd>⌘</kbd>+<kbd>⌥</kbd>+<kbd>B</kbd>）即可单独编译当前正在撰写的文档。

### 命令行构建与清理

在仓库根目录按系统选择 `.bat`（Windows CMD / PowerShell）或 `.sh`（macOS / Linux / Git Bash）执行：

```powershell
# Windows（CMD / PowerShell 通用）
.\tools\build.bat                # 依次编译 本科/01 至 13 全部文档
.\tools\build.bat 05             # 仅编译 05-毕业论文（支持按序号或名称如「开题」筛选）
.\tools\build.bat --clean 02     # 清理中间文件后重编译 02-开题报告
.\tools\clean.bat                # 清理全仓库编译中间文件（保留已生成的 PDF）
```

```bash
# macOS / Linux / Git Bash
bash tools/build.sh            # 依次编译 本科/01 至 13 全部文档
bash tools/build.sh 05         # 仅编译 05-毕业论文（支持按序号或名称如「开题」筛选）
bash tools/build.sh --clean 02 # 清理中间文件后重编译 02-开题报告
bash tools/clean.sh            # 清理全仓库编译中间文件（保留已生成的 PDF）
```

### Overleaf 在线平台

1. 执行打包脚本生成剔除预编译示例 PDF 与参考附件后的精简源码包 `SZTU-Thesis-Overleaf.zip`：
   - **Windows**：`.\tools\pack-overleaf.bat`
   - **macOS / Linux**：`bash tools/pack-overleaf.sh`
2. 将生成的 `SZTU-Thesis-Overleaf.zip` 上传至 Overleaf 新建项目，在左侧文件树中点选当前阶段子目录的 `main.tex` 即可自动调用 `XeLaTeX` 完成编译。

## 全局配置与常用语法

[`本科/00-全局信息配置.tex`](本科/00-全局信息配置.tex) 示例：

```tex
\sztuprofile{
  title-cn         = {深圳技术大学本科毕业论文（设计）\\LaTeX 模板排版规范与示例},
  title-en         = {Typesetting Specification and Example of SZTU Undergraduate Thesis},
  author           = {郭小侠},
  student-id       = {202000000000},
  department       = {人工智能学院},
  major            = {计算机科学与技术},
  class            = {2022级计算机科学与技术1班},
  graduation-year  = {2026},
  supervisor       = {郭大侠},
  supervisor-title = {副教授},
  midterm-date     = {2026年3月18日},
  defense-date     = {2026年5月12日},
  defense-place    = {C1-415},
  date             = {2026年5月18日},
  keywords-cn      = {毕业论文；结构化排版；国家标准；文档工程},
  keywords-en      = {undergraduate thesis; structured typesetting; GB/T 7714},
}
```

### 毕业论文可选版式参数

在 `\sztuprofile{...}` 中可按所在学院经教务部备案的实施细则覆盖以下选项：

| 配置键 | 可选值（粗体为默认） | 说明 |
| :--- | :--- | :--- |
| `subtitle-cn` / `subtitle-en` | 字符串（默认为空） | 摘要页中英文副标题 |
| `cover-style` | **`default`** \| `hse` | 封面字段顺序（`hse` 为姓名、学号、专业、学院顺序） |
| `cover-fields` | 逗号分隔字段列表 | 自定义封面字段序列或增补 `sub-supervisor`（副指导教师） |
| `bib-heading` | **`bracket`** \| `section` | `bracket` 为小四楷体顶格`【参考文献】`；`section` 为小二黑体居中`参考文献` |
| `page-style` | **`total`** \| `page` \| `plain` | 正文页码：`第 X 页，共 Y 页` / `第 X 页` / `X` |
| `chapter-break` | **`true`** \| `false` | 正文各章（`\section`）是否另起新页 |
| `color-links` | **`false`** \| `true` | `false` 全黑链接（打印与归档提交）；`true` 彩色链接（电子审阅） |
| `blind-review` | **`false`** \| `true` | 盲审匿名模式，自动隐去封面姓名、学号与指导教师 |
| `thesis-margin` / `form-margin` | 长度值（默认论文 `31.7mm` / 表格 `25mm`） | 按需覆盖毕业论文或过程管理表格的左右页边距 |

### 常见排版提示

- **超长题名与单位自适应**：封面题名若需指定断行位置，可在 `title-cn` 中插入 `\\`，页眉、诚信声明及各过程表格会自动将其合为单行；超长题名、学院或姓名会自动折行或等高微缩，不会溢出框线。
- **过程表格内插图与插表**：在 `01-任务书`、`02-开题报告`、`04-中期检查表` 的正文环境内，可直接使用与毕业论文相同的 `\begin{figure}...\end{figure}`、`\begin{table}...\end{table}`（推荐 `tabularx` 配合 `booktabs` 三线表）及 `\begin{lstlisting}...\end{lstlisting}` 环境，多页内容会自动分页并闭合表格上下边框。
- **英文文献专有名词保护**：在 `references.bib` 中录入英文题名时，专有名词缩写（如 `{LaTeX}`、`{FPGA}`、`{IEEE}`、`{PID}`）请用花括号包裹，防止按国家标准句首大写规则转换时变为小写。

## 问题反馈与交流

本仓库**仅接受 [Issue](https://github.com/SZTU-ACM/SZTU-Thesis/issues)，不接受 Pull Request**。

- **缺陷报告与规范更新**：如发现版式偏差、编译异常，或学校及各学院发布新版撰写规范与表格样式，请提交 [Issue](https://github.com/SZTU-ACM/SZTU-Thesis/issues) 并附相应条文说明或最小复现示例，由维护者核实后统一修订。
- **日常使用交流**：LaTeX 环境安装与排版问题可加入深圳技术大学学位论文 LaTeX 交流 QQ 群（群号：`710337475`）：

  <img src="template/assets/qq_group.png" alt="SZTU 学位论文 LaTeX 交流群（710337475）" width="248">

## 开源许可与版权说明

- **模板源码许可**：本仓库文档类与样式代码（`template/*.cls`、`template/*.sty`）、各阶段 `.tex` 模板及构建脚本基于 [MIT License](LICENSE) 发布。使用者可自由使用、修改并用于个人学位论文与毕业设计文档撰写，编译生成的文档不受开源传染性条款约束。
- **第三方组件与专有资源声明**：
  1. `template/gbt7714.sty` 与 `template/gbt7714-numerical.bst` 源自 [CTeX-org/gbt7714-bibtex-style](https://github.com/CTeX-org/gbt7714-bibtex-style)（作者 Zeping Lee），依 [LPPL-1.3c](https://www.latex-project.org/lppl.txt) 协议随附分发；
  2. 深圳技术大学校徽与校名标准字图形（`template/assets/school_title.pdf`、`template/assets/sztu.png`）知识产权归深圳技术大学所有，仅限本校师生在教学科研与学位论文相关活动中使用；
  3. 随附规范参考文档（`template/official_documents/`）及标题字库（`template/fonts/STZhongsong.ttf`）权利归原权利人所有，仅用于保障本地规范核对与跨平台编译一致性，不纳入 MIT 许可协议再授权范围。
