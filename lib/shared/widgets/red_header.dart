import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class RedHeader extends StatelessWidget {
  const RedHeader(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.fromLTRB(
        24, MediaQuery.paddingOf(context).top + 36, 24, 36),
    decoration: const BoxDecoration(
      gradient: LinearGradient(colors: [AppColors.red, AppColors.deepRed]),
      borderRadius: BorderRadius.only(bottomLeft: Radius.circular(56)),
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.water_drop, color: Colors.white, size: 44),
      const SizedBox(height: 16),
      Text(title,
          style: const TextStyle(
              color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      Text(subtitle, style: const TextStyle(color: Colors.white70)),
    ]),
  );
}
