import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ziggle/app/modules/common/presentation/v5/v5_button.dart';
import 'package:ziggle/app/modules/common/presentation/v5/v5_navigation_bar.dart';
import 'package:ziggle/app/modules/common/presentation/v5/v5_style.dart';
import 'package:ziggle/app/modules/common/presentation/widgets/ziggle_pressable.dart';
import 'package:ziggle/app/modules/core/domain/enums/language.dart';
import 'package:ziggle/app/modules/notices/domain/entities/author_entity.dart';
import 'package:ziggle/app/modules/notices/domain/entities/notice_entity.dart';
import 'package:ziggle/app/modules/notices/domain/entities/notice_reaction_entity.dart';
import 'package:ziggle/app/modules/notices/domain/enums/notice_category.dart';
import 'package:ziggle/app/modules/notices/domain/enums/notice_reaction.dart';
import 'package:ziggle/app/modules/notices/presentation/v5/v5_notice_card.dart';
import 'package:ziggle/gen/assets.gen.dart';
import 'package:ziggle/gen/strings.g.dart';

/// Shows the one-time v5 UI experience prompt bottom sheet (Figma 1.2.1).
///
/// Returns `true` when the user chooses to try the new UI, or `false`/`null`
/// when dismissed via the secondary button, scrim tap, or swipe down.
Future<bool?> showV5ExperienceSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0x66000000),
    elevation: 0,
    builder: (_) => const V5ExperienceSheet(),
  );
}

