import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../constants/design_system.dart';
import '../core/repositories/service_locator.dart';
import 'signup_screen.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _errorMessage = '';
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    setState(() {
      _errorMessage = '';
      _isLoading = true;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Please fill in all fields';
        _isLoading = false;
      });
      return;
    }

    if (!Validators.isValidEmail(email)) {
      setState(() {
        _errorMessage = 'Please enter a valid email';
        _isLoading = false;
      });
      return;
    }

    try {
      await authRepository.signIn(email: email, password: password);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppDesign.bgPrimary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDesign.spacingXxl,
              vertical: AppDesign.spacingLg,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo & Title Section
                  Center(
                    child: Column(
                      children: [
                        // Logo Container
                        Container(
                          padding: const EdgeInsets.all(AppDesign.spacingMd),
                          decoration: BoxDecoration(
                            color: AppDesign.accentCyan.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(
                              AppDesign.radiusLg,
                            ),
                          ),
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: AppDesign.cyanGradient,
                              borderRadius: BorderRadius.circular(
                                AppDesign.radiusMd,
                              ),
                              boxShadow: AppDesign.shadowMd,
                            ),
                            child: const Icon(
                              Icons.quiz,
                              size: 32,
                              color: AppDesign.textWhite,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppDesign.spacingXl),
                        Text('QuizMaster', style: AppDesign.heading1),
                        const SizedBox(height: AppDesign.spacingSm),
                        Text(
                          'Test your knowledge and compete',
                          style: AppDesign.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDesign.spacingXxl),

                  // Form Card
                  Container(
                    decoration: AppDesign.cardDecoration(),
                    padding: const EdgeInsets.all(AppDesign.spacingXl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Error Message
                        if (_errorMessage.isNotEmpty) ...[
                          Container(
                            padding: const EdgeInsets.all(AppDesign.spacingMd),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(
                                AppDesign.radiusSm,
                              ),
                              border: Border.all(
                                color: Colors.red.withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 18,
                                ),
                                const SizedBox(width: AppDesign.spacingSm),
                                Expanded(
                                  child: Text(
                                    _errorMessage,
                                    style: AppDesign.bodySmall.copyWith(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppDesign.spacingMd),
                        ],

                        // Email Field
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          enabled: !_isLoading,
                          decoration:
                              AppDesign.inputDecoration(
                                label: 'Email Address',
                                hint: 'you@example.com',
                              ).copyWith(
                                prefixIcon: const Icon(Icons.email_outlined),
                              ),
                          style: AppDesign.bodyRegular,
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

                        // Password Field
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          enabled: !_isLoading,
                          decoration:
                              AppDesign.inputDecoration(
                                label: 'Password',
                                hint: 'Enter your password',
                              ).copyWith(
                                prefixIcon: const Icon(Icons.lock_outlined),
                              ),
                          style: AppDesign.bodyRegular,
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

                        // Forgot Password Link
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _isLoading ? null : () {},
                            child: Text(
                              'Forgot password?',
                              style: AppDesign.bodySmall.copyWith(
                                color: AppDesign.accentCyan,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppDesign.spacingXl),

                        // Login Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _handleLogin,
                          style: AppDesign.primaryButtonStyle.copyWith(
                            padding: MaterialStateProperty.all(
                              const EdgeInsets.symmetric(
                                vertical: AppDesign.spacingLg,
                              ),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppDesign.textWhite,
                                    ),
                                  ),
                                )
                              : Text('Sign In', style: AppDesign.label),
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

                        // Sign Up Link
                        Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Don't have an account? ",
                                  style: AppDesign.bodySmall,
                                ),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: _isLoading
                                        ? null
                                        : () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const SignUpScreen(),
                                              ),
                                            );
                                          },
                                    child: Text(
                                      'Create account',
                                      style: AppDesign.bodySmall.copyWith(
                                        color: AppDesign.accentCyan,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
