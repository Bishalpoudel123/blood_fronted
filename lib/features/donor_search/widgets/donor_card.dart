import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/donor_result_model.dart';

class DonorCard extends StatelessWidget {
  const DonorCard(this.donor, {super.key, required this.onTap});
  final DonorResult donor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    color: AppColors.blush,
    child: ListTile(
      onTap: onTap,
      leading: CircleAvatar(
          backgroundColor: AppColors.red,
          foregroundColor: Colors.white,
          child: Text(donor.bloodGroup)),
      title: Text(donor.name),
      subtitle: Text('${donor.district}\n${donor.status}'),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
