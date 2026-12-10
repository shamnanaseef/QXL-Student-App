import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qxlstudent/Models/siblings_dashboard_model.dart';
import 'package:qxlstudent/Providers/auth_Provider.dart';
import 'package:qxlstudent/Providers/siblings_provider.dart';



final dashboardProvider = Provider((ref) {
  return DashboardController(ref);
});

class DashboardController {
  final Ref ref;

  DashboardController(this.ref);

  Future<void> fetchDashboardData() async {
    try {
      final data =
          await ref.read(authServiceProvider).fetchSiblingsData();

      final response = SiblingsResponse.fromJson(data);

      ref.read(siblingsProvider.notifier)
          .setSiblings(response.siblings);

      // ref.read(todaysSessionProvider.notifier)
      //     .setSessions(response.todaySessions);

      print("✅ Dashboard updated");
    } catch (e) {
      print("❌ Dashboard error: $e");
    }
  }
}