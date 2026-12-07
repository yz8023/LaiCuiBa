# Changelog

All notable changes to LaiCuiBa are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/); GitHub releases read
the section whose heading matches the pushed tag.

Entries are user-facing: write them in Chinese and describe what changes for
the user, without implementation details (file names, libraries, build flags,
endpoints). The English category headings are translated to Chinese when the
release body is published.

## [Unreleased]

## [0.4.4] - 2026-12-07

### 新增
- 内容较长的页面现在可以按 PageUp / PageDown 一次翻一屏，不用鼠标滚轮；搜索框等输入框里按翻页键仍是输入框自己的行为。
- 电脑端内容超出窗口时，滚动或把鼠标移到右侧边缘会出现一条较宽、浅色的滚动条，停手后自动隐去，也可以拖动定位；手机端仍不显示滚动条。

### 修复
- 修复搜索结果页平台列表里出现「某平台 0」的问题：没有搜到结果的平台不再显示，列表里只留下真正有内容的平台。
- 修复手机或电视接外接键盘按老板键时的异常：现在只暂停播放，不会再去调用电脑上才有的窗口操作。
- 首页打开站点分类后，如果平台没有回应，提示改成和首页其他提示一致的浅灰卡片，并可以直接点「重试」；平台没有分类时不再给无效的重试按钮。
- 修复搜索时误报「缺少猫源运行时」的问题：当前选中的是 IPTV 直播源时，会明确告诉你直播频道不支持按片名搜索、请切换到影视资源；只有确实缺少运行组件或资源没有可搜索的平台时，才给出对应提示。右下角「搜索哪些资源」里也不再列出直播频道；如果只加了直播源，会提示先添加影视资源。
- 修复进入搜索页再返回后快捷键失效的问题：现在按 Ctrl + K 仍能再次打开搜索，按 PageUp / PageDown 也能继续翻页。

### 调整
- 播放页双击画面现在全平台一致：小窗播放时双击还原，普通播放时双击切换全屏；此前手机上双击画面没有反应。音量仍然可以用画面滚动、底栏滑杆、方向键或手机上下滑动来调。
- 电视遥控器的确认键现在可以播放/暂停；播放页按 Esc 会先收起当前面板，再按一次退出播放。

## [0.4.3] - 2026-12-06

### 新增
- 详情页标题旁新增 TMDB 按钮，点开「手动刮削」可以按片名真实搜索影视资料，选好后海报、简介和年份会用到这部作品上，分集和播放线路保持不变；不想用时可以一键清除关联，恢复原来的资料。

### 修复
- 修复搜索结果页顶部平台列表默认折成两行的问题：现在始终只显示一行，根据窗口宽度自动决定放得下几个平台，其余收进「还有 N 个站点」，点右侧箭头再展开全部。
- 修复电脑播放窗口没最大化时拖不动的问题：现在按住画面或顶部标题就能移动窗口，不会再用拖动去误调快进、音量或亮度。手机上原来的滑动调音量/亮度、长按快进照旧。
- 修复看完一集返回详情页后，「继续」还停在旧集数的问题：现在直接显示刚看过的那一集，不用先回首页重新进入。从海报、搜索结果进详情页也会自动接着上次看的地方。

### 调整
- 手机端设置只保留手机上用得上的项目：侧边栏背景、电脑快捷键、系统代理、原生窗口直出等桌面专属项不再显示；平台列表布局在手机上固定为顶部横排。

## [0.4.2] - 2026-12-05

### 修复
- 修复在搜索框按回车会跳回首页、导致搜索没法正常使用的问题；现在回车只提交搜索。
- 修复搜索页顶部的田字按钮又打开「搜索哪些资源」的问题；它现在只在海报宫格和列表之间切换，选资源仍由右下角圆形按钮负责。

### 调整
- 平台筛选按窗口宽度自动换行：电脑上一行能放几个就放几个，手机上自动折成多行，不再横向滚动只露出一两个。

## [0.4.1] - 2026-12-05

### 新增
- 详情页的追更入口补齐：可以打开追更日历看本季更新，也能在播放资源旁切换追更平台；日历里的红点和登录状态都来自本机真实记录。
- 备份导出可以自己选择保存位置，完成后会显示完整文件路径，不用再去默认目录里找。

