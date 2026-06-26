import 'package:flutter/material.dart';
import '../components/widgets.dart';

class PortfolioAnalysis extends StatelessWidget {
  const PortfolioAnalysis({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gemini AI Portfolio Review')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
              child: const Row(
                children: [
                  Icon(Icons.picture_as_pdf, color: Colors.red),
                  SizedBox(width: 12),
                  Text('Python Developer Portfolio.pdf', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Skills Detected:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: ['Python', 'Problem Solving', 'Data Structures', 'Software Development']
                  .map((skill) => Chip(label: Text(skill), backgroundColor: Colors.green[50])).toList(),
            ),
            const SizedBox(height: 24),
            const Center(
              child: Column(
                children: [
                  Text('Portfolio Score', style: TextStyle(fontSize: 16, color: Colors.grey)),
                  Text('85/100', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Strengths'),
            const BulletItem(text: 'Clean project descriptions'),
            const BulletItem(text: 'Strong Python foundation'),
            const BulletItem(text: 'Good technical presentation'),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Improvement Areas'),
            const BulletItem(text: 'More advanced projects'),
            const BulletItem(text: 'GitHub activity'),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00C853), foregroundColor: Colors.white),
                child: const Text('Generate Trust Score'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
