import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'main.dart';

class ProfileScreen extends StatefulWidget {
  static const String routeName = 'profile';

  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // User Avatar Circle (ROUTE Logo)
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color(0xFF002554),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/images/route_logo.png',
                    width: 60,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text(
                        'ROUTE',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2.0,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // User Name
              Text(
                'John Safwat',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(height: 4),
              // User Email
              Text(
                'johnsafwat.route@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  color: isDarkMode ? Colors.grey[400] : const Color(0xFF6C757D),
                ),
              ),
              const SizedBox(height: 32),

              // Interactive Option 1: Dark Mode
              Container(
                margin: const EdgeInsets.only(bottom: 16.0),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isDarkMode
                        ? Colors.grey[800]!
                        : Colors.grey.shade300,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEnglish ? 'Dark mode' : 'الوضع الداكن',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                      ),
                    ),
                    Switch(
                      value: isDarkMode,
                      activeColor: const Color(0xFF5669FF),
                      onChanged: (value) {
                        myApp?.toggleTheme(value);
                      },
                    ),
                  ],
                ),
              ),

              // Interactive Option 2: Language
              InkWell(
                onTap: () {
                  myApp?.toggleLanguage(!isEnglish);
                },
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 16.0),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDarkMode
                          ? Colors.grey[800]!
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isEnglish ? 'Language' : 'اللغة',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            isEnglish ? 'English' : 'العربية',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF5669FF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 18,
                            color: Color(0xFF5669FF),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Interactive Option 3: Logout
              InkWell(
                onTap: () {
                  Navigator.pushReplacementNamed(
                      context, LoginScreen.routeName);
                },
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 16.0),
                  decoration: BoxDecoration(
                    color: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isDarkMode
                          ? Colors.grey[800]!
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isEnglish ? 'Logout' : 'تسجيل الخروج',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                      ),
                      const Icon(
                        Icons.logout_rounded,
                        size: 22,
                        color: Colors.redAccent,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),
              // Options Image Asset (options.png)
              Center(
                child: Image.asset(
                  'assets/images/options.png',
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
