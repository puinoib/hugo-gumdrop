# Gumdrop — 产品规划

> 本文是产品决策记录，不是功能清单。每条决策都写明「为什么」，以及「为什么不」。

## 1. 定位

**Gumdrop 是「写作者的个人博客主题」，不是通用主题。**

竞品不是 PaperMod，是「一个想要这个观感的人，找不到别的东西」。因此：

- **护城河是品味与克制，不是功能数量。** 版本号涨得慢一点没关系，材料做错一点就完了。
- **成功标准**：想换这个皮肤的人，两分钟内装好，然后一次都没撞到墙。
- **失败模式**：变成「圆角 PaperMod」。每一个新功能都要能通过一道追问——**它让窗口隐喻更强，还是更弱？**

## 2. 竞品面（PaperMod 作为功能基线）

PaperMod 有而我们没有的：`_markup/render-image`、i18n（40+ 语言）、OpenGraph / Twitter Card / Schema.org、
多作者、封面图、面包屑、相关文章、归档页、分享按钮、搜索、暗色模式、`robots.txt` / `rss.xml` / `llms.txt` 模板、
`extend_head` / `extend_footer` 扩展点、短代码（figure / collapse / video…）。

**我们不追平。** 我们要追平的是「一个主题不做到就会被认为业余」的那一层，然后在观感上赢。

## 3. 分层决策

### Tier 0 — 不可协商（缺一条就是业余）

| # | 缺口 | 为什么不能忍 |
|---|---|---|
| 1 | 无图片渲染钩子 | Markdown 图片撑破 68ch 栏宽，无 `loading=lazy`，无宽高（CLS），无图注，无 srcset。一个阅读主题在图片上崩掉就是崩掉。 |
| 2 | 无链接渲染钩子 | 外链没有 `rel="noopener"`，没有外链标记，没有样式。 |
| 3 | 无 i18n | 12 处硬编码英文 + 5 处硬编码 aria-label。挡掉所有非英语博客，是最大的受众限制。 |
| 4 | 无 `og:image` | 分享到 X / 飞书 / Slack 只有一行灰字。这是分享能力上最大的洞。 |
| 5 | 无 JSON-LD | 没有 Article / BlogPosting 结构化数据，永远进不了富结果。 |
| 6 | 无 figure 短代码 | `reading.css` 里写了 `figure` / `figcaption` 样式，但 Hugo 内置 figure 不吐主题的 class——那是死 CSS。 |
| 7 | 无标题锚点 | 长文无法深链到小节。纯 HTML/CSS 就能做。 |

### Tier 1 — 让它「优秀」而不只是「正确」

| # | 功能 | 产品理由 |
|---|---|---|
| 8 | **Graphite 外观** | Aqua 真实存在的备用外观叫 *Graphite*（系统偏好设置 → 外观）：同一套 UI，蓝色配件去饱和成灰。品牌正统、成本极低（换 token）、并且在不违反「无暗色模式」誓言的前提下给了第二种观感。**这是本主题的招牌定制项。** |
| 9 | **归档页** | 无 JS 前提下对「搜索」的诚实回答。按年份分组的一列行，正是人们说「搜索」时真正想要的东西。 |
| 10 | **相关文章** | Hugo 原生 `site.RegularPages.Related`。把读者留在窗口里。 |
| 11 | **面包屑** | 有多section 的站点的兜底导航。 |
| 12 | **语言切换 + hreflang** | 是 #3 的配套。有 i18n 没切换器 = 做一半。 |
| 13 | **打印样式** | 一个以排版为卖点的主题，打印出来像一份备忘录，是真实的愉悦感，约 40 行 CSS。 |
| 14 | **`extend_head` / `extend_footer` 钩子** | 每个主题用户都需要、每个主题作者都忘掉的东西：一个加自己的统计/字体/脚本而不 fork 的位置。**这一条恰好也化解了我们拒绝 JS 的立场**——要脚本的人有地方放。 |

### Tier 2 — 明确拒绝（并写进 README 的理由）

| 拒绝 | 理由 |
|---|---|
| 搜索（Fuse.js / Pagefind） | 要 JS。用归档页替代，并把这个取舍写清楚，而不是假装没这回事。 |
| 暗色模式 | 这个 Aqua 里没有暗色模式。答案是 Graphite，不是 dark。 |
| 评论、统计 | 第三方组件，要 JS。走 extend 钩子，主题不挡路。 |
| webfont | 系统字体栈就是全部产品逻辑。 |
| 列表里的封面图 | 列表要可扫读，封面会破坏行隐喻。**但** front matter 里的封面图仍然支持——那是元数据（og:image），不是版面。 |

