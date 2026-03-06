import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../theme/oya_theme.dart';

class RideHailingScreen extends StatefulWidget {
  const RideHailingScreen({super.key});

  @override
  State<RideHailingScreen> createState() => _RideHailingScreenState();
}

class _RideHailingScreenState extends State<RideHailingScreen> {
  String _selectedRide = 'standard';
  String? _selectedTip;
  final _destinationController = TextEditingController();

  final _rides = [
    {'id': 'bike', 'label': 'Bike', 'sub': 'Fast & affordable', 'price': '~100 FCFA', 'color1': const Color(0xFFFB923C), 'color2': const Color(0xFFF97316), 'icon': Icons.two_wheeler_rounded},
    {'id': 'standard', 'label': 'Standard', 'sub': 'Comfortable ride', 'price': '~500 FCFA', 'color1': OyaColors.primary, 'color2': const Color(0xFF1D4ED8), 'icon': Icons.directions_car_rounded},
    {'id': 'comfort', 'label': 'Comfort', 'sub': 'Premium vehicles', 'price': '~750 FCFA', 'color1': const Color(0xFF8B5CF6), 'color2': const Color(0xFF7C3AED), 'icon': Icons.airport_shuttle_rounded},
  ];

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map background
Positioned.fill(
  child: CachedNetworkImage(
    imageUrl: 'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=1000&q=80',
    imageBuilder: (context, imageProvider) => Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.15),
            BlendMode.darken,
          ),
        ),
      ),
    ),
    placeholder: (_, __) => Container(color: const Color(0xFFE2E8F0)),
  ),
),
          // Top gradient for legibility
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(height: 180, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.white, Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
          ),
          // User location pin
          Positioned(
            top: MediaQuery.of(context).size.height * 0.32,
            left: 0, right: 0,
            child: Column(
              children: [
                _PulsingPin(),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: OyaColors.dark, borderRadius: BorderRadius.circular(20)),
                  child: const Text('12 min away', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
          // Fake car icons
          Positioned(top: MediaQuery.of(context).size.height * 0.38, left: MediaQuery.of(context).size.width * 0.18,
            child: _CarPin()),
          Positioned(top: MediaQuery.of(context).size.height * 0.25, right: MediaQuery.of(context).size.width * 0.18,
            child: _CarPin()),
          // Header
          SafeArea(child: _buildHeader(context)),
          // Bottom sheet
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: _buildBottomSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => context.go('/'),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12)]),
              child: const Icon(Icons.arrow_back_rounded, color: OyaColors.text, size: 20),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)]),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF22C55E), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text('Standard', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: OyaColors.dark, letterSpacing: 0.5)),
              ],
            ),
          ),
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12)]),
            clipBehavior: Clip.antiAlias,
            child: CachedNetworkImage(
              imageUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80',
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: OyaColors.subtle, child: const Icon(Icons.person_rounded, color: OyaColors.muted)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 24, offset: Offset(0, -4))],
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(child: Container(width: 48, height: 4, decoration: BoxDecoration(color: OyaColors.subtle, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 20),
          const Text('Where to today?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: OyaColors.dark)),
          const SizedBox(height: 20),
          _buildRouteInputs(),
          const SizedBox(height: 16),
          _buildPriceBanner(),
          const SizedBox(height: 16),
          const Text('Choose your ride', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: OyaColors.text)),
          const SizedBox(height: 10),
          ..._rides.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _RideOption(
              ride: r,
              isSelected: _selectedRide == r['id'],
              onTap: () => setState(() => _selectedRide = r['id'] as String),
            ),
          )),
          const SizedBox(height: 8),
          _buildTipRow(),
          const SizedBox(height: 12),
          _buildSavedPlaces(),
        ],
      ),
    );
  }

  Widget _buildRouteInputs() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: OyaColors.bg, borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Positioned(
            left: 11, top: 44, bottom: 44,
            child: Container(width: 2, decoration: const BoxDecoration(color: OyaColors.subtle)),
          ),
          Column(
            children: [
              Row(
                children: [
                  Container(width: 24, height: 24, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: OyaColors.primary, width: 3), color: Colors.white)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('PICK-UP', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: OyaColors.muted, letterSpacing: 1)),
                        const Text('Current Location', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.dark)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(width: 24, height: 24, decoration: BoxDecoration(color: OyaColors.dark, borderRadius: BorderRadius.circular(6))),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('DESTINATION', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: OyaColors.muted, letterSpacing: 1)),
                        TextField(
                          controller: _destinationController,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.dark),
                          decoration: const InputDecoration(
                            hintText: 'Search destination',
                            hintStyle: TextStyle(fontSize: 13, color: OyaColors.muted),
                            border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(color: OyaColors.subtle, shape: BoxShape.circle),
                    child: const Icon(Icons.add_rounded, color: OyaColors.muted, size: 16),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriceBanner() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFEFF6FF), Color(0xFFEEF2FF)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: OyaColors.primary.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.monetization_on_rounded, color: OyaColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('125 FCFA per km', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: OyaColors.dark)),
              Text('Base fare + distance', style: TextStyle(fontSize: 10, color: OyaColors.muted)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTipRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Add a tip for your driver', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: OyaColors.text)),
        const SizedBox(height: 8),
        Row(
          children: [
            ...['5%', '10%', '15%'].map((tip) => Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTip = _selectedTip == tip ? null : tip),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: _selectedTip == tip ? OyaColors.primary.withOpacity(0.1) : OyaColors.bg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _selectedTip == tip ? OyaColors.primary : OyaColors.subtle),
                    ),
                    child: Text(tip, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _selectedTip == tip ? OyaColors.primary : OyaColors.text)),
                  ),
                ),
              ),
            )),
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: OyaColors.bg, borderRadius: BorderRadius.circular(12), border: Border.all(color: OyaColors.subtle)),
              child: const Icon(Icons.edit_rounded, color: OyaColors.muted, size: 16),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSavedPlaces() {
    final places = [
      {'label': 'Home', 'icon': Icons.home_rounded, 'color': const Color(0xFF3B82F6), 'bg': const Color(0xFFEFF6FF)},
      {'label': 'Work', 'icon': Icons.work_rounded, 'color': const Color(0xFFF97316), 'bg': const Color(0xFFFFF7ED)},
      {'label': 'Gym', 'icon': Icons.star_rounded, 'color': const Color(0xFF10B981), 'bg': const Color(0xFFECFDF5)},
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: places.map((p) => Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(color: OyaColors.bg, borderRadius: BorderRadius.circular(24), border: Border.all(color: OyaColors.subtle)),
            child: Row(
              children: [
                Container(width: 32, height: 32, decoration: BoxDecoration(color: p['bg'] as Color, shape: BoxShape.circle), child: Icon(p['icon'] as IconData, color: p['color'] as Color, size: 16)),
                const SizedBox(width: 8),
                Text(p['label'] as String, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: OyaColors.dark)),
                const SizedBox(width: 4),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }
}

class _PulsingPin extends StatefulWidget {
  @override
  State<_PulsingPin> createState() => _PulsingPinState();
}

class _PulsingPinState extends State<_PulsingPin> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
    _anim = Tween<double>(begin: 1.0, end: 2.5).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(
      width: 60, height: 60,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _anim,
            builder: (_, __) => Transform.scale(
              scale: _anim.value,
              child: Container(
                width: 24, height: 24,
                decoration: BoxDecoration(color: OyaColors.primary.withOpacity(0.3 / _anim.value), shape: BoxShape.circle),
              ),
            ),
          ),
          Container(
            width: 22, height: 22,
            decoration: BoxDecoration(color: OyaColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3),
              boxShadow: [BoxShadow(color: OyaColors.primary.withOpacity(0.4), blurRadius: 8)]),
          ),
        ],
      ),
    ),
  );
}

class _CarPin extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    width: 32, height: 32,
    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8)]),
    child: const Icon(Icons.directions_car_rounded, size: 16, color: OyaColors.dark),
  );
}

class _RideOption extends StatelessWidget {
  final Map<String, dynamic> ride;
  final bool isSelected;
  final VoidCallback onTap;
  const _RideOption({required this.ride, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? OyaColors.primary.withOpacity(0.06) : OyaColors.bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? OyaColors.primary : OyaColors.subtle, width: isSelected ? 2 : 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(gradient: LinearGradient(colors: [ride['color1'] as Color, ride['color2'] as Color], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(14)),
            child: Icon(ride['icon'] as IconData, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(ride['label'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.dark)),
                    if (isSelected) ...[
                      const SizedBox(width: 8),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: OyaColors.primary, borderRadius: BorderRadius.circular(8)), child: const Text('Selected', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w700))),
                    ],
                  ],
                ),
                Text(ride['sub'] as String, style: const TextStyle(fontSize: 10, color: OyaColors.muted)),
              ],
            ),
          ),
          Text(ride['price'] as String, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: isSelected ? OyaColors.primary : OyaColors.text)),
        ],
      ),
    ),
  );
}
