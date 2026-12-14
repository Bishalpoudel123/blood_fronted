import 'package:flutter/material.dart';
import '../widgets/donation_list.dart';

class SentRequestsScreen extends StatelessWidget {
  const SentRequestsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const DonationList(box: 'sent', title: 'Sent requests');
}
