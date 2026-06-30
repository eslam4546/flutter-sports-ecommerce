import 'package:flutter/material.dart';
import 'package:sportshop/features/home/screens/HomeScreen.dart';
import '../../../core/theme/AppColors.dart';
import '../../../widgets/AppBottomScreens.dart';
import '../../../widgets/AppTextFiled.dart';
import '../../main_navigation/screens/MainNavigationScreen.dart';
import 'SignupScreen.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopHeader(context),
            _buildLoginForm(context),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////////////////////////////////////////////////////////// widgets methods ////////////////////////////////////////////////////////////////////////////////////////////////////////

  // --- بناء القسم العلوي الملون ---
  Widget _buildTopHeader(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.backgroundColor,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          const Text(
            'Sport Shop',
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              fontFamily: 'Georgia',
            ),
          ),

          const SizedBox(height: 8),
          Text(
            'Welcome back! Please login.',
            style: TextStyle(

              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          const SizedBox(height: 40),
          const App_text_filed(icon: Icons.email_outlined, hint: "student@flutter.dev"),
          const SizedBox(height: 16),
          const App_text_filed(icon: Icons.lock_outline, hint: "••••••••••••"),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                "Forgot Password?",
                style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 24),
          AppButtonAuth(
            text: 'LOGIN',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
              );
            },
          ),
          const SizedBox(height: 15),
          AppButtonAuth(
            text: 'Sign Up',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SignupScreen()),
              );
            },
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}