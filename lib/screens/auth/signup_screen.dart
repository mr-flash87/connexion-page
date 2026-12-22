
import 'package:flutter/material.dart';

import '../../controller/signup_controller.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/social_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final SignupController controller = SignupController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void signup() {
    if (controller.validateForm()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Inscription validée !'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4EF),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 30,
          ),

          child: Form(
            key: controller.formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                const SizedBox(height: 35),

                const Text(
                  'Your journey\nstarts here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF315F43),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Create your account to get started',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 35),

                CustomTextField(
                  hintText: 'Email',
                  icon: Icons.email_outlined,
                  controller: controller.emailController,
                  validator: controller.validateEmail,
                ),

                CustomTextField(
                  hintText: 'Username',
                  icon: Icons.person_outline,
                  controller: controller.usernameController,
                  validator: controller.validateUsername,
                ),

                CustomTextField(
                  hintText: 'Password',
                  icon: Icons.lock_outline,
                  controller: controller.passwordController,
                  obscureText: true,
                  validator: controller.validatePassword,
                ),

                CustomTextField(
                  hintText: 'Confirm password',
                  icon: Icons.lock_outline,
                  controller: controller.confirmPasswordController,
                  obscureText: true,
                  validator: controller.validateConfirmPassword,
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: signup,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF315F43),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Sign up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  children: [
                    const Expanded(child: Divider()),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        'OR',
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialButton(
                      icon: Icons.facebook,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 25),
                    SocialButton(
                      icon: Icons.apple,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 25),
                    SocialButton(
                      icon: Icons.g_mobiledata,
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.black54),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: Color(0xFF315F43),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
