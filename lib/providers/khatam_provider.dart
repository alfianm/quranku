import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/khatam_target.dart';
import 'providers.dart';

class KhatamTargetNotifier extends Notifier<KhatamTarget?> {
  @override
  KhatamTarget? build() {
    return ref.read(localStorageServiceProvider).getKhatamTarget();
  }

  Future<void> setTarget(int days) async {
    final target = KhatamTarget(
      startDate: DateTime.now(),
      targetDays: days,
      currentPages: 0,
    );
    await ref.read(localStorageServiceProvider).saveKhatamTarget(target);
    state = target;
  }

  Future<void> updateProgress(int pages) async {
    if (state != null) {
      final updated = state!.copyWith(currentPages: state!.currentPages + pages);
      await ref.read(localStorageServiceProvider).saveKhatamTarget(updated);
      state = updated;
    }
  }

  Future<void> clearTarget() async {
    await ref.read(localStorageServiceProvider).clearKhatamTarget();
    state = null;
  }
}

final khatamTargetProvider = NotifierProvider<KhatamTargetNotifier, KhatamTarget?>(() {
  return KhatamTargetNotifier();
});
