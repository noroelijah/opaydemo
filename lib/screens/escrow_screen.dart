import 'package:flutter/material.dart';
import '../components/widgets.dart';

class EscrowScreen extends StatelessWidget {
  const EscrowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Payment Escrow')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFF00C853).withOpacity(0.1),
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Icon(Icons.security, color: Color(0xFF00C853), size: 40),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Funds Secured in OPay Escrow', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00C853))),
                          Text('Status: Active', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Project:', style: TextStyle(color: Colors.grey)),
            const Text('Student Result Management System', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('Client Deposit:', style: TextStyle(color: Colors.grey)),
            const Text('₦50,000', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF00C853))),
            const SizedBox(height: 32),
            const Text('Milestone Progress:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const MilestoneTile(title: 'Design', isCompleted: true),
            const MilestoneTile(title: 'Development', isCompleted: true),
            const MilestoneTile(title: 'Testing', isCompleted: false),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C853),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Submit Milestone'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
