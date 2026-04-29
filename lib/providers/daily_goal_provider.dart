import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/daily_goal.dart';
import 'providers.dart';

final dailyGoalProvider = NotifierProvider<DailyGoalNotifier, List<DailyGoal>>(() {
  return DailyGoalNotifier();
});

class DailyGoalNotifier extends Notifier<List<DailyGoal>> {
  final List<DailyGoal> _defaultGoals = [
    DailyGoal(id: 'fardhu', title: 'Shalat Wajib 5 Waktu', subtitle: 'Subuh s/d Isya', isCompleted: false, iconType: 'sunnah'),
    DailyGoal(id: 'quran', title: 'Membaca Al-Qur\'an', subtitle: 'Target: 10 Ayat', isCompleted: false, iconType: 'quran'),
    DailyGoal(id: 'dhuha', title: 'Shalat Dhuha', subtitle: 'Minimal 2 Rakaat', isCompleted: false, iconType: 'sunnah'),
    DailyGoal(id: 'tahajjud', title: 'Shalat Tahajjud', subtitle: 'Di sepertiga malam terakhir', isCompleted: false, iconType: 'sunnah'),
    DailyGoal(id: 'dzikir', title: 'Dzikir Pagi & Petang', subtitle: 'Mengingat Allah SWT', isCompleted: false, iconType: 'dzikir'),
    DailyGoal(id: 'infaq', title: 'Infaq / Sedekah', subtitle: 'Walau hanya sedikit', isCompleted: false, iconType: 'infaq'),
  ];

  @override
  List<DailyGoal> build() {
    final storage = ref.watch(localStorageServiceProvider);
    final savedGoals = storage.getDailyGoals();

    if (savedGoals != null && savedGoals.isNotEmpty) {
      return savedGoals;
    }

    // Save defaults immediately if starting fresh
    Future.microtask(() {
      ref.read(localStorageServiceProvider).saveDailyGoals(_defaultGoals);
    });

    return _defaultGoals;
  }

  Future<void> toggleGoal(String id) async {
    final updatedList = state.map((goal) {
      if (goal.id == id) {
        return goal.copyWith(isCompleted: !goal.isCompleted);
      }
      return goal;
    }).toList();

    state = updatedList;
    await ref.read(localStorageServiceProvider).saveDailyGoals(updatedList);
  }

  // Helper method to update quran completion from last read
  Future<void> completeQuranGoal() async {
    final hasQuranGoal = state.any((g) => g.id == 'quran' && !g.isCompleted);
    if (hasQuranGoal) {
      await toggleGoal('quran');
    }
  }

  Future<void> completeFardhuGoal() async {
    final hasFardhuGoal = state.any((g) => g.id == 'fardhu' && !g.isCompleted);
    if (hasFardhuGoal) {
      await toggleGoal('fardhu');
    }
  }

  Future<void> uncompleteFardhuGoal() async {
    final hasCompletedFardhuGoal = state.any((g) => g.id == 'fardhu' && g.isCompleted);
    if (hasCompletedFardhuGoal) {
      await toggleGoal('fardhu');
    }
  }
}
