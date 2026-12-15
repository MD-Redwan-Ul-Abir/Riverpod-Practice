import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../domain/entities/notice_entity.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.onToggleRead,
  });

  final NoticeEntity notice;
  final VoidCallback onToggleRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final formattedDate = DateFormat.yMMMd(
      context.locale.languageCode,
    ).format(notice.publishedAt);

    final backgroundColor = notice.isRead
        ? (isDark ? AppColors.surfaceDark : AppColors.readCardBg)
        : (isDark ? AppColors.cardDark : AppColors.surfaceLight);

    final borderColor = notice.isRead
        ? theme.colorScheme.outline
        : (isDark ? AppColors.primary : AppColors.unreadBorder);

    return Card(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: borderColor, width: notice.isRead ? 1 : 1.4),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onToggleRead,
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
                      color: notice.isImportant
                          ? AppColors.error.withValues(alpha: 0.12)
                          : AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      notice.category.name.tr(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: notice.isImportant
                            ? AppColors.error
                            : AppColors.primary,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (!notice.isRead)
                    Container(
                      width: 9,
                      height: 9,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  Text(
                    formattedDate,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.lightTextDark
                          : AppColors.mutedText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                notice.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: notice.isRead ? FontWeight.w500 : FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                notice.body,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppColors.lightTextDark
                      : AppColors.lightTextColor,
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: onToggleRead,
                  icon: Icon(
                    notice.isRead
                        ? Icons.mark_email_unread_outlined
                        : Icons.done_all_rounded,
                    size: 18,
                  ),
                  label: Text(
                    notice.isRead ? 'markAsUnread'.tr() : 'markAsRead'.tr(),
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