### 调整
- 全站弹框统一成同一套白色圆角样式：标题、右上角关闭位置、选项行、输入框和底部按钮都按最新版对齐，覆盖添加与编辑资源、收藏、评论、追更登录、字幕网站、翻译设置、组件仓库、备份、投屏和版本更新等入口。
- 所有主要按钮统一成同样的紫色整条按钮，高度、圆角和文字粗细一致；输入行统一为浅灰底圆角，带清除按钮时位置也一致。
- 编辑资源的「源图标」和新建页面的「页面图标」现在共用同一个选择器，图标包、从相册选择、从文件选择三条路径表现一致。
- 添加资源打开的各个表单（服务器、影视源、直播频道、批量导入分组）输入框高度、按钮样式和说明文字位置都按最新版统一。
- 资源菜单和分组菜单里重复的入口收起：换图标、分组、重命名分组和删除分组统一留在编辑资源里。
- 首页分类筛选改成横幅下方的内联筛选行，选中分类后直接在首页展开片单，不再跳到独立页面。
- 资源多选后的操作栏固定在窗口底部，列表长短变化时位置不变。
- 界面里统一用「平台」指代资源站点，不再混用「站点」。
- 收藏夹可以拖动排序，并显示每个夹子里真实的收藏数量。
- 资源删除确认改成统一的问句弹框，单个删除和批量删除都只移除本机配置，不影响服务器上的内容。
- 导出资源改成标准选择弹框，可保存资源包或复制地址。

### 修复
- 修复版本更新说明很长时从弹框底部溢出、出现彩色条纹的问题。
- 修复部分弹框右上角关闭钮位置不统一，以及工具栏按钮把关闭钮挤到中间的问题。
- 修复首页有分类但没有片单时显示多余提示块的问题，现在按最新版保持安静的空态。

## [0.4.0] - 2026-12-04

### 新增
- 界面语言现在可以切换，外观里的「语言」直接提供原版七种界面文字；资料语言单独放到账号管理，只影响片名、简介和分集名的语言。
- 短剧追更不用登录也能用：记录原资源里的剧集进度，启动时检查一次更新，有变化会亮红点并提示新季或新增集数；进入追剧页后自动标记已读。
- 短剧播放到接近结尾时会自动预载下一集，预载失败会按原版提示自动重试，不是短剧或文件过大时也会明确说明。
- 每次播放都会在本机留下一份日志，最多保留二十份；日志里的播放地址只留站点主干，不会保存访问密钥，设置里可以逐份导出或一次打包导出。
- 短剧追更现在会随备份一起保存和恢复，换设备或还原数据后不会丢掉追更记录；旧备份里没有这项数据时会保留现有的追更。
- 片名和集名可以自动整理：去掉遮挡符号和画质标记，认出「第一季第十二集」「第12集」这类写法；没有集数时按列表顺序编号，也能选用自己填写的智能整理服务。
- 可以用自己导入的字体，并在字体页实时预览字号；导入前会检查文件格式和大小，字体只在当前设备使用。
- 播放异常退出后，这部片子下次会自动改用兼容解码；可以在设置里查看和清除这些记录，重新尝试原来的解码方式。
- 组件仓库支持导入加密组件链接或本地文件，能解开的会自动加入仓库，失败时保留原来的提示且不留下半截数据。

### 调整
- 设置里的绝大多数页面按最新版重排：外观、字体、首页与导航、组件、搜索与输入、播放、弹幕来源、内核设置、账号管理、推送识别、第三方插件、数据与存储、徽章包和用户协议都已对齐，选项弹框也统一成同一套白色圆角样式。
- 详情页选集移除「切换为剧照卡片」入口，保持原版的文字卡片，不再因为配置了资料服务就改成图片卡片。
- 左侧菜单把「历史」「收藏」合并成「我的」，页头用历史、收藏、追剧三个标签切换；历史网格卡片改成固定窄卡，新建收藏夹也换成统一弹框。
- 播放设置按三组重排，广告过滤、解码方式、按钮样式、长按倍速、字幕优先级和预载时长都写进真实设置；去掉了两个没有实现的占位入口和重复的弹幕开关。
- 搜索与输入的三项改成原版单选弹框；聚合搜索按 Emby 和 TVBox 两类分别扩展站点，旧设置会自动迁移，不会改变已装资源。
- 外观页的模式、强调色和电视模式改成弹框；新增轮椅加载动画和自适应颜色两个真实开关，字号改成带实时预览的滑杆。
- 组件页改成三组结构，新建页面进入独立子页，图标和视图配置按原版分步选择；视图调整里的排序、标题、年份和卡片大小都会真正生效。
- 数据与存储的备份与恢复可以按分类和条目勾选，备份大小按真实内容统计；备份、下载和图标包都进入独立子页，危险操作统一用确认弹框。
- 账号管理改成两组八项，TMDB、服务代理、字幕网站走子页，其余账号走弹框；登录凭据只保存在本机，不会随备份导出。
- 推送识别改成链接输入页，可以读取剪贴板并用系统浏览器打开链接；解析来源和自动识别的选择只保存在本机，不会声称在后台监听。
- 关于页移除了两个没有实际服务的通知入口，用户协议补成完整页面，最后更新时间标为 2026 年 12 月 4 日。
- 4K、HDR、杜比等规格徽章改成原版图片样式，加载不到图片时回退成原来的文字徽章；内置徽章子页也同步显示，关闭的徽章不再出现在效果预览里。
- 内置图标包现在直接显示在「源图标包」首位，写明名称和图标数量，不会被误认为空列表。
- 安装文件不再打包只用于离线对照的示例海报，安装体积更小，界面只显示真实数据。

