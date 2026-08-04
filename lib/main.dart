import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'screens/customer/welcome_screen.dart';
import 'services/cart_service.dart';

void main() {
  runApp(const QuickServeApp());
}

/// Root widget. Wires up global providers, theme, and the initial
/// route — no business logic or large widget trees live here.
class QuickServeApp extends StatelessWidget {
  const QuickServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // CartService lives above the whole app so it survives
      // navigation between category, menu, and checkout screens.
      create: (_) => CartService(),
      child: MaterialApp(
        title: 'QuickServe',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const WelcomeScreen(),
      ),
    );
  }
}
