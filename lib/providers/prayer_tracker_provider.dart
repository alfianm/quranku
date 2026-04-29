import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers.dart';
import 'daily_goal_provider.dart';

final prayerTrackerProvider = NotifierProvider<PrayerTrackerNotifier, Map<String, bool>>(() {
  return PrayerTrackerNotifier();
});

class PrayerTrackerNotifier extends Notifier<Map<String, bool>> {
  @override
  Map<String, bool> build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.getPrayerTracker();
  }

  Future<void> togglePrayer(String prayerName) async {
    final newState = Map<String, bool>.from(state);
    newState[prayerName] = !(newState[prayerName] ?? false);
    
    state = newState;
    await ref.read(localStorageServiceProvider).savePrayerTracker(newState);

    // Check if all 5 are completed, then complete the daily goal
    final allDone = newState.values.every((isDone) => isDone);
    if (allDone) {
      await ref.read(dailyGoalProvider.notifier).completeFardhuGoal();
    } else {
      await ref.read(dailyGoalProvider.notifier).uncompleteFardhuGoal();
    }
  }
}
