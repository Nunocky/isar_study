import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_study/presentations/app_start_up/app_start_up_screen.dart';
import 'package:isar_study/presentations/home_screen/home_screen.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // AppStartupScreenで初期化処理を待ってからHomeScreenを表示する
    return MaterialApp(home: AppStartupScreen(onLoaded: (context) => const HomeScreen()));
  }
}
