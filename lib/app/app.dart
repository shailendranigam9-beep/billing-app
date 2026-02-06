import 'package:flutter/material.dart';

import '../data/billing_repository.dart';
import '../data/local_database.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/pos/pos_screen.dart';
import '../features/reports/reports_screen.dart';
import '../features/settings/settings_screen.dart';
import 'billing_controller.dart';

class BillingApp extends StatefulWidget {
  const BillingApp({super.key});

  @override
  State<BillingApp> createState() => _BillingAppState();
}

class _BillingAppState extends State<BillingApp> {
  late final BillingController _controller;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = BillingController(BillingRepository(LocalDatabase.instance))..load();
  }

  @override
  Widget build(BuildContext context) {
    return BillingScope(
      controller: _controller,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A73E8)),
          useMaterial3: true,
        ),
        home: Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: const [
              DashboardScreen(),
              PosScreen(),
              ReportsScreen(),
              SettingsScreen(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (value) => setState(() => _currentIndex = value),
            destinations: const [
              NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
              NavigationDestination(icon: Icon(Icons.point_of_sale_outlined), label: 'POS'),
              NavigationDestination(icon: Icon(Icons.analytics_outlined), label: 'Reports'),
              NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
            ],
          ),
        ),
      ),
    );
  }
}

class BillingScope extends InheritedNotifier<BillingController> {
  const BillingScope({
    super.key,
    required BillingController controller,
    required Widget child,
  }) : super(notifier: controller, child: child);

  static BillingController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<BillingScope>();
    assert(scope != null, 'BillingScope not found');
    return scope!.notifier!;
  }
}
