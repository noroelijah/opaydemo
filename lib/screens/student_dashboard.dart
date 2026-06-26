import 'package:flutter/material.dart';
import '../components/widgets.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Welcome, Dirnan', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: const [
                StatCard(title: 'Portfolio Score', value: '85/100', icon: Icons.assessment, color: Colors.blue),
                StatCard(title: 'Trust Score', value: '4.7/5', icon: Icons.star, color: Colors.amber),
                StatCard(title: 'Completed Projects', value: '8', icon: Icons.check_circle, color: Colors.green),
                StatCard(title: 'Earnings', value: '₦120,000', icon: Icons.account_balance_wallet, color: Colors.teal),
              ],
            ),
            const SizedBox(height: 24),
            DashboardButton(label: 'Upload Portfolio', icon: Icons.upload_file, onPressed: () {}),
            DashboardButton(label: 'View Analysis', icon: Icons.analytics, onPressed: () {}),
            DashboardButton(label: 'Find Projects', icon: Icons.search, onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
