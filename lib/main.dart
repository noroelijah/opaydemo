import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/student_dashboard.dart';
import 'screens/portfolio_analysis.dart';
import 'screens/freelancer_profile.dart';
import 'screens/escrow_screen.dart';
import 'screens/payment_released_screen.dart';

void main() {
  runApp(const SkillVerifyApp());
}

class SkillVerifyApp extends StatelessWidget {
  const SkillVerifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillVerify',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00C853), // OPay Green
          primary: const Color(0xFF00C853),
        ),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _nextPage() {
    if (_currentPage < 5) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
        },
        children: const [
          WelcomeScreen(),
          StudentDashboard(),
          PortfolioAnalysis(),
          FreelancerProfile(),
          EscrowScreen(),
          PaymentReleasedScreen(),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: _currentPage > 0 
                ? () => _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut)
                : null,
              child: const Text('Back'),
            ),
            Text('Screen ${_currentPage + 1} of 6'),
            TextButton(
              onPressed: _currentPage < 5 ? _nextPage : null,
              child: const Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}
