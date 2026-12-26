# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

LaTeX thesis template for Hebei University of Technology (HEBUT) undergraduate theses (毕业论文) and design specifications (毕业设计说明书), conforming to the 2027 official guidelines in `校方模板及说明/`.

## Build

XeLaTeX is required. VS Code LaTeX Workshop config is pre-set in `.vscode/settings.json`.

```bash
latexmk -xelatex HebutThesis_example.tex     # auto multi-pass
latexmk -C HebutThesis_example.tex           # clean auxiliary files
```

Full manual cycle for bibliography:

```bash
xelatex HebutThesis_example.tex
biber HebutThesis_example
xelatex HebutThesis_example.tex
xelatex HebutThesis_example.tex
```

## Architecture

### `hebutthesis.cls` — document class

Extends `report` (twoside, openright). Class option: `thesis` or `design` (default `design`). Controls cover title wording, header text, and 原创性声明 body text.

Key formatting encoded in the class:

| Element | Spec |
|---------|------|
| Page | A4, top=34/ bottom=25/ left=right=27mm |
| Body | 宋体 小四, 1.25× spacing, justified, 2em indent |
| Western | Times New Roman (via `\setmainfont`) |
| CJK main | `fonts/Songti_SC_Light.ttf` (upright), `fonts/Songti_SC_Bold.ttf` (bold) — via `\setCJKfamilyfont{TheSongTi}` |
| Chapter | 黑体 小二, centered, 上下各空一行 |
| Section | 黑体 三号, left, 段前段后12bp |
| Subsection | 宋体 四号 bold, left, 段前段后6bp |
| Subsubsection | 宋体 小四, left, 段前段后6bp |
| Header | 宋体 五号 centered; statement shows `2027届本科...`; from abstract onward odd pages show type name, even pages show thesis/design title |
| Footer | Times New Roman 五号 outer; Roman (i,ii,iii) in front matter, `-1-` format in body |
| References | biblatex + biber, GB/T 7714-2025 (requires TeX Live 2026+), 五号/1.25×, labels left-aligned |
| Footnotes | 宋体 小五, single spacing, circled numbers restart per page (body mark superscript) |
| Captions | 五号, `\bicaption{中文}{English}` for bilingual figure/table captions; booktabs rules 1.5pt/1pt |
| Math | Times-style math via `newtxmath` |

Page styles defined: `frontmatter` (Roman, odd pages type-name header, even pages title header, no dash), `bodymatter` (odd pages type-name header, even pages title header, `-\thepage-` footer), `plain` (front-matter style until redefined by `\bodymatterpagenumbering` to match bodymatter), `statement` (type-name header, no page number).

### Entry point: `HebutThesis_example.tex`

```
cover → statement → \frontmatterpagenumbering →
CN abstract (odd) → EN abstract (odd) → TOC (odd) →
\bodymatterpagenumbering → chap01–04 →
conclusion → bibliography → appendix → achievements → acknowledgments
```

### `document/` — content files

Formatting is in the `.cls`; `.tex` files contain only user content.

| File | Content | Uses |
|------|---------|------|
| `cover.tex` | Metadata fields + `\maketitle` | — |
| `statement.tex` | Boilerplate | `\originalstatement` |
| `abstract_cn.tex` | CN abstract text (starts on odd page) | `cnabstract`, `\cnkeywords` |
| `abstract_en.tex` | EN abstract text (starts on odd page) | `enabstract`, `\enkeywords` |
| `chap01–04.tex` | Body chapters | standard `\chapter`, `\section`, etc. |
| `conclusion.tex` | Conclusion | `\makeconclusion` |
| `bibliography.tex` | Boilerplate | `\printbibliography` |
| `achievements.tex` | Research outputs (type-specific 2027 heading) | `achievements` env, `\achievementcategory{title}` |
| `acknowledgments.tex` | Thanks | `acknowledgments` env (sets 仿宋 小四) |
| `appendix.tex` | Appendix | standard `\chapter` after `\appendix` |

### Cover metadata fields

```latex
\setyear{2027}                       \logo{figures/logo.png}
\titleone{中文标题}                   \titletwo{第二行}（\deletetitletwo{1}隐藏）
\headertitle{页眉短标题}              % 可选；缺省使用中文标题
\englishtitle{English Title}         \deleteenglishtitle{0|1}
\author{姓名}                        \studentID{学号}
\college{学院}                        \major{专业}    \classname{班级}
\supervisor{姓名（工号） 职称}         \hasExternalMentor{0|1}
\externalMentor{姓名 职称}            \hasCooperationUnit{0|1}
\cooperationUnit{合作单位}            % 无合作单位时不显示
\hebutThesisTime{二○二七年六月三日}    % 中文数字小写
```

`\reviewer` is retained as a deprecated no-op for 2026 documents; the cover no longer displays 评阅者. Cover text box width is fixed via `\coverboxwidth` (24em at 四号); the English title uses 四号 Times New Roman.

### Project fonts

| File | Role |
|------|------|
| `fonts/Songti_SC_Light.ttf` | CJK main font (upright/regular weight) |
| `fonts/Songti_SC_Bold.ttf` | CJK bold weight for `\bfseries\songti` |
| `fonts/Songti_SC_Regular.ttf` | Bundled but unused by the class |
| `fonts/Songti_SC_Black.ttf` | Bundled but unused by the class |
| `figures/logo.png` | School logo on cover (optional; `\logo{}` line can be commented out) |
