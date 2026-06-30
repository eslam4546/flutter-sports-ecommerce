// lib/features/auth/screens/SignupScreen.dart
import 'package:flutter/material.dart';
import '../../../../core/theme/AppColors.dart';
import '../../../widgets/AppBottomScreens.dart';
import '../../../widgets/AppTextFiled.dart';
import '../../../widgets/CheckboxWidget.dart';
import '../../main_navigation/screens/MainNavigationScreen.dart';
import 'LoginScreen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopHeader(context),
            _buildSignupForm(context),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////// widgets methods ////////////////////////////////////////////////////////////////////////////////////////////////////////

  // --- بناء القسم العلوي الملون ---
  Widget _buildTopHeader(BuildContext context) {
    return Container(
      height: 240,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.primaryColor,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 24),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ),
          const Spacer(),
          Text(
            'Get started',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Create Account',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              fontFamily: 'Georgia',
            ),
          ),
        ],
      ),
    );
  }

  // --- بناء نموذج إنشاء الحساب السفلي ---
  Widget _buildSignupForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          const SizedBox(height: 32),
          _buildInputLabel('Full name'),
          const App_text_filed(icon: Icons.person_outline, hint: "Eslam Hany"),
          const SizedBox(height: 16),
          _buildInputLabel('Email address'),
          const App_text_filed(icon: Icons.email_outlined, hint: "student@flutter.dev"),
          const SizedBox(height: 16),
          _buildInputLabel('Password'),
          const App_text_filed(icon: Icons.lock_outline, hint: "••••••••••••"),
          const SizedBox(height: 24),
          const CustomCheckboxWidget(
            text: "I agree to the Terms of Service and Privacy Policy",
          ),
          const SizedBox(height: 32),
          AppButtonAuth(
            text: 'Sign Up',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
              );
            },
          ),
          const SizedBox(height: 24),
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
            child: const Text(
              "Already have an account? Login",
              style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- دالة مساعدة لبناء عناوين الحقول ---
  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          label,
          style: const TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}