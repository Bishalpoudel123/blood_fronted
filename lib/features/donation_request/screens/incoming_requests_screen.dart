import 'package:flutter/material.dart';
import '../widgets/donation_list.dart';

class IncomingRequestsScreen extends StatelessWidget {
  const IncomingRequestsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      const DonationList(box: 'incoming', title: 'Incoming requests');
}
