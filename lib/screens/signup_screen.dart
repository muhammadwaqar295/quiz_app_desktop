import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../constants/design_system.dart';
import '../core/repositories/service_locator.dart';
import 'main_navigation_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  String _errorMessage = '';
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    setState(() {
      _errorMessage = '';
      _isLoading = true;
    });

    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();
      final confirmPassword = _confirmPasswordController.text.trim();
      final name = _nameController.text.trim();

      // Validation checks
      if (email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty ||
          name.isEmpty) {
        throw Exception('Please fill in all fields');
      }

      if (!Validators.isValidEmail(email)) {
        throw Exception('Please enter a valid email address');
      }

      if (password != confirmPassword) {
        throw Exception('Passwords do not match');
      }

      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }

      // Attempt sign up
      final newUser = await authRepository.signUp(
        email: email,
        password: password,
        displayName: name,
      );

      if (!mounted) return;

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account created successfully! Welcome ${newUser.displayName}',
            style: AppDesign.bodyRegular.copyWith(color: Colors.white),
          ),
          backgroundColor: AppDesign.accentCyan,
          behavior: SnackBarBehavior.fixed,
          duration: const Duration(seconds: 2),
        ),
      );

      // Clear fields and navigate
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      _nameController.clear();

      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
      );
    } catch (e) {
      String errorMsg = e.toString();
      // Clean up error message
      if (errorMsg.startsWith('Exception: ')) {
        errorMsg = errorMsg.replaceFirst('Exception: ', '');
      }

      if (mounted) {
        setState(() {
          _errorMessage = errorMsg;
          _isLoading = false;
        });
      }

      debugPrint('Signup error: $errorMsg');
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
                        Text('Create Account', style: AppDesign.heading1),
                        const SizedBox(height: AppDesign.spacingSm),
                        Text(
                          'Join QuizMaster and start learning',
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

                        // Full Name Field
                        TextField(
                          controller: _nameController,
                          enabled: !_isLoading,
                          decoration:
                              AppDesign.inputDecoration(
                                label: 'Full Name',
                                hint: 'John Doe',
                              ).copyWith(
                                prefixIcon: const Icon(Icons.person_outline),
                              ),
                          style: AppDesign.bodyRegular,
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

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
                                hint: 'Min. 6 characters',
                              ).copyWith(
                                prefixIcon: const Icon(Icons.lock_outlined),
                              ),
                          style: AppDesign.bodyRegular,
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

                        // Confirm Password Field
                        TextField(
                          controller: _confirmPasswordController,
                          obscureText: true,
                          enabled: !_isLoading,
                          decoration:
                              AppDesign.inputDecoration(
                                label: 'Confirm Password',
                                hint: 'Re-enter your password',
                              ).copyWith(
                                prefixIcon: const Icon(Icons.lock_outlined),
                              ),
                          style: AppDesign.bodyRegular,
                        ),
                        const SizedBox(height: AppDesign.spacingXl),

                        // Sign Up Button
                        ElevatedButton(
                          onPressed: _isLoading ? null : _handleSignUp,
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
                              : Text('Create Account', style: AppDesign.label),
                        ),
                        const SizedBox(height: AppDesign.spacingMd),

                        // Login Link
                        Center(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Already have an account? ',
                                  style: AppDesign.bodySmall,
                                ),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: _isLoading
                                        ? null
                                        : () => Navigator.pop(context),
                                    child: Text(
                                      'Sign in',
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