## 4. 执行：文件所有权矩阵

按**文件**切分，不按主题切分，保证并行无冲突。

| 子任务 | 独占写入 | 内容 |
|---|---|---|
| **A 内容渲染** | `layouts/_markup/render-image.html`、`render-link.html`、`render-heading.html`（新建）<br>`layouts/_shortcodes/figure.html`（新建）<br>`assets/css/reading.css`（仅追加） | Markdown 管线：图片、外链、标题锚点、figure |
| **B 元数据** | `layouts/_partials/opengraph.html`、`schema.html`、`hreflang.html`（新建）<br>`layouts/_partials/head.html` | OG / JSON-LD / Twitter Card / hreflang / og:image |
| **C 本地化** | `i18n/*.yaml`（新建）<br>`layouts/baseof.html`、`404.html`、`section.html`、`term.html`、`taxonomy.html`、`home.html`<br>`_partials/`：`pagination`、`toc`、`traffic-lights`、`site-header`、`footer`、`post-row` | 12 处文案 + 5 处 aria-label 全部走 `i18n` |
| **D 外观** | `assets/css/tokens.css`、`assets/css/chrome.css` | Graphite：蓝色渐变 stop 抽成 token，再加一组覆盖 |
| **E 页面** | `layouts/archive.html`（新建）<br>`_partials/related.html`、`breadcrumbs.html`（新建）<br>`layouts/page.html` | 归档、相关文章、面包屑 |
| **我（负责人）** | `i18n/en.yaml`（契约）、集成、验收 | 定义接口，最后合流验收 |

## 5. 接口契约（由负责人预先定死，子任务不得各自发明）

### 5.1 i18n 键
唯一事实来源是 `i18n/en.yaml`。子任务只能引用其中已有的键，不得自行新增或改名；
确需新增时必须在交付说明里提出，由负责人统一加入。

### 5.2 外观属性
`baseof.html` 的 `<html>` 必须携带：

```html
data-appearance="{{ site.Params.appearance | default "aqua" }}"
```

`tokens.css` 在 `[data-appearance="graphite"]` 下覆盖强调色一组 token；
`aqua` 是默认值，什么都不用写。**没有运行时切换开关**——那是站点所有者的选择，
不是访客的开关，所以不需要 JS。

### 5.3 部分模板签名
- `figure.html` 短代码参数：`src`、`alt`、`caption`、`class`、`link`、`width`、`height`
- `related.html`：传入 page，读 `site.Config.Services.Related`
- `breadcrumbs.html`：传入 page，只在层级 > 1 时渲染

## 6. 验收门（合并前必须全绿）

1. `cd exampleSite && hugo -d /tmp/build-<name> --quiet` 零错误零警告
2. 裸站可跑：`hugo new site` + theme，无 params 无 content 不崩
3. 每处新增文案都在 `i18n/en.yaml` 里有键
4. 无 JS、无 webfont、无对外请求（新增的只有 `<meta>` 与 `<link rel=alternate>`）
5. 新 CSS 只用 `--gd-*` token，不出现字面颜色（渐变 stop 例外，须登记在 tokens.css）

---

# 第 2 轮：更致敬原版

## 一手资料（可直接引用的 Apple 原文）

2002 年 Apple 的 Aqua 页面（web.archive.org 快照）三句话，是本轮全部设计判断的依据：

1. 「Title bars of windows are no longer platinum gray, but a subtle blending of
   translucent stripes.」——标题栏是条纹的。
2. 「Instead of a border around a window, a drop shadow adds depth to your
   perception. This shadow grows larger for the window in the foreground, adding
   a visual cue to how many windows you have open.」——阴影表达层级，且随前台变化。
3. 「The focus of the user interface gains a hazy glow, instead of harsh lines.」
   ——焦点是朦胧光晕，不是硬线。

同期 HIG 与设计史资料补充：标题栏 22px；滚动条 15px 槽宽、凝胶滑块、箭头同置一端；
普通按钮白、默认按钮蓝（Graphite 下为石墨）；**默认按钮会脉动**。

## 由这些事实推翻的三处现况

