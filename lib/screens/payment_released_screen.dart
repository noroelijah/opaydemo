import 'package:flutter/material.dart';
import '../components/widgets.dart';

class PaymentReleasedScreen extends StatelessWidget {
  const PaymentReleasedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline, size: 100, color: Color(0xFF00C853)),
              const SizedBox(height: 24),
              const Text('Milestone Verified', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              const InfoRow(label: 'Gemini AI Review', value: 'Approved', valueColor: Colors.green),
              const InfoRow(label: 'OPay Escrow', value: 'Payment Released', valueColor: Colors.green),
              const InfoRow(label: 'Amount', value: '₦50,000'),
              const InfoRow(label: 'Status', value: 'Completed', valueColor: Colors.blue),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.download),
                  label: const Text('Download Receipt'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C853),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
