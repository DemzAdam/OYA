import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/user_service.dart';
import '../services/app_state.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _showPhoneForm = false;
  bool _showPassword = false;
  bool _loading = false;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  String _countryCode = '+227';

  final _countryCodes = [
    {'flag': 'NE', 'code': '+227'},
    {'flag': 'BJ', 'code': '+229'},
    {'flag': 'BF', 'code': '+226'},
    {'flag': 'CI', 'code': '+225'},
    {'flag': 'SN', 'code': '+221'},
    {'flag': 'ML', 'code': '+223'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit(BuildContext context) async {
    if (_showPhoneForm) {
      if (_nameController.text.isEmpty || _phoneController.text.isEmpty) {
        _showError(context, 'Please fill in all fields');
        return;
      }
    } else {
      if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
        _showError(context, 'Please fill in all fields');
        return;
      }
    }
    setState(() => _loading = true);
    try {
      final userService = UserService();
      final user = await userService.createUser(
        name: _nameController.text.trim(),
        email: _showPhoneForm ? null : _emailController.text.trim(),
        phone: _showPhoneForm ? (_countryCode + _phoneController.text.trim()) : null,
      );
      if (!context.mounted) return;
      // Persist session (replaces localStorage.setItem)
      await context.read<AppState>().login(
        userId: user.id,
        name: user.name,
        email: user.email,
        phone: user.phone,
      );
      context.go('/onboarding');
    } catch (e) {
      if (!context.mounted) return;
      _showError(context, 'Failed to create account. Please try again.');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: OyaColors.danger));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Stack(
        children: [
          Positioned(top: 0, left: 0, right: 0, child: Container(height: 300, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEFF6FF), Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter)))),
          Positioned(top: -100, right: -100, child: Container(width: 256, height: 256, decoration: BoxDecoration(color: OyaColors.secondary.withOpacity(0.08), shape: BoxShape.circle))),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => context.go('/'),
                      child: Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: OyaColors.subtle), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)]),
                        child: const Icon(Icons.arrow_back_rounded, color: OyaColors.text, size: 20),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 32),
                        _buildHeroHeader(),
                        const SizedBox(height: 32),
                        _buildSocialButtons(context),
                        const SizedBox(height: 24),
                        _buildDivider(),
                        const SizedBox(height: 24),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: _showPhoneForm ? _buildPhoneForm(context) : _buildEmailForm(context),
                        ),
                        const SizedBox(height: 16),
                        _buildTerms(),
                        const SizedBox(height: 20),
                        _buildSignInLink(context),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [OyaColors.primary, Color(0xFF1D4ED8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: OyaColors.primary.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 24),
        const Text("Let's get started", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: OyaColors.dark)),
        const SizedBox(height: 6),
        const Text('Create your account to access all services', style: TextStyle(fontSize: 15, color: OyaColors.muted)),
      ],
    );
  }

  Widget _buildSocialButtons(BuildContext context) {
    return Column(
      children: [
        // Google
        _SocialButton(
          onTap: () {},
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _GoogleIcon(),
              const SizedBox(width: 12),
              const Text('Continue with Google', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: OyaColors.text)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Phone
        _SocialButton(
          onTap: () => setState(() => _showPhoneForm = !_showPhoneForm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.phone_rounded, color: OyaColors.primary, size: 22),
              const SizedBox(width: 12),
              Text(
                'Continue with Phone Number',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: _showPhoneForm ? OyaColors.primary : OyaColors.text),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: OyaColors.subtle)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('or', style: TextStyle(fontSize: 13, color: Colors.grey[400], fontWeight: FontWeight.w500)),
        ),
        const Expanded(child: Divider(color: OyaColors.subtle)),
      ],
    );
  }

  Widget _buildPhoneForm(BuildContext context) {
    return Column(
      key: const ValueKey('phone'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FormField(label: 'Full Name', controller: _nameController, hint: 'John Doe'),
        const SizedBox(height: 16),
        const Text('Phone Number', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.text)),
        const SizedBox(height: 8),
        Row(
          children: [
            // Country code picker
            GestureDetector(
              onTap: () => _showCodePicker(context),
              child: Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: OyaColors.subtle),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                ),
                child: Row(
                  children: [
                    Text(_countryCodes.firstWhere((c) => c['code'] == _countryCode)['flag']!, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 4),
                    Text(_countryCode, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 4),
                    const Icon(Icons.expand_more_rounded, size: 16, color: OyaColors.muted),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _InputField(controller: _phoneController, hint: 'XX XX XX XX', keyboardType: TextInputType.phone),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _SubmitButton(label: _loading ? 'Creating Account...' : 'Create Account', loading: _loading, onTap: () => _handleSubmit(context)),
      ],
    );
  }

  Widget _buildEmailForm(BuildContext context) {
    return Column(
      key: const ValueKey('email'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FormField(label: 'Full Name', controller: _nameController, hint: 'John Doe'),
        const SizedBox(height: 16),
        _FormField(label: 'Email Address', controller: _emailController, hint: 'your@email.com', keyboardType: TextInputType.emailAddress),
        const SizedBox(height: 16),
        const Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.text)),
        const SizedBox(height: 8),
        Stack(
          alignment: Alignment.centerRight,
          children: [
            _InputField(controller: _passwordController, hint: '••••••••', obscure: !_showPassword),
            Positioned(
              right: 16,
              child: GestureDetector(
                onTap: () => setState(() => _showPassword = !_showPassword),
                child: Icon(_showPassword ? Icons.visibility_off_rounded : Icons.visibility_rounded, color: OyaColors.muted, size: 22),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _SubmitButton(label: _loading ? 'Creating Account...' : 'Create Account', loading: _loading, onTap: () => _handleSubmit(context)),
      ],
    );
  }

  Widget _buildTerms() {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(fontSize: 11, color: OyaColors.muted, height: 1.6),
        children: [
          const TextSpan(text: "By continuing, you agree to OYA's "),
          TextSpan(text: 'Terms of Service', style: const TextStyle(color: OyaColors.primary, fontWeight: FontWeight.w700)),
          const TextSpan(text: ' and '),
          TextSpan(text: 'Privacy Policy', style: const TextStyle(color: OyaColors.primary, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildSignInLink(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, color: OyaColors.text),
          children: [
            const TextSpan(text: 'Already have an account? '),
            WidgetSpan(
              child: GestureDetector(
                onTap: () {},
                child: const Text('Sign In', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: OyaColors.primary)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCodePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(padding: EdgeInsets.all(20), child: Text('Select Country Code', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
          ..._countryCodes.map((c) => ListTile(
            leading: Text(c['flag']!, style: const TextStyle(fontSize: 24)),
            title: Text(c['code']!, style: const TextStyle(fontWeight: FontWeight.w600)),
            selected: c['code'] == _countryCode,
            selectedColor: OyaColors.primary,
            onTap: () { setState(() => _countryCode = c['code']!); Navigator.pop(context); },
          )),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  const _SocialButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: OyaColors.subtle),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: child,
    ),
  );
}

class _FormField extends StatelessWidget {
  final String label, hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  const _FormField({required this.label, required this.hint, required this.controller, this.keyboardType});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.text)),
      const SizedBox(height: 8),
      _InputField(controller: controller, hint: hint, keyboardType: keyboardType),
    ],
  );
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;
  const _InputField({required this.controller, required this.hint, this.obscure = false, this.keyboardType});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscure,
    keyboardType: keyboardType,
    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: OyaColors.dark),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: OyaColors.muted, fontWeight: FontWeight.w400),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: OyaColors.subtle)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: OyaColors.subtle)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: OyaColors.primary, width: 2)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    ),
  );
}

class _SubmitButton extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback onTap;
  const _SubmitButton({required this.label, required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: loading ? null : onTap,
    child: Container(
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [OyaColors.primary, Color(0xFF1D4ED8)]),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: OyaColors.primary.withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading) const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          else ...[
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
          ],
        ],
      ),
    ),
  );
}

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 20, height: 20,
    child: CustomPaint(painter: _GooglePainter()),
  );
}

class _GooglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final path = Path();

    // Simplified Google 'G' icon using colored arcs
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(Rect.fromLTWH(0, 0, size.width, size.height), -0.3, 1.8, true, paint);

    paint.color = const Color(0xFF34A853);
    canvas.drawArc(Rect.fromLTWH(0, 0, size.width, size.height), 1.5, 1.3, true, paint);

    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(Rect.fromLTWH(0, 0, size.width, size.height), 2.8, 1.2, true, paint);

    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(Rect.fromLTWH(0, 0, size.width, size.height), -1.3, 1.0, true, paint);

    // White center circle
    paint.color = Colors.white;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), size.width * 0.35, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