### 修复
- 修复视频画面跑到一个独立窗口里播放、不在应用画面内显示的问题。
- 修复「上次异常退出已改用兼容硬解」的提示每次进播放页都重复出现的问题，现在只在刚恢复那一次提示。
- 修复切换界面语言时会短暂闪一下中文的问题，现在整页一次性换成新语言。
- 修复开启插播广告过滤后，源站临时响应异常会导致这一集打不开的问题，现在会退回原始地址继续播放。
- 播放失败开关的文案改成「自动换线路」，不再承诺尚未实现的「自动到其它平台找同一部」。
- 修复播放缓冲时长设置没有真正写进播放器，导致换源后这一集打不开的问题。
- 修复进入播放页时偶尔一进来就报错、画面还没开始加载的问题。
- 修复进入任意设置子页后点侧栏「设置」只换标题、内容仍停在子页的问题。
- 修复外观语言弹框选项组两端出现灰色三角和圆角阴影的问题。
- 修复关闭插播广告过滤后仍然继续过滤、把原始地址交给播放器的问题。
- 修复自定义页面点「下一步」时可能红屏的问题，以及视图占位图不区分横版和竖版的问题。

## [0.3.0] - 2026-12-03

### 新增
- 新增追更：登录 Trakt 或 Bangumi 账号后，可以在追剧日历里看到关注作品的更新，也能把作品加入或移出追看列表；账号凭据只保存在本机，不会随备份导出。
- 编辑资源时新增「导出 / 分享这个源」，可以把资源保存成资源包发给别人，对方导入后就能直接添加；我们使用自己的格式，同时兼容原来的资源包文件。
- 本地脚本源出错时可以用 AI 修复：AI 会自己定位问题并给出修改，确认后才应用，应用前会自动备份，随时可以恢复。
- 播放页顶栏新增「AI 播放诊断」，会结合当前播放状态和遇到的问题给出结论与能马上尝试的建议；播放地址里的密钥不会发给 AI。
- 自定义页面可以开启顶部轮播图，数据源可选组件仓库、资源分类或影视片单；没有真实数据时不会显示假内容。
- 详情页选集可以切换成剧照卡片，只有取到真实剧照时才会启用，否则保留文字卡片并说明原因。
- 恢复内置组件库，设置里的组件仓库可以直接添加豆瓣、TMDB、Bangumi、蜜柑计划等内置组件，不需要再自己找组件脚本。

### 调整
- 影视简介里的加粗、代码和链接现在会按格式显示，不再是一整段纯文本。

### 修复
- 修复部分片源开头夹带跨目录广告、导致正片被误当成广告一起跳过的问题。

## [0.2.2] - 2026-12-03

### 新增
- 添加 uzVideo 等插件清单时会自动挑出其中能用的影视接口和直播列表，分别建成资源；不兼容的插件会跳过并提示数量。
- 支持添加 Base58 编码的订阅配置；解析出的站点会按 CMS 接口单独归类，首页、筛选、搜索、详情和播放都能正常使用。
- 支持直接添加 M3U / TXT 直播列表，频道会显示在首页并可以直接播放。
- 支持添加更多格式的资源清单：清单里的站点会显示在资源列表里，首页、筛选、搜索、详情和播放都能正常使用。
- 编辑资源时可以逐个检测站点，也可以一次检测全部；失效的站点会自动关闭，不用等到用的时候才发现。
- 首页直播分组标题右侧新增「查看全部」，点开可以看到该分组的全部频道，不用再来回左右滑动找频道。

### 调整
- 猫源在资源列表里单独归类；类型标签统一显示为英文（CatVod、IPTV、TVBox 等），不再中英文混排。

### 修复
- 修复直播频道点击后提示「找不到文件」、无法播放的问题。
- 直播播放时不再显示会飞快走完又归零的进度条，时间位置改为显示「直播中」。
- 修复部分订阅源添加后站点列表串成其他源、导致检测一直失败的问题；现在检测会以订阅里的真实站点为准。
- 修复部分影视接口添加后分类能显示、但点进去没有影片的问题。
- 换资源地址后不再残留旧地址解析出的站点；重新检测以线路当前内容为准，不会因为旧站点失效而一直提示下载失败。

