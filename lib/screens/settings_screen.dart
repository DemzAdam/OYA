import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/language_provider.dart';
import '../services/i18n.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Stack(
        children: [
          // Ambient bg
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(height: 300, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFEFF6FF), Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                    child: Column(
                      children: [
                        _buildProfileCard(context),
                        const SizedBox(height: 24),
                        _buildSection(
                          label: 'ACCOUNT',
                          children: [
                            _SettingsTile(icon: Icons.favorite_rounded, iconColor: const Color(0xFFEF4444), iconBg: const Color(0xFFFEF2F2), title: 'Favorites', onTap: () => context.go('/favorites')),
                            _SettingsTile(icon: Icons.person_rounded, iconColor: OyaColors.primary, iconBg: const Color(0xFFEFF6FF), title: 'Personal Information', onTap: () {}),
                            _SettingsTile(icon: Icons.credit_card_rounded, iconColor: OyaColors.accent, iconBg: const Color(0xFFECFDF5), title: 'Payment Methods', onTap: () {}),
                            _SettingsTile(icon: Icons.location_on_rounded, iconColor: OyaColors.secondary, iconBg: const Color(0xFFFFF7ED), title: 'Saved Addresses', isLast: true, onTap: () {}),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildSection(
                          label: 'PREFERENCES',
                          children: [
                            _SettingsTile(icon: Icons.notifications_rounded, iconColor: OyaColors.violet, iconBg: const Color(0xFFF5F3FF), title: 'Notifications', onTap: () {}),
                            _LanguageTile(),
                            _DarkModeTile(value: _darkMode, onChanged: (v) => setState(() => _darkMode = v)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildSection(
                          label: 'LEGAL & SUPPORT',
                          children: [
                            _SettingsTile(icon: Icons.verified_user_rounded, iconColor: OyaColors.muted, iconBg: OyaColors.subtle, title: 'Privacy Policy', onTap: () {}),
                            _SettingsTile(icon: Icons.description_rounded, iconColor: OyaColors.muted, iconBg: OyaColors.subtle, title: 'Terms of Service', onTap: () {}),
                            _SettingsTile(icon: Icons.help_rounded, iconColor: OyaColors.muted, iconBg: OyaColors.subtle, title: 'Help Center', onTap: () {}),
                            _SettingsTile(
                              icon: Icons.info_rounded,
                              iconColor: OyaColors.muted,
                              iconBg: OyaColors.subtle,
                              title: 'About OYA',
                              trailing: const Text('v1.0.0', style: TextStyle(fontSize: 13, color: OyaColors.muted)),
                              isLast: true,
                              onTap: () {},
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Danger zone
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: const Color(0xFFFEE2E2)),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12)],
                          ),
                          child: _SettingsTile(
                            icon: Icons.logout_rounded,
                            iconColor: const Color(0xFFDC2626),
                            iconBg: const Color(0xFFFEF2F2),
                            title: 'Sign Out',
                            titleColor: const Color(0xFFDC2626),
                            isLast: true,
                            onTap: () => _showSignOutDialog(context),
                          ),
                        ),
                        const SizedBox(height: 80),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.go('/'),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: OyaColors.subtle), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)]),
              child: const Icon(Icons.arrow_back_rounded, color: OyaColors.text, size: 20),
            ),
          ),
          const Expanded(child: Text('Settings', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: OyaColors.dark))),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: OyaTheme.cardDecoration,
      child: Row(
        children: [
          Container(
            width: 64, height: 64,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [OyaColors.primary, Color(0xFF1D4ED8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              shape: BoxShape.circle,
            ),
            child: const Center(child: Text('JD', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800))),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('John Doe', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: OyaColors.dark)),
                SizedBox(height: 2),
                Text('john.doe@email.com', style: TextStyle(fontSize: 13, color: OyaColors.muted)),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: OyaColors.bg, shape: BoxShape.circle),
              child: const Icon(Icons.edit_outlined, color: OyaColors.text, size: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String label, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: OyaColors.muted, letterSpacing: 1)),
        ),
        Container(
          decoration: OyaTheme.cardDecoration,
          child: Column(children: children),
        ),
      ],
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Sign Out', style: TextStyle(fontWeight: FontWeight.w800)),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () { Navigator.pop(context); context.go('/onboarding'); },
            child: const Text('Sign Out', style: TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String title;
  final Color? titleColor;
  final Widget? trailing;
  final bool isLast;
  final VoidCallback onTap;

  const _SettingsTile({required this.icon, required this.iconColor, required this.iconBg, required this.title, this.titleColor, this.trailing, this.isLast = false, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: OyaColors.subtle, width: 1)),
      ),
      child: Row(
        children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle), child: Icon(icon, color: iconColor, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: titleColor ?? OyaColors.dark))),
          trailing ?? Icon(Icons.chevron_right_rounded, color: titleColor?.withOpacity(0.5) ?? OyaColors.muted, size: 22),
        ],
      ),
    ),
  );
}

class _DarkModeTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _DarkModeTile({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        Container(width: 40, height: 40, decoration: const BoxDecoration(color: Color(0xFFECFEFF), shape: BoxShape.circle), child: const Icon(Icons.dark_mode_rounded, color: Color(0xFF0891B2), size: 20)),
        const SizedBox(width: 14),
        const Expanded(child: Text('Dark Mode', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: OyaColors.dark))),
        Switch(value: value, onChanged: onChanged, activeColor: OyaColors.primary),
      ],
    ),
  );
}

/// Provider-aware language tile — reads/writes LanguageProvider
class _LanguageTile extends StatelessWidget {
  const _LanguageTile();

  @override
  Widget build(BuildContext context) {
    final langProvider = context.watch<LanguageProvider>();
    final selectedName = oyaLanguageNames[langProvider.language] ?? 'English';
    return GestureDetector(
      onTap: () => _showLanguagePicker(context, langProvider),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: OyaColors.subtle))),
        child: Row(
          children: [
            Container(width: 40, height: 40, decoration: const BoxDecoration(color: Color(0xFFFFF7ED), shape: BoxShape.circle), child: const Icon(Icons.translate_rounded, color: Color(0xFFF97316), size: 20)),
            const SizedBox(width: 14),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(langProvider.t.language, style: const TextStyle(fontSize: 10, color: OyaColors.muted)),
                const SizedBox(height: 1),
              ],
            )),
            Text(selectedName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: OyaColors.text)),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right_rounded, color: OyaColors.muted, size: 22),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, LanguageProvider langProvider) {
    final langs = OyaLanguage.values;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(langProvider.t.language, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: OyaColors.dark)),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: langs.length,
              itemBuilder: (context, i) {
                final lang = langs[i];
                final name = oyaLanguageNames[lang] ?? '';
                final isSelected = lang == langProvider.language;
                return ListTile(
                  title: Text(name, style: TextStyle(fontWeight: FontWeight.w600, color: isSelected ? OyaColors.primary : OyaColors.dark)),
                  trailing: isSelected ? const Icon(Icons.check_circle_rounded, color: OyaColors.secondary) : null,
                  tileColor: isSelected ? const Color(0xFFFFF7ED) : null,
                  onTap: () {
                    langProvider.setLanguage(lang);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