| 现况 | Apple 的实际情况 | 结论 |
|---|---|---|
| 标题栏是纯玻璃渐变，无条纹 | 标题栏是半透明条纹 | 必须加条纹 |
| 默认按钮静态 | 默认按钮脉动 | 必须加脉动 |
| 焦点是硬描边 + 光晕 | 朦胧光晕而非硬线 | 必须软化，但不许牺牲 3:1 |

## 对第 1 轮「无条纹」论证的修正

第 1 轮的 README 论证说「Apple 指引是列表和滚动文字区为白底」，据此得出「不要条纹」。
推理错了一步：Apple 说的是**文字区**不是条纹的，没说**窗口镶边**不是条纹的。真实 Aqua 是
「条纹镶边 + 白色内容槽」。而 WWDC 2001 讲稿说得更直白：「Mac OS X 的窗口、对话框、
调色板、工具窗口，所有窗口类型都有细条纹背景」。

所以正确结论是：**条纹在镶边上，白底在阅读面上，任何句子都不落在纹理上**。
这比「有条纹底」更接近原版，也比「完全没条纹」更接近原版。

## 本轮范围

- **F 材质保真**：标题栏条纹、默认按钮脉动、朦胧焦点光晕、窗口阴影分层、Aqua 滚动条、
  选区色。全部 token 化，Graphite 必须同步覆盖，reduced-motion 必须真的掐掉脉动。
- **G 散文完整性**：`alert` 短代码（Apple 的三级 alert：note/caution/stop，
  蓝/黄/红图标），宽表格溢出，脚注样式。
- **H 有用性**：系列文章导航（part N of M）、作者、更新日期。

## 接口契约（本轮预先定死，子任务不得各自发明）

i18n 已冻结为 32 键，三语言一致。本轮新增键：`series`、`part_of`、`updated`、
`alert_label`、`alert_note`、`alert_caution`、`alert_stop`。

`alert` 短代码的级别名用 Apple 原文 note / caution / stop，不用 info / warn / error——
后者描述的是技术严重度，前者描述的是读者接下来该做什么。

## 第 2 轮验收记录（负责人实测，非子任务自述）

G 交付后我独立复核：

- `/tmp/build-G` 快照：30 页，HTML5 结构错误 0。
- alert 三级渲染正确，`level="typo"` 静默回退为 note（不 warnf——因为 `--panicOnWarning`
  会把警告变成构建失败，主题不该拿自己的词汇表惩罚作者）。
- `role="alert"` 出现 0 次（正确：那是 live region，用于动态内容）。
- `<img>`/`<svg>` 出现 0 次：图标是纯 CSS。
- i18n 键名泄漏 0 次。

**宽表格的行为，我用 Chrome CDP 直接量了 DOM**，因为这是本轮唯一「说量过了」的断言：

```
tableDisplay    block
overflowX       auto
tableWidth      605   boxWidth 605
scrollWidth     784   clientWidth 605   overflowing true
breaksRight     false        ← 关键：没有顶出正文栏右边缘
thMinInline     112px  (= 7rem, 生效)
cols            7
```

与 G 自述的数字逐个吻合。它发现的根因值得记下来：原 `overflow-x: auto` 是**死代码**，
因为 `display:block` 且 `width:auto` 的表格会 shrink-to-fit，永远不溢出；真正让溢出
成立的是 `th/td` 上的 `min-inline-size`，它把 min-content 抬到超过容器宽。

## 一个决定：删掉 alert_label

契约里 `alert_label` 没有模板应答。删，而不是硬找个地方用它。理由是第一轮自己立的规矩：
契约即接口，留一个「以防万一」的键就是漂移。G 用 `aria-labelledby` 指向可见标题，
`<section>` 被自己的可见文字命名，读屏念「Caution, region」，语义已经正确，不需要再叠隐藏前缀。

代价：三语言从 32 键降为 31 键。收益：`comm -23`（用了但没有）为空，契约零缺口。

## 工具环境的一处故障（与本项目无关）

`agent-browser` 在这台机器上不可用：node 链接 `libsimdjson.33.dylib`，Homebrew 已升到
`.34`，是悬空符号链接。绕过方式是直接用本机 Chrome 的 CDP 求值。若后续要长期做视觉验收，
这个需要修（`brew reinstall node`），否则每次都得手写 CDP 客户端。

## 独立核查：RSS 与渲染钩子的交汇（本轮新增发现）

渲染钩子会改写图片和链接，feed 是另一套输出路径，两者交汇处是典型失效点。实测结论：

