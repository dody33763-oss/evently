import 'dart:async';
import 'package:flutter/material.dart';
import 'personalize_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = 'splash';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), _navigateToNext);
  }

  void _navigateToNext() {
    if (mounted) {
      _timer?.cancel();
      Navigator.pushReplacementNamed(context, PersonalizeScreen.routeName);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F8),
      body: GestureDetector(
        onTap: _navigateToNext,
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              // Center Logo EVENTLY
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 220,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Text(
                      'EVENTLY',
                      style: TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4.0,
                        color: Color(0xFF5669FF),
                      ),
                    );
                  },
                ),
              ),
              const Spacer(),
              // Bottom Branding: ROUTE & Supervised by Mohamed Nabil
              Padding(
                padding: const EdgeInsets.only(bottom: 28.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/route_logo.png',
                      height: 30,
                      errorBuilder: (context, error, stackTrace) {
                        return const Text(
                          'ROUTE',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF002554),
                            letterSpacing: 3.0,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Supervised by Mohamed Nabil',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6C757D),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
