import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../../core/detail_nav.dart';
import '../../core/nav.dart';
import '../../core/store_scope.dart';
import '../../core/theme.dart';
import '../../models/models.dart';
import '../../services/home_feed_cache.dart';
import '../../services/node_channel.dart' show isNodeSetupError;
import '../../services/source_catalogue.dart';
import '../../services/store.dart';
import '../widgets/hero_banner.dart';
import '../widgets/l10n_text.dart';
import '../widgets/media_card.dart';
import '../widgets/rail.dart';
import '../widgets/shell_bottom_nav.dart';
import '../widgets/source_switch_dialog.dart'
    show SourceSwitchTab, showSourceSwitchDialog;

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.browseBar, this.inlineContent});

  /// 1.1.9's category filter row, placed *after* the hero banner. The shell
  /// owns the open/choice state; the home page only gives it a slot so the
  /// banner stays visible above it, the way the original lays out.
  final Widget? browseBar;

  /// Replaces the normal rails once a category is picked: the bold category
  /// heading plus that category's grid. Null while the home feed is showing.
  final Widget? inlineContent;

  /// Desktop rails fit ~7.25 covers across and cap at 196. On a phone that
  /// formula produced 45px slivers; show about three readable covers instead.
  static double posterWidthFor(double contentWidth) {
    if (shellUsesBottomNav(contentWidth)) {
      return math.min(contentWidth / 3.1, 150);
    }
    return math.min(contentWidth / 7.25, LcbMetrics.posterWidth);
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// The source the rails were requested from. Null while no source answers the
  /// home screen itself -- every source type that cannot run in the host leaves
  /// the page in that state, and it is shown as such rather than papered over.
  String? _askedId;

  /// The site the rails were requested from. Switching the site in the header
  /// is a change of subject for this page, not a reload of the same thing --
  /// keeping only the source id here was why the rails never moved.
  String? _askedSite;

  /// True when the answer comes from a mount rather than a 猫源. Only used to
  /// word the empty and error states ("影片库" vs "首页片单"), since both types
  /// now own the page outright while they load.
  bool _mount = false;

  /// The rails the source answered with, or null before it has answered. An
  /// empty list is a real answer ("the source has nothing right now"), which is
  /// why it cannot be conflated with "not answered yet".
  List<HomeSection>? _sections;

  /// Why the rails are empty, when the source said something specific.
  String? _feedError;

  /// Whose site answered (or failed to). The notices name it instead of
  /// blaming the whole source.
  String _feedSite = '';

  bool _failed = false;

  /// A build noticed the rails belong to a different source than the one the
  /// store now points at. Hot reload rebuilds widgets but keeps their state,
  /// so `didChangeDependencies` is not guaranteed to run for a source that was
  /// added while this page was already mounted.
  bool _syncPending = false;

  /// Set when a background refresh of already-cached rails failed. The rails
  /// stay up (they are a real answer, just an older one) and this line says so,
  /// instead of either hiding the failure or wiping the page for it.
  String? _staleError;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncFeed(StoreScope.of(context));
  }

  /// Swaps the rails over when the active source starts (or stops) answering
  /// the home screen itself. The store notifies on selection and source edits,
  /// so this runs on every change that could matter.
  ({String? id, String? site}) _feedTarget(AppStore store) {
    final answers = store.hasMount ||
        store.hasLiveHome ||
        store.hasCmsHome ||
        store.hasSpiderHome ||
        store.hasScriptHome;
    return (
      // Home is drawn from one site, so the site is half of the identity of
      // what is on screen. Two keys, not one.
      id: answers ? store.currentSource?.id : null,
      site: answers ? store.homeSite?.key : null,
    );
  }

  /// Catches a source change that arrived without a dependency notification --
  /// most often a hot reload that added live-source support while this page
  /// was already open. The store is the truth; the cached keys are only a
  /// description of what the rails were last asked for.
  void _ensureFeedTarget(AppStore store) {
    final target = _feedTarget(store);
    if (target.id == _askedId && target.site == _askedSite) return;
    if (_syncPending) return;
    _syncPending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncPending = false;
      if (mounted) _syncFeed(store);
    });
  }

  void _syncFeed(AppStore store) {
    final target = _feedTarget(store);
    final id = target.id;
    final site = target.site;
    if (id == _askedId && site == _askedSite) return;
    // A source answers slowly enough (a node round trip, a Python boot) that
    // leaving and coming back used to mean a white page every time. Whatever
    // this source+site answered last is painted straight away and refreshed
    // behind the page.
    final key = id == null ? null : HomeFeedCache.keyOf(id, site);
    final cached = key == null ? null : store.homeFeed.sectionsOf(key);
    setState(() {
      _askedId = id;
      _askedSite = site;
      _sections = cached;
      _feedError = null;
      _feedSite = cached == null
          ? ''
          : store.homeFeed.siteNameOf(key!);
      _failed = false;
      _staleError = null;
      _mount = id != null && store.hasMount;
    });
    if (id != null) _loadFeed(store, id, site);
  }

  /// True when this answer still belongs to what the page is asking for.
  bool _current(String id, String? site) =>
      mounted && _askedId == id && _askedSite == site;

  Future<void> _loadFeed(AppStore store, String id, String? site) async {
    if (store.hasMount) {
      final items = await store.mountLibrary(limit: 30);
      if (!_current(id, site)) return;
      final sections = items.isEmpty
          ? const <HomeSection>[]
          : [HomeSection(title: '影片库', items: items)];
      store.homeFeed.put(
        HomeFeedCache.keyOf(id, site),
        sections: sections,
        siteName: _sourceNameOf(store),
      );
      setState(() => _sections = sections);
      return;
    }

    // A live list has channels instead of sites; the other two real runtimes
    // answer with VOD rails. All three return null when the source is not theirs.
    final feed = store.hasLiveHome
        ? await store.liveCatalogue()
        : store.hasCmsHome
        ? await store.cmsCatalogue()
        : store.hasScriptHome
        ? await store.scriptCatalogue()
        : await store.spiderCatalogue();
    if (!_current(id, site)) return;
    final hadContent = _sections != null;
    if (feed == null || !feed.ok) {
      setState(() {
        _feedError = feed?.error ?? '源没有返回片单';
        // Say it failed. Keeping fixtures on screen here was the old behaviour,
        // and it made a dead source look exactly like a working one -- the whole
        // reason the fixtures are off. Cached rails are a different thing: they
        // are what this source really said, so they stay and the line above the
        // rails says they are old.
        if (hadContent) {
          _staleError = _feedError;
        } else {
          _failed = true;
        }
      });
      return;
    }
    final siteName = feed.siteName;
    store.homeFeed.put(
      HomeFeedCache.keyOf(id, site),
      sections: feed.sections,
      siteName: siteName,
    );
    setState(() {
      _sections = feed.sections;
      _feedSite = siteName.isEmpty ? _feedSite : siteName;
      _staleError = null;
      _feedError = feed.error ?? feed.note;
    });
  }

  /// The active source's name, for the notices that name who did not answer.
  String _sourceNameOf(AppStore store) =>
      store.currentSource?.name ?? '当前来源';

  /// The runtime is a setup step, not a source failure. The button already
  /// says 去安装 Node.js, so take the user straight to the one settings
  /// sub-page that holds the install row; stopping at 设置 root made the guide
  /// look broken and left the user hunting for the entry.
  void _openNodeInstall(BuildContext context) {
    LcbNavScope.openOf(
      context,
      LcbPage.settings,
      settingsSub: lcbCatSettingsSub,
    );
  }

  /// Re-asks the active source for its rails, after a failure.
  void _retry(AppStore store) {
    final id = _askedId;
    if (id == null) return;
    final site = _askedSite;
    setState(() {
      _failed = false;
      _feedError = null;
      _staleError = null;
      // Rails already on screen stay up while the retry runs: blanking them
      // would trade a readable page for a spinner the user just complained about.
      if (_sections == null) _feedSite = '';
    });
    _loadFeed(store, id, site);
  }

  @override
  Widget build(BuildContext context) {
    final store = StoreScope.of(context);
    _ensureFeedTarget(store);
    final continueWatching = store.continueWatching;
    final answered = _sections;
    // Every row here is an answer from the active source. While it is being
    // fetched the page holds its shape with a spinner and says nothing else;
    // when it fails or comes back empty the page says that too. There is no
    // fixture fallback, so nothing on this screen can be mistaken for content
    // the source does not actually have.
    final asked = _askedId != null;
    final sections = answered ?? const <HomeSection>[];
    final hero = answered == null
        ? const <MediaItem>[]
        : CatalogueFeed.heroOf(answered);
    final loading = asked && answered == null && !_failed;

    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: true),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (loading)
              _HeroPlaceholder(
                wheelchair: store.settings.wheelchairLoading,
              )
            else if (hero.isNotEmpty && store.settings.homeBannerEnabled)
              HeroBanner(
                items: hero,
                adaptiveColor: store.settings.adaptiveColor,
              ),
            // 1.1.9 puts the category row directly under the banner, not above
            // it. When a category is picked the normal rails give way to the
            // grid; the banner stays either way.
            if (widget.browseBar != null) widget.browseBar!,
            if (widget.inlineContent != null)
              widget.inlineContent!
            else if (!asked)
              const HomeNotice(
                icon: CupertinoIcons.tray,
                title: '还没有可用的来源',
                subtitle: '在「资源」里添加一个来源，它的首页内容会显示在这里。',
              )
            else if (_failed)
              HomeNotice(
                icon: CupertinoIcons.exclamationmark_triangle,
                title: isNodeSetupError(_feedError)
                    ? '猫源还不能工作'
                    : '${_feedSite.isEmpty ? _sourceNameOf(store) : _feedSite} 没有答上来',
                subtitle: _feedError ?? '宿主请求超时，可能平台暂时不可用。',
                hint: isNodeSetupError(_feedError)
                    ? '到「设置 → 猫源配置与网盘登录 → Node.js 运行环境」安装一次，猫源就能用了。'
                    : '可以重试一次，或者换一个平台看看它有没有片单。',
                onInstallNode: isNodeSetupError(_feedError)
                    ? () => _openNodeInstall(context)
                    : null,
                // A missing runtime will not fix itself on retry. Only offer
                // the two source-level remedies when the source itself failed.
                onRetry: isNodeSetupError(_feedError) ? null : () => _retry(store),
                onPickSite: isNodeSetupError(_feedError) || _mount
                    ? null
                    : () => showSourceSwitchDialog(
                          context,
                          initialTab: SourceSwitchTab.platform,
                        ),
              )
            // 1.1.9 对「源答了但分类下没片单」不做任何说明，直接接着画下面的
            // 继续观看/历史。只在挂载源（用户自己加的影片库）里保留一句诚实
            // 说明；猫源/脚本源沿用原版的静默行为，换平台仍走顶栏 chip。
            else if (answered != null && answered.isEmpty && _mount)
              _EmptyCatalogue(siteName: _sourceNameOf(store)),
            LayoutBuilder(
              builder: (context, constraints) {
                final contentWidth = constraints.maxWidth;
                final phone = shellUsesBottomNav(contentWidth);
                final pad = LcbMetrics.pagePaddingFor(contentWidth);
                final railGap = phone ? 12.0 : LcbMetrics.posterGap;
                final landscapeWidth = LandscapeCard.widthFor(contentWidth);
                final landscapeHeight = landscapeWidth * 9 / 16;
                final posterWidth = HomePage.posterWidthFor(contentWidth);

                // The rails bleed all the way to the window edge: only the
                // section headers sit inside the 40px page gutter, the lists
                // carry that gutter as their own leading padding so the last
                // cover stays visible under the right edge.
                return Padding(
                  padding: const EdgeInsets.only(top: 17, bottom: 44),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 缓存铺上来了，但这一次没重新取到：说出来，别让旧片单
                      // 假装是刚拿到的。
                      if (_staleError != null)
                        Padding(
                          padding: EdgeInsets.fromLTRB(pad, 0, pad, 4),
                          child: _StaleRailsNote(
                            message: _staleError!,
                            siteName: _feedSite,
                            onRetry: () => _retry(store),
                          ),
                        ),
                      // 继续观看 only renders when there is watch history;
                      // the original hides the whole rail when it is empty.
                      if (continueWatching.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: pad),
                          child: SectionHeader(
                            title: '继续观看',
                            // 原版这一行通向「我的 → 历史」，不是一个死按钮。
                            onMore: () {
                              store.setMineTab(lcbMineTabHistory);
                              LcbNavScope.openOf(context, LcbPage.mine);
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                        LcbRail(
                          height: landscapeHeight + 9 + 20 + 4 + 16,
                          artHeight: landscapeHeight,
                          cardWidth: landscapeWidth,
                          gap: railGap,
                          leading: pad,
                          itemCount: continueWatching.length,
                          itemBuilder: (_, i) {
                            final c = continueWatching[i];
                            return LandscapeCard(
                              item: c.media,
                              episodeLabel: c.episodeLabel,
                              positionLabel: c.positionLabel,
                              progress: c.progress,
                              width: landscapeWidth,
                              // 卡片上写的是第39集，点进去就该停在第39集；
                              // 以前一律落到第1集，和卡片自己说的对不上。
                              onTap: () => LcbDetailScope.openOf(
                                context,
                                c.media,
                                episodeIndex: c.episodeIndex,
                              ),
                            );
                          },
                        ),
                      ],
                      for (final section in sections) ...[
                        const SizedBox(height: 35),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: pad),
                          child: SectionHeader(
                            title: section.title,
                            // 影院库（挂载）这类不是站点分类，没有 id 就不该
                            // 假装点得进去；直播分组虽然没有站点分类，频道
                            // 却已经随首页拿到了，可以把整组铺成网格。
                            onMore: section.typeId != null
                                ? () => LcbGridScope.openOf(
                                    context,
                                    section.title,
                                    section.typeId,
                                  )
                                : store.hasLiveHome
                                ? () => LcbGridScope.openLocalOf(
                                    context,
                                    section.title,
                                    section.items,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(height: 17),
                        LcbRail(
                          height: posterWidth * 1.5 + 10 + 20,
                          artHeight: posterWidth * 1.5,
                          cardWidth: posterWidth,
                          gap: railGap,
                          leading: pad,
                          itemCount: section.items.length,
                          itemBuilder: (_, i) => PosterCard(
                            item: section.items[i],
                            width: posterWidth,
                            onTap: () => LcbDetailScope.openOf(
                              context,
                              section.items[i],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// The line above cached rails when this round's refresh failed: the page keeps
/// showing what the source said last time, and says exactly that instead of
/// either pretending the fetch worked or throwing the page away.
class _StaleRailsNote extends StatelessWidget {
  const _StaleRailsNote({
    required this.message,
    required this.siteName,
    required this.onRetry,
  });

  final String message;
  final String siteName;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final who = siteName.isEmpty ? '这个平台' : siteName;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 9, 6, 9),
      decoration: BoxDecoration(
        color: LcbColors.card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(
            CupertinoIcons.exclamationmark_circle,
            size: 15,
            color: LcbColors.textTertiary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$who 这次没答上来（$message），下面是上次的片单',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12.5, color: LcbColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              minimumSize: const Size(0, 30),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('重试', style: TextStyle(fontSize: 12.5)),
          ),
        ],
      ),
    );
  }
}

/// What the home screen says when a source cannot answer or cannot be reached.
/// Stated plainly -- an empty page with no explanation reads as a broken app,
/// and fixtures read as working content. Spider/script sources that simply
/// answered with no rails stay silent, as 1.1.9 does.
class HomeNotice extends StatelessWidget {
  const HomeNotice({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.hint,
    this.onRetry,
    this.onPickSite,
    this.onInstallNode,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? hint;
  final VoidCallback? onRetry;
  final VoidCallback? onInstallNode;

  /// Opens the site chip's picker. This is the remedy the empty state names,
  /// so it sits right under the sentence instead of only in the header.
  final VoidCallback? onPickSite;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 30,
              color: LcbColors.textSecondary.withValues(alpha: 0.45),
            ),
            const SizedBox(height: 16),
            LText(
              title,
              style: const TextStyle(
                fontSize: 15,
                color: LcbColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            LText(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: LcbColors.textSecondary.withValues(alpha: 0.75),
              ),
            ),
            if (hint != null) ...[
              const SizedBox(height: 4),
              LText(
                hint!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: LcbColors.textSecondary.withValues(alpha: 0.6),
                ),
              ),
            ],
            if (onRetry != null || onPickSite != null || onInstallNode != null) ...[
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (onInstallNode != null)
                    TextButton(
                      onPressed: onInstallNode,
                      child: const LText('去安装 Node.js'),
                    ),
                  if (onRetry != null)
                    TextButton(
                      onPressed: onRetry,
                      child: const Text('重试'),
                    ),
                  if (onRetry != null && onPickSite != null)
                    const SizedBox(width: 8),
                  if (onPickSite != null)
                    TextButton(
                      onPressed: onPickSite,
                      child: const Text('换个平台'),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The hero's footprint while a source's first page is in flight, so the rails
/// below do not jump up and then get pushed back down.
class _HeroPlaceholder extends StatefulWidget {
  const _HeroPlaceholder({required this.wheelchair});

  /// 1.1.9「轮椅加载动画」：开时首页取片单显示旋转轮椅，关时用普通转圈。
  final bool wheelchair;

  @override
  State<_HeroPlaceholder> createState() => _HeroPlaceholderState();
}

class _HeroPlaceholderState extends State<_HeroPlaceholder>
    with SingleTickerProviderStateMixin {
  // 只在需要轮椅动画时创建。late 懒初始化会在 build 前就被 dispose 时
  // 于 dispose() 里首次创建 ticker，此时 element 已失效，hot restart 会抛
  // “Looking up a deactivated widget's ancestor is unsafe”。
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.wheelchair) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1100),
      )..repeat();
    }
  }

  @override
  void didUpdateWidget(_HeroPlaceholder old) {
    super.didUpdateWidget(old);
    if (widget.wheelchair == old.wheelchair) return;
    // 设置里中途切换轮椅动画：按需创建/回收，保持与当前开关一致。
    if (widget.wheelchair && _controller == null) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1100),
      )..repeat();
    } else if (!widget.wheelchair) {
      _controller?.dispose();
      _controller = null;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = math.min(
          constraints.maxWidth * 0.37,
          MediaQuery.sizeOf(context).height * 0.54,
        );
        return Container(
          height: height,
          alignment: Alignment.center,
          child: SizedBox(
            width: 26,
            height: 26,
            child: widget.wheelchair && _controller != null
                ? RotationTransition(
                    turns: _controller!,
                    child: const Icon(
                      Icons.accessible,
                      size: 26,
                      color: LcbColors.primary,
                    ),
                  )
                : const CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: LcbColors.primary,
                  ),
          ),
        );
      },
    );
  }
}

/// Shown when the site answered but had nothing to put on the home screen.
///
/// Names the site instead of the whole source -- the site is what the user just
/// picked, and the sentence under it is the original's own advice: pick another
/// one. Nothing here suggests the app is broken when a single site is dry.
/// A mounted library the user added but that holds no videos yet. Spider and
/// script sources that answered with no rails stay silent like 1.1.9, so this
/// notice is mount-only and deliberately has no switch-site button.
class _EmptyCatalogue extends StatelessWidget {
  const _EmptyCatalogue({required this.siteName});

  final String siteName;

  @override
  Widget build(BuildContext context) {
    final name = siteName.isEmpty ? '这个平台' : siteName;
    return SizedBox(
      height: 260,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$name 的影片库里还没有内容',
              style: const TextStyle(
                fontSize: 15,
                color: LcbColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '在服务器上添加电影或剧集后，重新选择一次这个源即可刷新',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: LcbColors.textSecondary.withValues(alpha: 0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