**RSS 没有断链问题，但原因是 Hugo 兜住了，不是我们做对了。** 页面里是
`src="/avatar-512.png"`（相对），feed 的 description 里被自动绝对化成
`https://example.org/avatar-512.png`。Hugo 的 RSS 输出会绝对化 summary 里的 URL。
这一点值得记下来：如果将来我们把 `.Summary` 换成 `.Content` 或自定义 feed 模板，
这个兜底就会消失，届时必须自己读 `absURL`。

## 发现一个隐藏依赖：图注依赖站点配置

同一段 Markdown（图片独占一段，带 title）：

| 站点是否设置 `wrapStandAloneImageWithinParagraph = false` | 输出 | 合法性 |
|---|---|---|
| 配了 | `<figure>` + `<figcaption>`（真图注） | 合法 |
| 没配 | `<p><img title="...">`（图注退化为 tooltip） | 合法，但降级 |

原因：没配时 Goldmark 把图片包进 `<p>`，钩子的 `.IsBlock` 为 false，于是走行内分支。
两年前那轮的修复引入了一个**主题无法自己满足的前提**——Hugo 不合并主题 config 里的
`[markup.goldmark.parser]`。

判断：**接受这个降级，但必须写进 README**，因为用户会照着文档写却拿不到图注，而
README 现在只说了「推荐设置」，没说「不设会少什么」。这是文档缺陷，不是代码缺陷。

## 第 2 轮验收记录：F（材质保真）

F 自述的每一条我都独立复核过，含它最容易糊弄的两处。

**静态层**：编译产物里 `repeating-linear-gradient(to bottom,rgba(24,36,54,.065)…)` 在标题栏；
关键帧 `@keyframes gd-pulse{0%,100%{opacity:.28}50%{opacity:.62}}` —— **只动 opacity**，
没有任何 layout 或 paint 属性；`--gd-selection` 两套值（`#b5d5ff` / `#cdd0d4`）。

**reduced-motion，我真的模拟了媒体特性去测**，不是读 CSS 推断：

```
rm: true          ← Emulation.setEmulatedMedia 生效
dur: 0.001s       ← 被守卫压到 1ms
iter: 1
o1 = o2 = 0.45, frozen   ← 700ms 后不透明度没动
```

关键点：静止值恰好是它声明的 resting 0.45，停在该停的地方，不是随机帧。守卫靠 `*::after`
匹配到伪元素且 `!important` 压过简写——这条链成立。

**对比度**，我独立复算，与它给的表逐位吻合：

| 对 | Aqua | Graphite | 门槛 |
|---|---|---|---|
| 选中文字 ink on selection | 10.48 | 10.21 | 4.5 |
| 焦点环 on body | 3.88 | 3.88 | 3.0 |
| 焦点环 on ground | 3.39 | 3.39 | 3.0 |
| 白字 on 默认按钮填充 | 5.54 | 5.53 | 4.5 |

**唯一一处有回归风险的改动**：为让光晕外溢而移除了 `.gd-btn` 的 `overflow:hidden`。
我用几何量验过，不用看图：`::after` inset `-1px`，阴影 `0 0 12px 3px` 最远 15px，
按钮 x=43 / 宽 110，所在窗口 x=20 / 宽 701 → `btnInsideWindow: true`，光晕碰不到边界。
gloss 半径 12px 对按钮 13px，正好差 1px 贴合内曲线——这就是它说的修正。

**一个只有读模板才会发现的事实**：`.gd-btn--primary` 在 DOM 里根本不存在。
`gel-button.html` 对默认变体不输出任何修饰类（"Only non-default modifiers are emitted"），
所以生效选择器是 `:not(.gd-btn--secondary)`。F 发现了这点并把两个选择器都写上并注明原因。
这是本轮最容易被写错、且写错了不会报错而只是「脉动不出现」的地方。

## F 留给负责人的一个判断

首页的 intro 窗口被定为前景（更深的阴影），「Recent Posts」列表是次级——因为它确实是
页面上第二个窗口。这符合 Apple 的「阴影表达层级」，但在首页语境下，列表才是读者真正要
看的东西。要改需要模板层给一个 class（F 的范围之外）。

**决定：维持现状。** 理由是把「第一个窗口是前景」当作硬规则更好解释，也更好预测；
为了首页一种情形引入一个只影响阴影深浅的 class，会让这条规则变成特例的集合。
如果将来有人抱怨首页列表「看起来不重要」，那说明阴影差异过大，该调的是差值而不是规则。