## [0.2.1] - 2026-12-02

### 调整
- 关于页的「历史通知」「联系我们」和「用户协议」不再打开空页面，说明直接显示在标题下；未接入的功能不再在右侧重复标注。
- 「版本更新」入口移到底部版本号上，点击版本号即可检查新版本。
- 检测资源时的进度提示统一改为「正在检测站点，请稍候…」。

### 修复
- 修复重新添加订阅源后一直停留在「待联网拉取」、点检测也无法拉取站点的问题；现在检测会自动联网读取站点列表。
- 修复资源「重新检测」提示里仍显示「首页 N 部」的问题，现在和资源卡片一样显示可用站点数。

## [0.2.0] - 2026-11-30

### 新增
- 新增检查更新：启动时可自动检查新版本，也能在设置里手动检查；可以选择不再提示当前版本。
- 更新提示会按当前设备提供对应的安装包，并保留复制官方下载地址的入口。

### 调整
- 更新说明改为按标题、列表和重点样式展示，长内容可以在弹窗内滚动阅读。
- 更新弹窗在电脑和手机上分别排版：电脑端按钮靠左、关闭靠右；手机端下载与复制按钮排在同一行，关闭按钮单独放在下面。
- 更新弹窗宽度与浏览内容的弹窗保持一致。
- 安装包文件名带上版本号，下载后能直接分辨是哪个版本。
- 下载线路统一整理，遇到不可用时会自动改用其他线路。

### 修复
- 修复启动时弹出更新提示可能导致应用闪退的问题。
- 修复电脑上点击下载更新却拿到安卓安装包的问题。
- 修复手机上更新弹窗按钮挤在一起、说明过长时把按钮挤出屏幕的问题。

## [0.1.9] - 2026-11-30

### Added
- 猫源配置网页现在按 BieCuiLe 1.0.6 的流程在系统浏览器打开：设置 → 猫源配置与网盘登录 → 猫源配置网页 弹出选源框，选中后打开该源运行时的 `/website` 面板。Windows 走系统 shell 以绕开 url_launcher 的 Pigeon channel 错误，macOS/Linux 用 open/xdg-open，移动端仍用外部浏览器。播放失败页复用同一入口，只在当前源能启动猫源时出现。

### Changed
- Phone layouts were tightened across detail and player pages. Detail meta tags now keep a row gap, episode filters stay content-sized pills, page ranges split the card width, and episodes pin four per row. The player long title ellipsises instead of pushing the top actions off-screen, the bottom control bar keeps a gutter between next-episode and volume, and portrait hides desktop-only actions (kernel, decoder, intro/outro, comments, prev/cast/aspect/picture/info). Desktop layout is unchanged.
- 首页缺少 Node.js 运行环境时不再显示原始 PlatformException，改成友好提示和直达「设置 → 猫源配置与网盘登录」的安装入口。
- Release APKs now use a fixed shared keystore instead of the per-machine debug key, so CI and local builds upgrade each other cleanly. An optional `android/key.properties` (gitignored) supplies the store; CI restores it from Secrets and fails early when missing. Debug Android builds include x86_64 so the UI can be run on MuMu; release single-ABI builds are unchanged.

### Fixed
- Switching pages no longer leaves two highlights: the shell moves the real focus node with the selection. The TV focus ring is no longer painted on desktop, where it read as a stray box; keyboard focus and activation still work.
- 播放失败态不再画从标题文本识别出来的规格徽章：没有真正打开画面时，错误页上不会再挂一枚假的 HDR 标。卡片与详情页的徽章不受影响。

## [0.1.8] - 2026-11-29

### Added
- The settings magnifier now opens 搜索设置 instead of the global movie search.
  It expands inside the settings content area with the sidebar/bottom nav fixed,
  shows a live result count, and each result displays a
  `设置·子页·分组` breadcrumb that jumps straight to the owning sub-page. The
  index is generated from the very rows the settings page renders, so it cannot
  drift from the UI.

### Fixed
- History batch selection is now reachable on touch screens: long-pressing a row
  enters selection with that row pre-picked (same semantics as the desktop
  right-click), and a header multi-select action enters with an empty selection.
  Desktop right-click behaviour is unchanged.
- The favourites grid's poster more button is always visible on phone layouts,
  so 取消收藏 can be reached without hover. Desktop keeps the original
  hover-only behaviour, and other poster call sites are unaffected.

## [0.1.7] - 2026-11-29

### Changed
- Header action icons on the resources, favourites, history and settings pages
  now use the same filled 32px rounded tile as the home page, with matching
  spacing. Active resource filters tint the glyph instead of the tile. The
  history page's text-only clear action became a labelled delete icon; the
  confirmation flow is unchanged.
