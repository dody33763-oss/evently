import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'main.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, String>> _pagesEn = [
    {
      'title': 'Find Events That Inspire You',
      'description':
          'Dive into a world of events crafted to fit your unique interests. Whether you\'re into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.',
      'image': 'assets/images/cat_chef.png',
    },
    {
      'title': 'Effortless Event Planning',
      'description':
          'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we\'ve got you covered. Plan with ease and focus on what matters - creating an unforgettable experience for you and your guests.',
      'image': 'assets/images/effortless_planning.png',
    },
    {
      'title': 'Connect with Friends & Share Moments',
      'description':
          'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
      'image': 'assets/images/connect_friends.png',
    },
  ];

  final List<Map<String, String>> _pagesAr = [
    {
      'title': 'اكتشف الفعاليات التي تلهمك',
      'description':
          'انغمس في عالم من الفعاليات المصممة لتناسب اهتماماتك الفريدة. سواء كنت تهتم بالموسيقى الحية، أو ورش العمل الفنية، أو التواصل المهني، أو اكتشاف تجارب جديدة، فلدينا شيء للجميع. ستساعدك توصياتنا على الاستكشاف والتواصل والاستفادة من كل فرصة حولك.',
      'image': 'assets/images/cat_chef.png',
    },
    {
      'title': 'تخطيط بسيط وسهل للفعاليات',
      'description':
          'تخلص من متاعب تنظيم الفعاليات باستخدام أدوات التخطيط الشاملة لدينا. من إعداد الدعوات وإدارة تأكيدات الحضور إلى جدولة التذكيرات وتنسيق التفاصيل، لقد قمنا بتغطية كل شيء. ركز على ما يهم - خلق تجربة لا تُنسى لك وضيوفك.',
      'image': 'assets/images/effortless_planning.png',
    },
    {
      'title': 'تواصل مع الأصدقاء وشارك اللحظات',
      'description':
          'اجعل كل فعالية ذكرى لا تُنسى من خلال مشاركة التجربة مع الآخرين. تتيح لك منصتنا دعوة الأصدقاء، وإبقاء الجميع على اطلاع، والاحتفال باللحظات معاً. التقط الحماس وشاركه مع شبكتك لتعيش أجمل اللحظات من جديد.',
      'image': 'assets/images/connect_friends.png',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finishOnboarding() {
    Navigator.pushReplacementNamed(context, LoginScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;
    final pages = isEnglish ? _pagesEn : _pagesAr;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header with Back Button, EVENTLY Logo & Skip Button
              Stack(
                alignment: Alignment.center,
                children: [
                  if (_currentIndex > 0)
                    Positioned(
                      left: 0,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF5669FF)),
                        onPressed: _previousPage,
                      ),
                    ),
                  const Center(
                    child: Text(
                      'EVENTLY',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3.0,
                        color: Color(0xFF5669FF),
                      ),
                    ),
                  ),
                  if (_currentIndex < pages.length - 1)
                    Positioned(
                      right: 0,
                      child: TextButton(
                        onPressed: _finishOnboarding,
                        child: Text(
                          isEnglish ? 'Skip' : 'تخطي',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5669FF),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              // PageView for Illustration & Page Content
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = pages[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Illustration Image
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              item['image']!,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.event_available_rounded,
                                  size: 140,
                                  color: Color(0xFF5669FF),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Dots Indicator
                        Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              pages.length,
                              (dotIndex) => AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                height: 8,
                                width: _currentIndex == dotIndex ? 24 : 8,
                                decoration: BoxDecoration(
                                  color: _currentIndex == dotIndex
                                      ? const Color(0xFF5669FF)
                                      : Colors.grey.shade400,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Page Title
                        Text(
                          item['title']!,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Page Description
                        Text(
                          item['description']!,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: isDarkMode ? Colors.grey[400] : const Color(0xFF6C757D),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
              ),
              // Next / Get Started Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5669FF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentIndex == pages.length - 1
                        ? (isEnglish ? 'Get started' : 'البدء الآن')
                        : (isEnglish ? 'Next' : 'التالي'),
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
  }
}