## 为填 demosite 而发现的两个真 bug（子路径部署）

要填 `demosite` 就得真部署，而 GitHub Project Pages 部署在 `/repo/` 子路径下。
一验就露出两处**我第一轮写的代码**里的缺陷：

**1. `relURL` 不吃带前导斜杠的路径。** 渲染钩子对 static 文件回退到作者原样写下的
`/avatar.png`。直觉上 `relURL "/avatar.png"` 应该加上 base path，实测不是：

```
$d | relURL            → /avatar.png              ← 子路径丢了
$d | strings.TrimPrefix "/" | relURL → /sub/avatar.png   ← 正确
```

`relURL` 把以 `/` 开头的路径当作「已经是根路径」直接返回。先去掉斜杠才让它变成相对路径，
从而应用 base path。根部署下两种写法等价，所以本地一直看不出问题。

**2. `figure` 短代码漏了同一条规则。** 我只修了 `render-image.html` 就以为完事，
重新扫输出才发现短代码产出的 `href=/avatar-512.png` 和 `src=/avatar-256.png` 仍是裸路径。

这是本轮的一个教训，值得单独记：**修了一个入口不等于修好了这一类**。同一个语义
（static 路径要经 base path）有两个出口，我检查了其中一个就宣布完成。以后凡涉及
「输出 URL」的改动，必须把所有产出 URL 的模板一起扫一遍。

现在的状态：子路径部署下残留裸路径 0 处，根部署无回归，远程 URL 不受影响
（绝对 URL 在上游就被跳过，不会进这个分支）。

---

# 第 3 轮：真实浏览器性能 QA

前两轮的验收全部是结构性的（HTML5 解析、对比度算式、窗中窗计数）。这一轮第一次
在真实 Chrome 里量感知层面的东西，用的是 CDP 采集 `layout-shift` 与 `largest-contentful-paint`。

## 量到的数字

| 页面 | CLS | LCP | 请求数 |
|---|---|---|---|
| `exampleSite` 文章页（3 张图，含 1 张有尺寸） | 0.0179 | 96ms | 4 |
| 8 张 **static** 图片的一页 | **0.3555** | 52ms | 3 |
| 8 张 **assets/** 图片的同一页 | **0** | 52ms | 3 |

LCP 都在 100ms 内、请求数个位数——「零 JS、零 webfont」的承诺是真的，这部分没问题。

## 缺陷：static 图片必然产生 CLS

```
static/a.png  → <img src="/a.png" alt="Picture 0" loading="lazy" decoding="async">
assets/a.png  → <img src="/a.png" alt="Picture 0" width="900" height="600" loading="lazy" …>
```

同一张图、同一段 Markdown、同一个主题，唯一变量是文件放在哪。渲染钩子只能从
`resources.Get` / page bundle 读到固有尺寸；static 文件不是 Hugo 资源，读不到。
没有 `width`/`height`，浏览器按 0 高先排版，图到了再撑开，下面的文字被推下去。

0.3555 落在 Google 的「需要改进」区间（良好 < 0.1），且随图片数量叠加。

## 我验证过但**行不通**的两条路

1. **CSS 占位**：给 `.gd-prose img:not([width])` 加 `aspect-ratio: 3/2`，
   实测 0.3555 → **0.3548**，几乎无改善。猜比例猜对了也没用，因为
   `height: auto` 下固有尺寸仍会覆盖，位移发生的是「容器高度重排」而不是「无占位」。
2. **钩子里读 static 文件**：`fileExists "static/a.png"` → true，`os.ReadFile` 能拿到
   145335 字节。但要把 PNG/JPEG/GIF 的文件头解析成宽高，必须在 Go 模板里手写格式解析，
   既荒唐又会拖慢每张图每次构建。放弃。

## 决定：不改代码，改默认做法并写进文档

`assets/` 与 page bundle 效果一样好、成本为零，而主题没有办法替用户搬文件。
所以正确的动作是让用户第一次就知道该放哪，而不是让他们在 CLS 面板里自己发现。

`figure` 短代码已经支持显式 `width`/`height`，这是 static 场景的逃生口。

这一条不是「功能缺失」，是**主题的图片策略没有被写出来**。第 2 轮我补了
`wrapStandAloneImageWithinParagraph` 的说明（图注会退化），这一轮要补的是尺寸与 CLS
的关系（图片会推挤文字），两者其实是同一件事的两个后果。
