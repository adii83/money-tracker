import 'package:flutter/material.dart';
import 'package:my_money_tracker/core/theme/app_theme.dart';
import 'package:my_money_tracker/features/money_tracker/presentation/pages/dashboard_page.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase
  // await Supabase.initialize(
  //   url: 'YOUR_SUPABASE_URL',
  //   anonKey: 'YOUR_SUPABASE_ANON_KEY',
  // );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Money Tracker',
      theme: AppTheme.darkTheme,
      home: const DashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
