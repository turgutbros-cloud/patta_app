import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:patta_shop/features/auth/controllers/auth_controller.dart';
import 'package:patta_shop/core/routes/app_routes.dart';
import 'package:patta_shop/features/user/screens/user_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  bool isLogin = true;
  bool rememberMe = false;
  bool acceptTerms = false;
  bool obscurePassword = true;
  bool isLoading = false;
  bool showExpansion = false;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final mobileController = TextEditingController();

  late AnimationController _titleAnimationController;
  late AnimationController _formAnimationController;
  late AnimationController _buttonAnimationController;
  late AnimationController _expansionAnimationController;

  @override
  void initState() {
    super.initState();

    // Title animation
    _titleAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Form fields animation (for signup fields appearing/disappearing)
    _formAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    // Button animation
    _buttonAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Expansion animation (for screen transition)
    _expansionAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _titleAnimationController.forward();
    _buttonAnimationController.forward();
  }

  @override
  void dispose() {
    _titleAnimationController.dispose();
    _formAnimationController.dispose();
    _buttonAnimationController.dispose();
    _expansionAnimationController.dispose();
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  void toggleAuthMode() {
    // Reset and replay animations
    _titleAnimationController.reset();
    _titleAnimationController.forward();

    _buttonAnimationController.reset();
    _buttonAnimationController.forward();

    if (isLogin) {
      // Going to signup - show fields
      _formAnimationController.forward();
    } else {
      // Going to login - hide fields
      _formAnimationController.reverse();
    }

    setState(() {
      isLogin = !isLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    // Logo
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFF5B7FFF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.directions_bike_rounded,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Title with animation
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.15),
                              end: Offset.zero,
                            ).animate(CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutCubic,
                            )),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        key: ValueKey(isLogin),
                        children: [
                          Text(
                            isLogin ? 'Hey Rider,' : 'Hey,',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            isLogin ? 'Welcome Back!' : 'Nice to see you!',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        isLogin
                            ? 'Login with your credentials to access your account'
                            : 'Please provide following details to create your account',
                        key: ValueKey(isLogin),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Form Fields with staggered animation
                    Column(
                      children: [
                        // Full Name (only for signup)
                        _buildAnimatedField(
                          controller: fullNameController,
                          icon: Icons.person_outline,
                          hint: 'Full Name*',
                          delay: 0,
                        ),
                        // Mobile Number (only for signup)
                        _buildAnimatedField(
                          controller: mobileController,
                          icon: Icons.phone_outlined,
                          hint: 'Mobile Number*',
                          keyboardType: TextInputType.phone,
                          delay: 50,
                        ),
                        // Email (always visible)
                        _buildTextField(
                          controller: emailController,
                          icon: Icons.email_outlined,
                          hint: 'Email*',
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        // Password (always visible)
                        _buildTextField(
                          controller: passwordController,
                          icon: Icons.lock_outline,
                          hint: 'Password*',
                          obscureText: obscurePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: Colors.grey,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                obscurePassword = !obscurePassword;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                    // Remember Me / Terms & Conditions with smooth transition
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      switchInCurve: Curves.easeInOut,
                      switchOutCurve: Curves.easeInOut,
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.1),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: isLogin
                          ? _buildRememberMe()
                          : _buildTermsCheckbox(),
                    ),
                    const SizedBox(height: 80), // Space for floating button
                    // Toggle between Login and Signup
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: Row(
                        key: ValueKey(isLogin),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isLogin
                                ? "Don't have an account? "
                                : "Already have an account? ",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: toggleAuthMode,
                            child: Text(
                              isLogin ? 'Signup' : 'Login',
                              style: const TextStyle(
                                color: Color(0xFF5B7FFF),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
          // Floating Action Button at bottom-right
          Positioned(
            bottom: 60,
            right: 24,
            child: FloatingActionButton(
              onPressed: isLoading ? null : _handleAuthAction,
              backgroundColor: const Color(0xFF5B7FFF),
              elevation: 6,
              heroTag: 'authButton',
              child: isLoading
                  ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
                  : const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
          // Expansion overlay for screen transition
          if (showExpansion)
            AnimatedBuilder(
              animation: _expansionAnimationController,
              builder: (context, child) {
                final scale = Tween<double>(
                  begin: 0.0,
                  end: 30.0,
                ).animate(
                  CurvedAnimation(
                    parent: _expansionAnimationController,
                    curve: Curves.easeInOutCubic,
                  ),
                );

                return Positioned(
                  bottom: 60 + 28, // FAB center position
                  right: 24 + 28,  // FAB center position
                  child: Transform.scale(
                    scale: scale.value,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: const BoxDecoration(
                        color: Color(0xFF5B7FFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  Future<void> _handleAuthAction() async {
    setState(() {
      isLoading = true;
    });

    // Show loading animation for at least 500ms
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      if (isLogin) {
        final auth = Get.find<AuthController>();
        final email = emailController.text.trim();
        final password = passwordController.text.trim();

        // Basit validation
        if (email.isEmpty || password.isEmpty) {
          setState(() {
            isLoading = false;
          });
          Get.snackbar(
            'Error',
            'Email ve şifre gerekli',
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
          return;
        }

        // Login denemesi
        final success = await auth.login(
          email,
          password,
          rememberMe: rememberMe, // 👈 KRİTİK SATIR
          redirectTo: Get.arguments?['redirectTo'] as String?,
        );


        if (!success && mounted) {
          setState(() {
            isLoading = false;
          });
          Get.snackbar(
            'Error',
            'Login failed',
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
        } else if (success && mounted) {
          // Login başarılı - expansion animation göster
          setState(() {
            showExpansion = true;
          });

          await _expansionAnimationController.forward();

          // Navigate to UserScreen with custom transition
          if (mounted) {
            Navigator.of(context).pushReplacement(
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) {
                  // UserScreen import edilmeli: import 'package:patta_shop/features/user/screens/user_screen.dart';
                  return FadeTransition(
                    opacity: animation,
                    child: const UserScreen(), // UserScreen'i import et
                  );
                },
                transitionDuration: const Duration(milliseconds: 300),
              ),
            );
          }
        }
      } else {
        // signup logic
        setState(() {
          isLoading = false;
        });
        Get.snackbar(
          'Info',
          'Signup henüz bağlanmadı',
          backgroundColor: Colors.blueAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
        Get.snackbar(
          'Error',
          'Bir hata oluştu: $e',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    }
  }

  // Animated field that appears/disappears smoothly
  Widget _buildAnimatedField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    TextInputType? keyboardType,
    int delay = 0,
  }) {
    return AnimatedBuilder(
      animation: _formAnimationController,
      builder: (context, child) {
        final delayedAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: _formAnimationController,
            curve: Interval(
              delay / 400.0,
              1.0,
              curve: Curves.easeOutCubic,
            ),
          ),
        );

        return SizeTransition(
          sizeFactor: CurvedAnimation(
            parent: _formAnimationController,
            curve: Curves.easeInOutCubic,
          ),
          child: FadeTransition(
            opacity: delayedAnimation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, -0.3),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: _formAnimationController,
                  curve: Curves.easeOutCubic,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _buildTextField(
                  controller: controller,
                  icon: icon,
                  hint: hint,
                  keyboardType: keyboardType,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    required String hint,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey[500],
            fontSize: 14,
          ),
          prefixIcon: Icon(
            icon,
            color: Colors.grey[500],
            size: 20,
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildRememberMe() {
    return Row(
      key: const ValueKey('remember'),
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: rememberMe,
            onChanged: (value) {
              setState(() {
                rememberMe = value ?? false;
              });
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            activeColor: const Color(0xFF5B7FFF),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Remember Me',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            print('Forgot password tapped');
          },
          child: const Text(
            'Forgot Password?',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF5B7FFF),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      key: const ValueKey('terms'),
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: acceptTerms,
            onChanged: (value) {
              setState(() {
                acceptTerms = value ?? false;
              });
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            activeColor: const Color(0xFF5B7FFF),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                acceptTerms = !acceptTerms;
              });
            },
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                children: const [
                  TextSpan(text: 'I accept the '),
                  TextSpan(
                    text: 'Terms & Conditions',
                    style: TextStyle(
                      color: Color(0xFF5B7FFF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
