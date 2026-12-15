import 'package:flutter/material.dart';
import 'main.dart';

class ForgetPasswordScreen extends StatefulWidget {
  static const String routeName = 'forget_password';

  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myApp = MyApp.of(context);
    final isEnglish = myApp?.isEnglish ?? true;
    final isDarkMode = myApp?.isDarkMode ?? false;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isEnglish ? 'Forget Password' : 'نسيت كلمة المرور',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : const Color(0xFF1C1C1C),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Smartwatch Settings Illustration (change-setting.png)
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/images/change-setting.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.settings_rounded,
                        size: 160,
                        color: Color(0xFF5669FF),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Email Input Field
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
                decoration: InputDecoration(
                  hintText: isEnglish ? 'Enter your email' : 'أدخل بريدك الإلكتروني',
                  hintStyle: TextStyle(
                    color: isDarkMode ? Colors.grey[500] : const Color(0xFF7B7B7B),
                  ),
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: Color(0xFF7B7B7B),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFF7B7B7B)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: isDarkMode ? Colors.grey[700]! : const Color(0xFF7B7B7B),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: Color(0xFF5669FF),
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Reset password Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isEnglish
                              ? 'Password reset link sent to your email!'
                              : 'تم إرسال رابط إعادة ضبط كلمة المرور إلى بريدك الإلكتروني!',
                        ),
                        backgroundColor: const Color(0xFF5669FF),
                      ),
                    );
                    Navigator.pop(context);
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
                    isEnglish ? 'Reset password' : 'إعادة ضبط كلمة المرور',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
