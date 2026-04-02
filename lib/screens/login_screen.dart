import 'package:flutter/material.dart';
import '../core/utils/theme.dart';
import 'signup_screen.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _ctrl.forward();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) return;
    setState(() => _loading = true);
    // TODO: Firebase auth here
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _loading = false);
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const MainScreen(),
          transitionsBuilder: (_, a, __, c) => FadeTransition(opacity: a, child: c),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background orbs
          Positioned(top: -80, right: -60, child: _glowOrb(AppTheme.glowGold, 180)),
          Positioned(bottom: 100, left: -80, child: _glowOrb(AppTheme.glowGreen, 140)),
          Positioned(bottom: -40, right: 40, child: _glowOrb(const Color(0x226366F1), 120)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Form(
                  key: _formKey,
                  child: SlideTransition(
                    position: _slide,
                    child: FadeTransition(
                      opacity: _ctrl,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Header
                          const Icon(Icons.auto_awesome, size: 50, color: AppTheme.primaryGold),
                          const SizedBox(height: 16),
                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: 32, fontWeight: FontWeight.w800,
                              color: AppTheme.textPrimary, letterSpacing: -0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Sign in to continue your journey',
                            style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 40),
                          // Form
                          _field('Email', 'you@email.com', Icons.email_outlined, _emailCtrl),
                          const SizedBox(height: 16),
                          _field('Password', '', Icons.lock_outlined, _passCtrl, obscure: true),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text('Forgot password?', style: TextStyle(color: AppTheme.primaryGold, fontSize: 13)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Button
                          ElevatedButton(
                            onPressed: _loading ? null : _login,
                            child: _loading
                                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2.5, color: AppTheme.backgroundDark))
                                : const Text('Sign In'),
                          ),
                          const SizedBox(height: 32),
                          // Sign up link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Don't have an account? ", style: TextStyle(color: AppTheme.textMuted)),
                              GestureDetector(
                                onTap: () => Navigator.push(context, _slideRight()),
                                child: Text('Sign Up', style: TextStyle(color: AppTheme.primaryGold, fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, String hint, IconData icon, TextEditingController ctrl, {bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: TextFormField(
            controller: ctrl,
            obscureText: obscure,
            style: const TextStyle(color: AppTheme.textPrimary),
            keyboardType: obscure ? null : TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppTheme.textMuted.withOpacity(0.6)),
              prefixIcon: Icon(icon, color: AppTheme.primaryGold.withOpacity(0.6), size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              filled: true,
              fillColor: const Color(0xCC1E293B),
            ),
            validator: (v) {
              if (v == null || v.isEmpty) return 'Required';
              if (obscure) return v.length < 6 ? 'Min 6 characters' : null;
              return v.contains('@') ? null : 'Enter valid email';
            },
          ),
        ),
      ],
    );
  }

  Widget _glowOrb(Color color, double size) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  PageRouteBuilder _slideRight() {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => const SignupScreen(),
      transitionsBuilder: (_, a, __, c) => SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(a),
        child: c,
      ),
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}
