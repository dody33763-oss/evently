import 'package:flutter/material.dart';
import 'main.dart';
import 'onboarding_screen.dart';

class PersonalizeScreen extends StatefulWidget {
  static const String routeName = 'personalize';

  const PersonalizeScreen({super.key});

  @override
  State<PersonalizeScreen> createState() => _PersonalizeScreenState();
}

class _PersonalizeScreenState extends State<PersonalizeScreen> {
  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32.0,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Center: EVENTLY Header
                      const Center(
                        child: Text(
                          'EVENTLY',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 3.0,
                            color: Color(0xFF5669FF),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Center Illustration Image
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Center(
                            child: Image.asset(
                              'assets/images/being_creative.png',
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/images/illustration.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.palette_outlined,
                                      size: 140,
                                      color: Color(0xFF5669FF),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Title
                      Text(
                        isEnglish ? 'Personalize Your Experience' : 'خصص تجربتك',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Subtitle
                      Text(
                        isEnglish
                            ? 'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.'
                            : 'اختر المظهر واللغة المفضلة لديك للبدء بتجربة مريحة ومخصصة تناسب أسلوبك.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: isDarkMode ? Colors.grey[400] : const Color(0xFF6C757D),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Language Selector Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isEnglish ? 'Language' : 'اللغة',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5669FF),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildToggleButton(
                                  label: 'English',
                                  isSelected: isEnglish,
                                  onTap: () => myApp?.toggleLanguage(true),
                                ),
                                _buildToggleButton(
                                  label: 'Arabic',
                                  isSelected: !isEnglish,
                                  onTap: () => myApp?.toggleLanguage(false),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Theme Selector Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isEnglish ? 'Theme' : 'المظهر',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5669FF),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: isDarkMode ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildThemeIconButton(
                                  icon: Icons.wb_sunny_rounded,
                                  isSelected: !isDarkMode,
                                  onTap: () => myApp?.toggleTheme(false),
                                ),
                                _buildThemeIconButton(
                                  icon: Icons.nightlight_round,
                                  isSelected: isDarkMode,
                                  onTap: () => myApp?.toggleTheme(true),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Let's Start Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              OnboardingScreen.routeName,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5669FF),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            isEnglish ? "Let's start" : "إبدأ الآن",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildToggleButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5669FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : const Color(0xFF5669FF),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeIconButton({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5669FF) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: isSelected ? Colors.white : const Color(0xFF5669FF),
        ),
      ),
    );
  }
}