- The permanent movie-search entry is now limited to the home page. Resources
  and favourites keep their local search, and Ctrl+K still opens search from
  any page; only the repeated box/icon on the other roots was removed.

### Fixed
- Phone-width layouts no longer inherit desktop gutters and card sizes. Root
  pages use compact padding, the hero banner and detail header reflow instead
  of overflowing, the header's source/site/category shortcuts stay reachable,
  the site picker matches the browse dialog width, and history rows now match
  the resource cards' width. The status bar no longer covers the title, and
  fullscreen playback locks landscape on Android.

## [0.1.6] - 2026-11-29

> Re-release: this section replaces the one published with the first 0.1.6
> (build 7) APK, which could not run at all. Build 8 is the working definition
> of this version.

### Added
- Android Python sources run in-process through Chaquopy: a JNI bridge maps the
  same one-line JSON protocol the desktop host uses onto `SourceHost`, with the
  runner/spider/proxy sources bundled and their pip dependencies pinned to the
  versions the original APK ships. No subprocess, no bundled CPython.
- Android catvod sources run through an in-process Node runtime, mirroring the
  original APK's `libnodeshim.so`: the user installs a matching 18.20.4
  `libnode.so`, Kotlin verifies its SHA256 per ABI and a small JNI shim calls
  `node::Start`. `cat_host.js` serves the same `/ping /load /unload` control
  protocol as the desktop host. Single-file TVBox `.js` sites remain unavailable
  on Android and say so rather than faking support.
- One-click Node runtime install: the Node.js settings row downloads the official
  v18.20.4 release zip through `gh-proxy.org` / `ghfast.top` proxies with a direct
  GitHub fallback, streams it to disk and hands it to the existing native SHA256
  verifier. A verify failure is surfaced as-is and never retried on another proxy.
  Manual `.so` / zip selection stays as a fallback.
- Remote (TV / D-pad) navigation now covers the whole shell: arrow keys move
  focus across the sidebar, header buttons and content cards, dialogs take and
  restore focus, and the system Back key routes through in-app overlays instead
  of quitting the app.

### Changed
- Phone-width viewports switch from the desktop sidebar to a bottom navigation
  bar, and the status-bar inset is reserved so it no longer covers the header.
  The `hideStatusBar` preference now drives `SystemChrome` on Android.
- Android releases now ship two APKs matching the original's x64 / x32 builds:
  `arm64-v8a` and `armeabi-v7a`. Both ABIs are covered by Chaquopy's Python 3.11,
  media_kit's libmpv and the JNI node shim.
- CI's Android job installs CPython 3.11 by minor version (not an exact patch)
  and exports `LAI_CUI_BA_BUILD_PYTHON`, so a runner image without 3.11.9 no
  longer fails before the build starts.
- On Android the 猫源配置网页 and Node.js rows share one settings card, with
  local-file install as the fallback row.

### Fixed
- Disable Kotlin incremental compilation: cross-drive builds (Flutter pub cache
  on `C:`, this checkout on `E:`) threw "different roots" and left stale caches.
- Desktop-only `window_manager` calls in the player are gated so the Android
  build no longer hits a missing MethodChannel.
- Add-source dialogs are constrained to the viewport so they stay usable on
  short TV screens.
- The release manifest now grants `android.permission.INTERNET`. Only the debug
  and profile manifests had it (Flutter adds those for hot reload), so a release
  APK had no network permission and every source failed with a misleading
  "No address associated with hostname".
- Bundle the NDK `libc++_shared.so` for both ARM ABIs. `libnode.so` needs it at
  load time and the system copy under `/system_ext` is not visible to the app's
  linker namespace, which made every cat source fail with "没有答上来".
- An installed Node.js row is no longer tappable for another 55 MB download, and
  unsupported architectures get no download entry at all. Reinstall is explicit
  through local-file install, which overwrites the current version.

## [0.1.5] - 2026-11-29

### Added
- 下载管理 hands real playback links to the viewer's own download tool instead
  of faking a download engine. The detail dialog lists each episode's real URL
  without rendering it, with a per-episode copy button and a 复制全部 button;
  sources that need a `play` round-trip are resolved before copying and a failed
  resolution copies nothing. Batch copy writes `名称<TAB>URL` per line so common
  download tools can split it for named files, keeping the original episode
  index even when an episode fails to resolve.
- 内置徽章 is now a real sub-page listing all 20 built-in badges grouped by
  分辨率 / HDR / 音频规格 / 来源, with one switch each writing back to the
  badge preferences. Cards, detail and the player all follow the enabled set.
