import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/notice_entity.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  String _label(BuildContext context, NoticeFilter filter) {
    return switch (filter) {
      NoticeFilter.all => 'all'.tr(),
      NoticeFilter.unread => 'unread'.tr(),
      NoticeFilter.classes => 'classes'.tr(),
      NoticeFilter.exams => 'exams'.tr(),
      NoticeFilter.general => 'general'.tr(),
    };
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: NoticeFilter.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = NoticeFilter.values[index];
          final isSelected = filter == selectedFilter;
          return ChoiceChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_label(context, filter)),
                if (filter == NoticeFilter.unread && unreadCount > 0) ...[
                  const SizedBox(width: 6),
                  Badge(label: Text('$unreadCount')),
                ],
              ],
            ),
            selected: isSelected,
            onSelected: (_) => onSelected(filter),
          );
        },
      ),
    );
  }
}
