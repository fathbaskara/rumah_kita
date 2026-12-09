import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/providers/app_providers.dart';
import 'features/assets/presentation/assets_opname_screen.dart';
import 'features/finance/presentation/finance_screen.dart';
import 'features/prayer/presentation/prayer_screen.dart';
import 'features/prayer/services/prayer_alarm_scheduler.dart';
import 'features/sync/presentation/sync_screen.dart';
import 'features/vehicles/presentation/vehicles_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await AndroidAlarmManager.initialize();
  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const RumahKitaApp(),
    ),
  );
}

class RumahKitaApp extends StatelessWidget {
  const RumahKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RumahKita',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell>
    with WidgetsBindingObserver {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final db = ref.read(appDatabaseProvider);
    ref.read(hlcClockProvider).seedFromExisting(await db.findMaxHlc());
    await PrayerAlarmScheduler.registerDailyRollover();
    await _reschedule();
  }

  Future<void> _reschedule() => PrayerAlarmScheduler.rescheduleAll(
    db: ref.read(appDatabaseProvider),
    prefs: ref.read(sharedPreferencesProvider),
  );

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reschedule();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const pages = [
      FinanceScreen(),
      AssetsOpnameScreen(),
      VehiclesScreen(),
      PrayerScreen(),
      SyncScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            label: 'Keuangan',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Aset',
          ),
          NavigationDestination(icon: Icon(Icons.two_wheeler), label: 'Kendaraan'),
          NavigationDestination(
            icon: Icon(Icons.mosque_outlined),
            label: 'Sholat',
          ),
          NavigationDestination(icon: Icon(Icons.sync_alt), label: 'Sinkron'),
        ],
      ),
    );
  }
}
