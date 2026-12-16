import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_theme.dart';
import '../../../../core/network/dio_provider.dart';
import '../../domain/entities/notice_entity.dart';
import '../providers/notices_provider.dart';
import '../widgets/empty_notices_view.dart';
import '../widgets/error_notices_view.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_skeleton_list.dart';

class NoticesPage extends ConsumerStatefulWidget {
  const NoticesPage({super.key});

  @override
  ConsumerState<NoticesPage> createState() => _NoticesPageState();
}

class _NoticesPageState extends ConsumerState<NoticesPage> {
  Future<void> _markAsRead(NoticeEntity notice) async {
    final notifier = ref.read(noticesProvider.notifier);
    if (notifier.isReadInFlight(notice.id)) return;

    final success = await notifier.markAsRead(notice.id);
    if (!success && mounted) {
      _showSaveFailedSnackBar(() => _markAsRead(notice));
    }
  }

  Future<void> _markAllAsRead() async {
    final notifier = ref.read(noticesProvider.notifier);
    if (notifier.markAllInFlight) return;

    final success = await notifier.markAllAsRead();
    if (!success && mounted) {
      _showSaveFailedSnackBar(_markAllAsRead);
    }
  }

  Future<void> _deleteNotice(NoticeEntity notice) async {
    final notifier = ref.read(noticesProvider.notifier);
    if (notifier.isDeleteInFlight(notice.id)) return;

    final success = await notifier.deleteNotice(notice.id);
    if (!success && mounted) {
      _showSaveFailedSnackBar(() => _deleteNotice(notice));
    }
  }

  void _showSaveFailedSnackBar(VoidCallback onRetry) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('saveFailed'.tr()),
          action: SnackBarAction(label: 'retry'.tr(), onPressed: onRetry),
        ),
      );
  }

  void _cycleDebugMode() {
    ref.read(debugModeProvider.notifier).cycle();
  }

  void _toggleLanguage() {
    final nextLocale = context.locale.languageCode == 'bn'
        ? const Locale('en')
        : const Locale('bn');
    context.setLocale(nextLocale);
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final debugMode = ref.watch(debugModeProvider);
    final filter = ref.watch(noticeFilterControllerProvider);
    final notifier = ref.watch(noticesProvider.notifier);
    final noticesAsync = ref.watch(noticesProvider);
    final filteredAsync = ref.watch(filteredNoticesProvider);
    final unreadCount =
        noticesAsync.value?.where((notice) => !notice.isRead).length ?? 0;

    final markAllEnabled = unreadCount > 0 && !notifier.markAllInFlight;

    final debugLabel = switch (debugMode) {
      DebugMode.none => 'debugNone'.tr(),
      DebugMode.failLoad => 'debugFailLoad'.tr(),
      DebugMode.failSave => 'debugFailSave'.tr(),
      DebugMode.emptyList => 'debugEmptyList'.tr(),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('appTitle'.tr()),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: markAllEnabled ? _markAllAsRead : null,
              child: Text('markAllRead'.tr()),
            ),
          IconButton(
            tooltip: 'demoControls'.tr(),
            onPressed: _cycleDebugMode,
            icon: Icon(
              Icons.bug_report_outlined,
              color: debugMode == DebugMode.none ? null : AppColors.error,
            ),
          ),
          if (debugMode != DebugMode.none)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                debugLabel,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          IconButton(
            tooltip: 'toggleLanguage'.tr(),
            onPressed: _toggleLanguage,
            icon: const Icon(Icons.language_rounded),
          ),
          IconButton(
            tooltip: 'toggleTheme'.tr(),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              themeMode == ThemeMode.dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          FilterChipsBar(
            selectedFilter: filter,
            unreadCount: unreadCount,
            onSelected: (selected) => ref
                .read(noticeFilterControllerProvider.notifier)
                .setFilter(selected),
          ),
          Expanded(
            child: filteredAsync.when(
              loading: () => const NoticeSkeletonList(),
              error: (error, stackTrace) => ErrorNoticesView(
                onRetry: () => ref.read(noticesProvider.notifier).refresh(),
              ),
              data: (notices) {
                if (notices.isEmpty) {
                  if (filter == NoticeFilter.unread) {
                    return const EmptyNoticesView(
                      title: 'emptyUnreadTitle',
                      subtitle: 'emptyUnreadSubtitle',
                    );
                  }
                  return const EmptyNoticesView(
                    title: 'emptyTitle',
                    subtitle: 'emptySubtitle',
                  );
                }
                return RefreshIndicator(
                  onRefresh: () => ref.read(noticesProvider.notifier).refresh(),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: notices.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final notice = notices[index];
                      return NoticeCard(
                        notice: notice,
                        onMarkRead: () => _markAsRead(notice),
                        onDelete: () => _deleteNotice(notice),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
