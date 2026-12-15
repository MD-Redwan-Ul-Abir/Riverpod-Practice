// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeFilterController)
final noticeFilterControllerProvider = NoticeFilterControllerProvider._();

final class NoticeFilterControllerProvider
    extends $NotifierProvider<NoticeFilterController, NoticeFilter> {
  NoticeFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeFilterControllerHash();

  @$internal
  @override
  NoticeFilterController create() => NoticeFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$noticeFilterControllerHash() =>
    r'bb964346aa90e1b903363734df9ee805d8b4ef2e';

abstract class _$NoticeFilterController extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

final class NoticesNotifierProvider
    extends $AsyncNotifierProvider<NoticesNotifier, List<NoticeEntity>> {
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();
}

String _$noticesNotifierHash() => r'745dd604e0a88e46f2cbf009a70a7aab74cbb985';

abstract class _$NoticesNotifier extends $AsyncNotifier<List<NoticeEntity>> {
  FutureOr<List<NoticeEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<NoticeEntity>>, List<NoticeEntity>>,
              AsyncValue<List<NoticeEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(filteredNotices)
final filteredNoticesProvider = FilteredNoticesProvider._();

final class FilteredNoticesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<NoticeEntity>>,
          AsyncValue<List<NoticeEntity>>,
          AsyncValue<List<NoticeEntity>>
        >
    with $Provider<AsyncValue<List<NoticeEntity>>> {
  FilteredNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredNoticesHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<NoticeEntity>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<NoticeEntity>> create(Ref ref) {
    return filteredNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<NoticeEntity>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<NoticeEntity>>>(
        value,
      ),
    );
  }
}

String _$filteredNoticesHash() => r'71c81b13f7019725771483417374cf8e0a77309d';
