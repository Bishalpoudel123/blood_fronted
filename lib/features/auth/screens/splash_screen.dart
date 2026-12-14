import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(
    backgroundColor: AppColors.red,
    body: Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.water_drop, size: 96, color: Colors.white),
        SizedBox(height: 24),
        CircularProgressIndicator(color: Colors.white),
      ]),
    ),
  );
}