- 清理 TMDB 缓存 now reads and clears a real on-disk cache; hits skip the
  network, and failed responses (401 / HTTP errors / malformed JSON) are never
  cached. The settings row shows the real file count and size.

### Changed
- 账号管理 opens the real TMDB API Key entry and reports whether a key is set;
  AI 大模型 opens the real subtitle-translation config dialog. Both used to be
  explanatory placeholders. The badge-pack note now matches the actual state:
  only built-in badges exist, no third-party pack import.
- Settings rows with no implementation are now honest read-only rows labelled
  `本版未接入` instead of switches that wrote preferences nothing ever read
  (startup stats/notifications, theme, language, adaptive colour, TV keyboard,
  auto kernel switch, live switch style, Korean layout, background playback,
  second home screen). Old preferences still load; the fields are untouched.
- README documents the release build and the runtime packaging step; the
  playback-error and subtitle/danmaku settings entries are back from a previous
  regression.

### Fixed
- Toggling danmaku off in the player bar now persists to settings, and installs
  that had the old on-by-default value stored are migrated off once.
- 隐藏状态栏 now really hides the Android system bar via
  `SystemChrome.setEnabledSystemUIMode` (immersive when on, edge-to-edge when
  off) at startup and on change; Windows has no system bar and is skipped.
- 字幕 / 弹幕 / 字幕网站 / 弹幕源 are reachable from settings again after an
  earlier rewrite dropped the two navigation rows.
- A release build now bundles Node / Python: `sync_runtime.sh --release` copies
  the assembled runtimes next to the exe after the build, so the packaged app
  has working sources (previously it started with every source unavailable).

## [0.1.4] - 2026-11-29