class V5ExperienceSheet extends StatelessWidget {
  const V5ExperienceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final prompt = context.t.v5.prompt;
    final bottomPadding = math.max(MediaQuery.paddingOf(context).bottom, 34.0);

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0xffffffff),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20, 10, 20, bottomPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 5,
                decoration: BoxDecoration(
                  color: V5.gray300,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            _HeroPreview(badgeLabel: prompt.badge),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 6,
              children: [
                Text(prompt.title, style: V5.title20),
                Text(
                  prompt.description,
                  style: V5.body15.copyWith(color: V5.gray600),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                _HighlightRow(
                  icon: Assets.icons.v5.edit,
                  label: prompt.highlightWrite,
                ),
                _HighlightRow(
                  icon: Assets.icons.v5.bookmarks,
                  label: prompt.highlightBookmark,
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 4,
              children: [
                V5Button(
                  label: prompt.tryNow,
                  size: V5ButtonSize.large,
                  onPressed: () => Navigator.of(context).pop(true),
                ),
                Semantics(
                  button: true,
                  child: ZigglePressable(
                    onPressed: () => Navigator.of(context).pop(false),
                    behavior: HitTestBehavior.opaque,
                    haptic: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: Text(
                          prompt.later,
                          style: V5.button15.copyWith(color: V5.gray500),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPreview extends StatelessWidget {
  const _HeroPreview({required this.badgeLabel});

  final String badgeLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 196,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: V5.orange50,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              const Positioned(
                top: 22,
                left: 0,
                right: 0,
                child: Center(child: _MiniPhonePreview()),
              ),
              Positioned(
                left: 16,
                top: 16,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: V5.orange500,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: Text(
                      badgeLabel,
                      style: V5.badge11.copyWith(
                        color: const Color(0xffffffff),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniPhonePreview extends StatelessWidget {
  const _MiniPhonePreview();

  static const _frameWidth = 196.0;
  static const _frameHeight = 230.0;
  static const _scale = 0.5;
  static const _virtualWidth = (_frameWidth - 2) / _scale;
  static const _virtualHeight = (_frameHeight - 2) / _scale;

  static void _noop() {}
  static void _noopIndex(int _) {}

  @override
  Widget build(BuildContext context) {
    final t = context.t.v5;
    final prompt = t.prompt;
    final now = DateTime.now();
    final lang = Language.getCurrentLanguage();

    final primaryNotice = NoticeEntity(
      id: -1,
      views: 0,
      langs: [lang],
      deadline: now.add(const Duration(days: 3, hours: 12)),
      currentDeadline: now.add(const Duration(days: 3, hours: 12)),
      createdAt: now.subtract(const Duration(minutes: 12)),
      deletedAt: null,
      tags: const [],
      titles: {lang: prompt.previewTitle},
      contents: {lang: prompt.previewBody},
      additionalContents: const [],
      reactions: [
        NoticeReactionEntity(
          emoji: NoticeReaction.like.emoji,
          count: 12,
          isReacted: true,
        ),
      ],
      author: AuthorEntity(name: prompt.previewAuthor, uuid: ''),
      images: const [],
      documents: const [],
      isReminded: false,
      isBookmarked: true,
      publishedAt: now,
      group: null,
      category: NoticeCategory.recruit,
      crawledUrl: null,
      summary: null,
    );

    final secondaryNotice = NoticeEntity(
      id: -2,
      views: 0,
      langs: [lang],
      deadline: null,
      currentDeadline: null,
      createdAt: now.subtract(const Duration(hours: 2)),
      deletedAt: null,
      tags: const [],
      titles: {lang: prompt.previewTitle},
      contents: {lang: prompt.previewBody},
      additionalContents: const [],
      reactions: const [],
      author: AuthorEntity(name: prompt.previewAuthor, uuid: ''),
      images: const [],
      documents: const [],
      isReminded: false,
      isBookmarked: false,
      publishedAt: now,
      group: null,
      category: NoticeCategory.etc,
      crawledUrl: null,
      summary: null,
    );

    final categories = [t.all, t.academic, t.recruit, t.event];

    return ExcludeSemantics(
      child: IgnorePointer(
        child: Container(
          width: _frameWidth,
          height: _frameHeight,
          decoration: BoxDecoration(
            color: V5.gray50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: V5.gray200),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1a000000),
                offset: Offset(0, 8),
                blurRadius: 24,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                padding: EdgeInsets.zero,
                viewPadding: EdgeInsets.zero,
                textScaler: TextScaler.noScaling,
              ),
              child: OverflowBox(
                alignment: Alignment.topLeft,
                minWidth: _virtualWidth,
                maxWidth: _virtualWidth,
                minHeight: _virtualHeight,
                maxHeight: _virtualHeight,
                child: Transform.scale(
                  scale: _scale,
                  alignment: Alignment.topLeft,
                  child: SizedBox(
                    width: _virtualWidth,
                    height: _virtualHeight,
                    child: ColoredBox(
                      color: V5.gray50,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    height: 34,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      child: Row(
                                        spacing: 6,
                                        children: [
                                          for (
                                            var i = 0;
                                            i < categories.length;
                                            i++
                                          )
                                            _MiniCategoryPill(
                                              label: categories[i],
                                              selected: i == 0,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  V5NoticeCard(
                                    notice: primaryNotice,
                                    onOpen: _noop,
                                    onLike: _noop,
                                    onBookmark: _noop,
                                    onShare: _noop,
                                  ),
                                  const SizedBox(height: 10),
                                  Expanded(
                                    child: ClipRect(
                                      child: OverflowBox(
                                        alignment: Alignment.topCenter,
                                        maxHeight: double.infinity,
                                        child: V5NoticeCard(
                                          notice: secondaryNotice,
                                          onOpen: _noop,
                                          onLike: _noop,
                                          onBookmark: _noop,
                                          onShare: _noop,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            top: 244,
                            child: V5NavigationBar(
                              selectedIndex: 0,
                              onDestinationSelected: _noopIndex,
                              onChatbotPressed: _noop,
                              onWritePressed: _noop,
                              obscured: false,
                              forceFlutter: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniCategoryPill extends StatelessWidget {
  const _MiniCategoryPill({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: selected ? V5.gray900 : const Color(0xffffffff),
        border: selected ? null : Border.all(color: V5.gray200),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        child: Text(
          label,
          style: V5.label14.copyWith(
            color: selected ? const Color(0xffffffff) : V5.gray600,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({required this.icon, required this.label});

  final SvgGenImage icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        SizedBox.square(
          dimension: 32,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: V5.gray100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: icon.svg(
                width: 18,
                height: 18,
                colorFilter: const ColorFilter.mode(
                  V5.gray900,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        Expanded(child: Text(label, style: V5.label14)),
      ],
    );
  }
}
