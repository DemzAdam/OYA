import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../theme/oya_theme.dart';

class BecomePartnerScreen extends StatelessWidget {
  const BecomePartnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildHeroSection(),
              const SizedBox(height: 28),
              _buildRoleCards(context),
              const SizedBox(height: 24),
              _buildSupportLink(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.go('/'),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: OyaColors.white,
                shape: BoxShape.circle,
                border: Border.all(color: OyaColors.subtle),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
              ),
              child: const Icon(Icons.arrow_back_rounded, color: OyaColors.text, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Text('Partner with OYA', style: OyaTheme.subheadingStyle),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: SizedBox(
          height: 220,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: 'https://images.unsplash.com/photo-1556740758-90de374c12ad?w=1000&q=80',
                fit: BoxFit.cover,
                placeholder: (c, u) => Container(color: OyaColors.subtle),
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xE60F172A)],
                    stops: [0.2, 1.0],
                  ),
                ),
              ),
              // Floating badge top right
              Positioned(
                top: 20, right: 20,
                child: Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                  ),
                  child: const Icon(Icons.handshake_rounded, color: Colors.white, size: 28),
                ),
              ),
              // Content bottom
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.15)),
                        ),
                        child: const Text('EARN MORE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 10),
                      const Text('Work on your\nown terms.', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800, height: 1.2)),
                      const SizedBox(height: 6),
                      const Text('Join thousands of partners earning daily.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCards(BuildContext context) {
    final roles = [
      {
        'title': 'Become a Driver',
        'sub': 'Drive your own car. Pick up passengers & deliver packages. Flexible work.',
        'icon': Icons.drive_eta_rounded,
        'color': OyaColors.primary,
        'bgColor': const Color(0xFFEFF6FF),
        'route': '/register-driver',
      },
      {
        'title': 'Motorcycle Partner',
        'sub': 'Give rides, deliver food or packages. Bike or scooter. Your choice.',
        'icon': Icons.two_wheeler_rounded,
        'color': OyaColors.secondary,
        'bgColor': const Color(0xFFFFF7ED),
        'route': '/register-courier',
      },
      {
        'title': 'Restaurant or Store',
        'sub': 'Grow your business. Reach more customers online.',
        'icon': Icons.storefront_rounded,
        'color': OyaColors.accent,
        'bgColor': const Color(0xFFECFDF5),
        'route': '/register-merchant',
      },
      {
        'title': 'Fleet Owner',
        'sub': 'Manage drivers and vehicles. Scale your operations.',
        'icon': Icons.business_center_rounded,
        'color': OyaColors.violet,
        'bgColor': const Color(0xFFF5F3FF),
        'route': '/register-fleet',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Choose your path', style: OyaTheme.subheadingStyle),
          const SizedBox(height: 16),
          ...roles.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _RoleCard(role: r),
          )),
        ],
      ),
    );
  }

  Widget _buildSupportLink() {
    return Center(
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.help_outline_rounded, color: OyaColors.muted, size: 18),
        label: const Text('Need help deciding?', style: TextStyle(color: OyaColors.muted, fontSize: 13, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final Map<String, dynamic> role;
  const _RoleCard({required this.role});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: OyaColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: OyaColors.subtle),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: role['bgColor'] as Color,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(role['icon'] as IconData, color: role['color'] as Color, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(role['title'] as String, style: OyaTheme.labelStyle.copyWith(fontSize: 15)),
                    const SizedBox(height: 4),
                    Text(role['sub'] as String, style: OyaTheme.mutedStyle.copyWith(fontSize: 12, height: 1.4)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: OyaColors.bg, shape: BoxShape.circle),
                child: const Icon(Icons.chevron_right_rounded, color: OyaColors.muted, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