### Added
- Settings that used to be persisted but never read now drive real behaviour:
  - 首页轮播海报 off hides the home hero carousel (and keeps the rails intact).
  - 长按倍速 holds the picture at 2x / 3x while pressed and restores mpv's
    previous rate on release; a tap stays a tap.
  - 播放失败自动切换线路/来源 steps to the next line not already tried for that
    episode, then stops instead of bouncing between two dead lines.
  - 在播放器中显示 / 随播放控件显示或隐藏 / 在资源卡片中显示 now filter badges
    in the player and on resource cards; the detail page follows only the
    master switch.
  - 聚合搜索 fans a search out to every source of the selected source's type
    (the resource page's own counts are unaffected).
  - 优先字幕 prefers an external subtitle track when no per-episode choice or
    explicit 关闭字幕 preference already decided it.
  - 平台列表布局 switches result chips between the folded top row and a full
    single column.
  - 字体与字号 scales the whole text theme live from a settings dialog.
  - 浏览器 UA now has an editor; the entered value replaces the hardcoded UA
    on config/bundle/script downloads and on playback requests, and clearing it
    restores the platform default again.
  - 继承显示系统代理 now explicitly opts the config, bundle, script and widget
    HTTP clients into the environment proxy (and opts them out when off). Dart
    uses the environment proxy by default, so the off state previously changed
    nothing.
  - 短剧预载 / 预载时长上限 cache the next episode's direct video file once the
    current episode's real duration is short enough, and reuse that local file
    when the viewer steps forward. m3u8 playlists and sources that need a
    `play` round-trip are skipped rather than cached as useless bytes.
  - 清理短剧预载缓存 now counts the real files on disk, asks for confirmation
    and deletes them.
  - 默认显示弹幕 now actually sets the player's initial danmaku state instead of
    being ignored, while the shipped default stays off.
  - 默认倍速 opens a 0.25x–10x slider that writes the chosen rate to settings;
    the next playback starts at that rate instead of always 1x.
  - 首页布局 exposes the original 左上角资源按钮 / 顶部平台按钮 / 右下角分类按钮
    switches. Turning one off hides only that home header entry; the resource
    and platform pickers remain reachable from other pages.
  - 操作按钮 is back in 设置 > 播放: switching between text and icon labels now
    works from settings again instead of only through stored preferences.
  - 清除图片缓存 reads the real Flutter image cache size, asks for confirmation
    and clears both cached and live images instead of claiming a permanent 0 KB.
  - 液态玻璃 now makes the playback control bar and floating panels use a
    translucent blurred surface; turning it off restores the solid colours.
  - 首页平台字数限制 now edits a real setting; the home header truncates the
    platform name to that many runes (0 shows the full name).

### Fixed
- Catvod `type_name` / `vod_actor` fields that arrive comma-joined (ASCII or
  full-width) are now split into separate entries, like the usual slash-joined
  ones. The 分类 row shows one chip per genre instead of a single
  「剧情,喜剧,爱情,同性」 chip.
- Page content now uses a consistent 17px top inset: the home rails' 「查看全部」
  grid no longer places the first row flush against the header, and settings
  sub-pages no longer sit 35px down (their first card used to float well below
  the header compared with every other page).
- Editing a source and saving no longer undoes site switches made in the same
  dialog. Emby / Alist toggles write straight to the store; saving used to
  replace the source from the dialog's opening snapshot, re-enabling them.
- Resource cards for 猫源 / py / js sources now show the number of enabled
  sites instead of a measured title count. That count was a first-screen
  sample that changed with the feed and said nothing stable about the source;
  sites the user switched off are not counted either. Live channels and
  WebDAV/Emby library counts are unchanged.

## [0.1.3] - 2026-11-28

### Added
- `Space` toggles play/pause in the player, matching the original.
- Home rails now show every category a site declares. A source like 大师兄
  (电影/剧集/综艺/动漫/短剧/AI漫剧/少儿) used to lose its last two sections to
  a hard cap of five.

### Fixed
- Episode chips now size to their label (92px minimum, 180px maximum) instead
  of a hard 92px, so long movie version names such as 模范家庭47号：AK47 stay on
  one line instead of wrapping into a squashed two-line block. Overlong names
  ellipsize and show the full text in a tooltip.
- Player keyboard shortcuts now actually fire. The player and shell live in the
  same `FocusScope`, and Flutter grants `autofocus` only once per scope — the
  shell mounted first and consumed it, so the player's `autofocus: true` was
  ignored and focus stayed on the shell, where no arrow key reached the player's
  bindings. The player now owns a `FocusNode` and calls `requestFocus()` in a
  post-frame callback. `CallbackShortcuts` also has to wrap the `Focus` (it binds
  to descendant focus nodes only). Arrow up/down change volume by 10% (mouse
  wheel stays at 5%), left/right seek ±10 seconds, `P` toggles the mini window.
- `Ctrl+Alt+H` (boss key) now works while the player is open. The shell's
  shortcut scope cannot see the key once the player holds focus, so the player
  rebinds the same activator to the shell's own pause-and-minimize callback.
- Volume can now be raised to the original's 150% (default stays 100%); it was
  clamped to 100% in the stepper, slider and tests.
- Detail pages no longer overflow when the window is narrow. The hero used a
  fixed 386px band with an `OverflowBox` clip, and the six action pills sat in
  a `Row`, so shrinking the window produced a `RenderFlex` overflow (the
  yellow/black stripe). The hero now sizes to its content — still 386px at wide
  widths — and the pills keep their natural width and wrap like the episode
  chips. The 选集 chips keep a 92px minimum instead of stretching to the
  available width (which made a two-version film render each chip half a screen
  wide), and grow up to 180px for long names so they stay on one line.
- 演员阵容 wraps onto multiple rows like 选集 instead of a horizontal rail that
  cut off a long cast.
- Poster-card captions no longer overflow the home rail by ~0.2px at fractional
  card widths (14 × 1.43 = 20.02 against a 20px allowance); the caption line box
  is pinned to 20px.
- Dragging the window narrower no longer flashes yellow/black overflow stripes
  under poster captions. The card art animated its height over 160ms while
  `LcbRail` resized its tight-height slot immediately, so mid-drag frames left
  the art taller than the slot; the art height now tracks the window and only
  the hover shadow/lift animates.
- Paged home rails no longer bleed past the section header's band. The card
  list previously had only a left gutter and ran to the window edge, so a rail
  with a 查看全部 button looked ragged; its scroll viewport is now inset by the
  page gutter on both sides, matching the title .. 查看全部 span. The paging
  discs stay on the rail edge.
- Sidebar navigation highlights instantly on hover again. Its background used
  a 140ms `AnimatedContainer` — unlike every other hover surface in the shell —
  so a pointer crossing the rail only caught a half-faded grey that read as a
  flicker; it is a plain `Container` now, matching the original.
- 「浏览内容」 filter chips wrap onto multiple rows instead of a single
  non-scrollable line that hid and disabled every option past the panel's edge
  (a source like 大师兄 ships 17 years). The panel itself scrolls vertically
  now so a tall, wrapped filter list never overflows a short window.
- Detail-page dialogs (换平台 / 下载 / 收藏 / 追更 / 评论) follow the app's light
  theme again. They hard-coded a near-black background while their body text
  used the light theme's dark grey, leaving the panels unreadable; the dialogs
  now inherit the theme surface and the 评论 panel's white-on-black tokens were
  replaced with the matching light ones. Its title uses the same theme
  `titleLarge` style as the other dialogs instead of a smaller hard-coded size.
- Resource cards no longer carry Flutter's desktop drag handle (two bars on
  the trailing edge). The cards were already long-press draggable; the default
  handle is now disabled and the whole card is wrapped in a delayed drag
  listener on every platform, matching the original's clean card layout.
