import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/user_service.dart';
import '../services/language_provider.dart';
import '../services/app_state.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 1;
  String _selectedLanguage = 'en';
  String _selectedCountry = '';
  final Set<String> _selectedFeatures = {};
  bool _loading = false;

  final _languages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'fr', 'name': 'Français'},
    {'code': 'ar', 'name': 'العربية'},
    {'code': 'sw', 'name': 'Kiswahili'},
    {'code': 'pt', 'name': 'Português'},
    {'code': 'am', 'name': 'አማርኛ'},
    {'code': 'ha', 'name': 'Hausa'},
    {'code': 'yo', 'name': 'Yorùbá'},
    {'code': 'ig', 'name': 'Igbo'},
    {'code': 'zu', 'name': 'isiZulu'},
  ];

  final _countries = [
    'Algeria', 'Angola', 'Benin', 'Botswana', 'Burkina Faso', 'Burundi',
    'Cameroon', 'Cape Verde', 'Central African Republic', 'Chad', 'Comoros',
    'Congo', 'DR Congo', "Côte d'Ivoire", 'Djibouti', 'Egypt',
    'Equatorial Guinea', 'Eritrea', 'Eswatini', 'Ethiopia', 'Gabon',
    'Gambia', 'Ghana', 'Guinea', 'Guinea-Bissau', 'Kenya', 'Lesotho',
    'Liberia', 'Libya', 'Madagascar', 'Malawi', 'Mali', 'Mauritania',
    'Mauritius', 'Morocco', 'Mozambique', 'Namibia', 'Niger', 'Nigeria',
    'Rwanda', 'Senegal', 'Seychelles', 'Sierra Leone', 'Somalia',
    'South Africa', 'South Sudan', 'Sudan', 'Tanzania', 'Togo', 'Tunisia',
    'Uganda', 'Zambia', 'Zimbabwe',
  ];

  final _features = [
    {'id': 'ride-hailing', 'name': 'Ride Hailing', 'icon': '🚗', 'desc': 'Book rides with drivers'},
    {'id': 'food-delivery', 'name': 'Food Delivery', 'icon': '🍔', 'desc': 'Order from restaurants'},
    {'id': 'package-delivery', 'name': 'Package Delivery', 'icon': '📦', 'desc': 'Send packages'},
    {'id': 'marketplace', 'name': 'Marketplace', 'icon': '🛍️', 'desc': 'Buy and sell items'},
  ];


  Future<void> _handleFinish(BuildContext context) async {
    final userId = context.read<AppState>().userId;
    setState(() => _loading = true);
    try {
      if (userId != null) {
        await UserService().completeOnboarding(
          userId: userId,
          preferredLanguage: _selectedLanguage,
          country: _selectedCountry,
          interestedFeatures: _selectedFeatures.toList(),
        );
      }
      // Apply selected language immediately
      if (!context.mounted) return;
      context.read<LanguageProvider>().setLanguage(_selectedLanguage);
      context.go('/');
    } catch (_) {
      // If API fails, still proceed to app
      if (context.mounted) context.go('/');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEFF6FF), Color(0xFFE0E7FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 480),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 32, offset: const Offset(0, 8))],
                ),
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    _buildProgressDots(),
                    const SizedBox(height: 28),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _step == 1 ? _buildLanguageStep() : _step == 2 ? _buildCountryStep() : _buildFeaturesStep(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) => AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: _step == i + 1 ? 32 : 8,
        height: 8,
        decoration: BoxDecoration(
          color: _step == i + 1 ? OyaColors.primary : Colors.grey[300],
          borderRadius: BorderRadius.circular(4),
        ),
      )),
    );
  }

  Widget _buildLanguageStep() {
    return Column(
      key: const ValueKey('lang'),
      children: [
        const Text('🌍', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 16),
        const Text('Choose Your Language', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: OyaColors.dark)),
        const SizedBox(height: 6),
        const Text('Select your preferred app language', style: TextStyle(color: OyaColors.muted)),
        const SizedBox(height: 24),
        SizedBox(
          height: 320,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: _languages.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final lang = _languages[i];
              final isSelected = _selectedLanguage == lang['code'];
              return GestureDetector(
                onTap: () => setState(() => _selectedLanguage = lang['code']!),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFEFF6FF) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isSelected ? OyaColors.primary : Colors.grey[200]!, width: isSelected ? 2 : 1),
                  ),
                  child: Text(lang['name']!, style: TextStyle(fontWeight: FontWeight.w600, color: isSelected ? OyaColors.primary : OyaColors.dark)),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        _ContinueButton(label: 'Continue', onTap: () => setState(() => _step = 2)),
      ],
    );
  }

  Widget _buildCountryStep() {
    return Column(
      key: const ValueKey('country'),
      children: [
        const Text('📍', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 16),
        const Text('Select Your Country', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: OyaColors.dark)),
        const SizedBox(height: 6),
        const Text('Where are you located?', style: TextStyle(color: OyaColors.muted)),
        const SizedBox(height: 24),
        SizedBox(
          height: 320,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: _countries.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final country = _countries[i];
              final isSelected = _selectedCountry == country;
              return GestureDetector(
                onTap: () => setState(() => _selectedCountry = country),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFEFF6FF) : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isSelected ? OyaColors.primary : Colors.grey[200]!, width: isSelected ? 2 : 1),
                  ),
                  child: Text(country, style: TextStyle(fontWeight: FontWeight.w600, color: isSelected ? OyaColors.primary : OyaColors.dark)),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(child: _BackButton(onTap: () => setState(() => _step = 1))),
            const SizedBox(width: 12),
            Expanded(child: _ContinueButton(label: 'Continue', onTap: _selectedCountry.isEmpty ? null : () => setState(() => _step = 3))),
          ],
        ),
      ],
    );
  }

  Widget _buildFeaturesStep() {
    return Column(
      key: const ValueKey('features'),
      children: [
        const Text('✨', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 16),
        const Text('What interests you?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: OyaColors.dark)),
        const SizedBox(height: 6),
        const Text('Select the services you want to use', style: TextStyle(color: OyaColors.muted)),
        const SizedBox(height: 24),
        ...(_features.map((f) {
          final isSelected = _selectedFeatures.contains(f['id']);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onTap: () => setState(() {
                isSelected ? _selectedFeatures.remove(f['id']) : _selectedFeatures.add(f['id']!);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFEFF6FF) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isSelected ? OyaColors.primary : Colors.grey[200]!, width: isSelected ? 2 : 1),
                ),
                child: Row(
                  children: [
                    Text(f['icon']!, style: const TextStyle(fontSize: 30)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(f['name']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: OyaColors.dark)),
                          Text(f['desc']!, style: const TextStyle(fontSize: 12, color: OyaColors.muted)),
                        ],
                      ),
                    ),
                    if (isSelected) const Icon(Icons.check_circle_rounded, color: OyaColors.primary, size: 22),
                  ],
                ),
              ),
            ),
          );
        })),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(child: _BackButton(onTap: () => setState(() => _step = 2))),
            const SizedBox(width: 12),
            Expanded(
              child: _ContinueButton(
                label: _loading ? 'Saving...' : 'Get Started',
                onTap: _selectedFeatures.isEmpty || _loading ? null : () => _handleFinish(context),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ContinueButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  const _ContinueButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: onTap != null ? OyaColors.primary : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: onTap != null ? Colors.white : OyaColors.muted)),
    ),
  );
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(16)),
      child: const Text('Back', textAlign: TextAlign.center, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: OyaColors.text)),
    ),
  );
}
