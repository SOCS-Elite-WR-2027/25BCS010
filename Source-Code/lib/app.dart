import 'package:flutter/material.dart';
import 'screens/home_shell.dart';
import 'services/progress_store.dart';
import 'theme/app_theme.dart';
import 'widgets/app_logo.dart';

class GeoGlobeKidsApp extends StatefulWidget {
  const GeoGlobeKidsApp({super.key});

  @override
  State<GeoGlobeKidsApp> createState() => _GeoGlobeKidsAppState();
}

class _GeoGlobeKidsAppState extends State<GeoGlobeKidsApp> {
  final ProgressStore _store = ProgressStore();
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _store.load();
    if (mounted) setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        return MaterialApp(
          title: 'GeoGlobeKids',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _store.progress.themeMode,
          home: !_ready
              ? const Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                  AppLogo(size: 96),
                  SizedBox(height: 20),
                  CircularProgressIndicator(),
                ])))
              : HomeShell(store: _store),
        );
      },
    );
  }
}