- The resource card's `⋯` menu now matches the original's grouped layout: the
  actions sit in a #F6F6F8 rounded card with inset 1px dividers on 50px rows,
  the title is 16/600, and the close control is a 28px grey disc instead of a
  bare xmark; 删除 stays red. Values were sampled from the original screenshot.
  The two extra actions (更换图标 / 放进分组) remain — they are real features in
  this build, not styling. Actionable rows now show the click cursor and an
  instant grey hover background; the disabled 设为当前资源 row stays flat.
- The 资源 page's first header tool icon now uses the original's slider glyph
  (three lines with knobs) instead of a plain hamburger.
- Source check notifications no longer stay on screen for minutes. The 重新检测
  and 测速进度 bars used a 2/10-minute `SnackBar.duration` as a stand-in for a
  manual close; an exception or an early `!context.mounted` return skipped the
  `hideCurrentSnackBar()`, and a notification raised mid-check pushed the bar
  down the queue where hiding the head left it to surface for its full length.
  A shared `runProgressSnackBar()` now catches errors, clears the whole queue
  before showing the result, and gives the progress bar a finite fallback
  duration so a hung probe cannot pin a message to the screen.
- The 资源 header's tool icons now match the 收藏 page's: transparent 28px
  tiles with a quiet glyph that darkens on hover, instead of permanently
  filled #F6F6F8 squares. Active modes (分组 / 搜索 / 多选) tint the glyph
  instead of the tile.

## [0.1.2] - 2026-11-27

### Added
- Player keyboard shortcuts: arrow up/down change volume, left/right seek
  ±10 seconds, and `P` toggles the mini window. The original's boss key
  (`Ctrl+Alt+H`) pauses and minimizes the window, with an in-app fallback
  instead of a system-wide hotkey.

### Fixed
- Detail pages render the source's `vod_pic` as a network image, so a cover
  visible on a continue-watching card also appears after opening it.
- The player no longer shows two buffering spinners at once; only the small
  one in the control bar remains.
- HLS ad removal now also covers the unmarked pods on 尚公主 高清线路1. That CDN
  splices ads with no marker and hash-named segments in the same directory, so
  the 0.1.1 marker/prefix rule missed it entirely. The cleaner now also detects
  the tight runs of discontinuities (2-3 segments apart, versus the show's
  normal 5+) that frame those pods, and removes the whole pod so the timeline
  stays continuous instead of jumping back to 00:00 at 04:58.
- HLS ad removal also covers the FF line's third splice shape: a single short
  ad pod (4-5 segments) isolated between much longer show stretches, again with
  no marker and hash-named segments. The cleaner now drops a short 2-8 segment
  discontinuity gap only when both neighbours are long (≥20 segments), so the
  regular 6-segment gaps on the RY line and the LZ line's 7/7/420 pattern are
  left untouched. Verified 699 → 690 segments with both 澳门新葡京 pods gone.

## [0.1.1] - 2026-11-27

### Fixed
- HLS mid-roll ad pods are removed before mpv sees the playlist, so an injected
  ad no longer changes the timeline and sends the progress bar back to 00:00.
  Playlists are fetched through a loopback cleaner that drops the ad marker,
  its TS segments and both discontinuities; the remaining segments keep their
  original URLs and headers.
- The player header's episode-count label is rendered as `共N集` instead of the
  source's `第N集` / `全N集`, matching the original app.

## [0.1.0] - 2026-11-27

### Fixed
- Playback now remembers the working line by name instead of falling back to
  the default line after reopening a title; history rows without a line flag
  are handled with a settings-based fallback.
- Opening a title from history keeps the usable poster when the fresh detail
  response has no image.

### Added
- Favorites page: 追剧 empty state with Trakt login information, inline search,
  new/manage folder dialogs, poster `...` menu with 取消收藏, and the
  original header glyphs.
- History page: right-click batch selection (已选 / 全选 / 删除 / 完成), a
  two-column 347px card grid with progress bars, and detail-page resume from
  the row's action button.
- Settings page: root rows and all first-level sub-pages aligned with the
  original, including per-page header icons, lower-half rows in 播放 and
  媒体徽章, and persisted toggles for every exposed switch.
- GitHub Actions release flow: a `vX.Y.Z` tag builds Windows and Android
  artifacts, reads this changelog, and publishes a GitHub Release.

### Changed
- Settings sub-pages no longer show the global search box; the header follows
  the original's per-page tool icons.
- Removed settings rows that did not exist in the original; their behaviour is
  still covered by direct store tests.
