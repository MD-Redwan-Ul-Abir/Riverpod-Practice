import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_colors.dart';
import '../../domain/entities/notice_entity.dart';
import '../providers/notices_provider.dart';

class NoticeCard extends ConsumerWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.onMarkRead,
    required this.onDelete,
  });

  final NoticeEntity notice;
  final VoidCallback onMarkRead;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(noticesProvider.notifier);
    final isExpanded = notifier.expandedIds.contains(notice.id);
    final isReadInFlight = notifier.isReadInFlight(notice.id);
    final isDeleteInFlight = notifier.isDeleteInFlight(notice.id);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isBn = context.locale.languageCode == 'bn';
    final formattedDate = DateFormat.yMMMd(
      context.locale.languageCode,
    ).format(notice.publishedAt);

    final backgroundColor = notice.isRead
        ? (isDark ? AppColors.surfaceDark : AppColors.readCardBg)
        : (isDark ? AppColors.cardDark : AppColors.surfaceLight);

    final borderColor = notice.isRead
        ? theme.colorScheme.outline
        : (isDark ? AppColors.primary : AppColors.unreadBorder);

    void handleTap() {
      if (isReadInFlight || isDeleteInFlight) return;
      notifier.toggleExpanded(notice.id);
      if (!notice.isRead) {
        onMarkRead();
      }
    }

    return Dismissible(
      key: ValueKey(notice.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.delete_rounded,
          color: Colors.white,
          size: 28,
        ),
      ),
      confirmDismiss: (direction) async {
        if (isDeleteInFlight) return false;
        onDelete();
        return false;
      },
      child: Card(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: borderColor, width: notice.isRead ? 1 : 1.4),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: handleTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        notice.category.name.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (!notice.isRead) ...[
                      Container(
                        width: 9,
                        height: 9,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        'new'.tr(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    Text(
                      formattedDate,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.lightTextDark
                            : AppColors.mutedText,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      isExpanded
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      size: 20,
                      color: AppColors.mutedText,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  isBn ? notice.titleBn : notice.titleEn,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: notice.isRead ? FontWeight.w500 : FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isBn ? notice.bodyBn : notice.bodyEn,
                  maxLines: isExpanded ? null : 2,
                  overflow: isExpanded ? null : TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.lightTextDark
                        : AppColors.lightTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
