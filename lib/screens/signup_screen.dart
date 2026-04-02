import 'package:flutter/material.dart';
import '../core/utils/theme.dart';
import 'main_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _ctrl.forward();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // TODO: Firebase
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
          Positioned(top: -60, left: -60, child: _orb(AppTheme.glowGold, 160)),
          Positioned(bottom: 80, right: -80, child: _orb(AppTheme.glowGreen, 130)),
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
                          const Icon(Icons.auto_awesome, size: 45, color: AppTheme.primaryGold),
                          const SizedBox(height: 16),
                          const Text('Create Account',
                              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                          const SizedBox(height: 8),
                          Text('Begin your journey with Noor AI',
                              style: TextStyle(fontSize: 15, color: AppTheme.textSecondary)),
                          const SizedBox(height: 32),
                          _formField('Full Name', 'Your name', Icons.person_outlined, _nameCtrl, TextInputType.name),
                          const SizedBox(height: 14),
                          _formField('Email', 'you@email.com', Icons.email_outlined, _emailCtrl, TextInputType.emailAddress),
                          const SizedBox(height: 14),
                          _formField('Password', 'Min 6 characters', Icons.lock_outlined, _passCtrl, TextInputType.visiblePassword, obscure: true),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _loading ? null : _signup,
                            child: _loading
                                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2.5, color: AppTheme.backgroundDark))
                                : const Text('Create Account'),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Already have an account? ', style: TextStyle(color: AppTheme.textMuted)),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Text('Sign In', style: TextStyle(color: AppTheme.primaryGold, fontWeight: FontWeight.w700)),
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

  Widget _formField(String label, String hint, IconData icon, TextEditingController ctrl, TextInputType type, {bool obscure = false}) {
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
            keyboardType: type,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: AppTheme.textMuted.withOpacity(0.6)),
              prefixIcon: Icon(icon, color: AppTheme.primaryGold.withOpacity(0.6), size: 20),
              border: InputBorder.none,
              filled: true,
              fillColor: const Color(0xCC1E293B),
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            ),
            validator: (v) {
              if (v == null || v.isEmpty) return 'Required';
              if (obscure && v.length < 6) return 'Min 6 characters';
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _orb(Color color, double size) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }
}
