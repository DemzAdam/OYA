import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/oya_theme.dart';

class PackageDeliveryScreen extends StatefulWidget {
  const PackageDeliveryScreen({super.key});

  @override
  State<PackageDeliveryScreen> createState() => _PackageDeliveryScreenState();
}

class _PackageDeliveryScreenState extends State<PackageDeliveryScreen> {
  String _selectedSize = 'medium';
  bool _insuranceAdded = false;
  bool _expressAdded = false;
  final _dropoffController = TextEditingController();

  final _sizes = [
    {'id': 'small', 'label': 'Small', 'sub': 'Docs, Keys', 'price': '\$4.50', 'icon': Icons.mail_outline_rounded},
    {'id': 'medium', 'label': 'Medium', 'sub': 'Shoebox size', 'price': '\$8.20', 'icon': Icons.inventory_2_outlined},
    {'id': 'large', 'label': 'Large', 'sub': 'Up to 20kg', 'price': '\$15.00', 'icon': Icons.warehouse_outlined},
  ];

  double get _totalPrice {
    double base = _selectedSize == 'small' ? 4.50 : _selectedSize == 'medium' ? 8.20 : 15.00;
    if (_insuranceAdded) base += 2.00;
    if (_expressAdded) base += 5.00;
    return base;
  }

  @override
  void dispose() {
    _dropoffController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Stack(
        children: [
          // Ambient bg
          Positioned(top: 0, left: 0, right: 0, child: Container(height: 300, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFF5F3FF), Colors.transparent], begin: Alignment.topCenter, end: Alignment.bottomCenter)))),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _buildRouteCard(),
                        const SizedBox(height: 24),
                        _buildSizeSelector(),
                        const SizedBox(height: 24),
                        _buildAddons(),
                        const SizedBox(height: 24),
                        _buildActiveShipment(),
                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Sticky CTA
          Positioned(
            bottom: 90, left: 24, right: 24,
            child: _buildCTA(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Send Package', style: OyaTheme.headingStyle),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: OyaColors.text,
              side: const BorderSide(color: OyaColors.subtle),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('History', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: OyaTheme.cardDecoration,
        child: Stack(
          children: [
            // Dashed line connector
            Positioned(
              left: 19, top: 52, bottom: 52,
              child: Container(width: 2, color: OyaColors.subtle),
            ),
            Column(
              children: [
                // Pickup
                Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: const Color(0xFFEFF6FF), shape: BoxShape.circle, border: Border.all(color: const Color(0xFFBFDBFE))),
                      child: const Icon(Icons.arrow_upward_rounded, color: OyaColors.primary, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('PICK-UP', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: OyaColors.muted, letterSpacing: 1)),
                          const Text('My Current Location', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.dark)),
                          Text('124 Rue de Rivoli', style: OyaTheme.mutedStyle.copyWith(fontSize: 11)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Dropoff
                Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: const Color(0xFFF5F3FF), shape: BoxShape.circle, border: Border.all(color: const Color(0xFFDDD6FE))),
                      child: const Icon(Icons.location_on_rounded, color: OyaColors.violet, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('DROP-OFF', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: OyaColors.muted, letterSpacing: 1)),
                          TextField(
                            controller: _dropoffController,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.dark),
                            decoration: const InputDecoration(
                              hintText: 'Where to?',
                              hintStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.muted),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(color: OyaColors.bg, shape: BoxShape.circle, border: Border.all(color: OyaColors.subtle)),
                      child: const Icon(Icons.add_rounded, color: OyaColors.muted, size: 16),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Package Size', style: OyaTheme.subheadingStyle),
              const Icon(Icons.info_outline_rounded, color: OyaColors.muted, size: 20),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            physics: const BouncingScrollPhysics(),
            itemCount: _sizes.length,
            itemBuilder: (context, i) {
              final size = _sizes[i];
              final isSelected = _selectedSize == size['id'];
              return Padding(
                padding: const EdgeInsets.only(right: 14),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedSize = size['id'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 140,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFFF5F3FF) : OyaColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isSelected ? OyaColors.violet : OyaColors.subtle, width: isSelected ? 2 : 1),
                      boxShadow: isSelected ? [BoxShadow(color: OyaColors.violet.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 4))] : [],
                    ),
                    child: Stack(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 40, height: 40,
                              decoration: BoxDecoration(
                                color: isSelected ? OyaColors.violet.withOpacity(0.1) : OyaColors.bg,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(size['icon'] as IconData, color: isSelected ? OyaColors.violet : OyaColors.muted, size: 20),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(size['label'] as String, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: isSelected ? OyaColors.violet : OyaColors.dark)),
                                Text(size['sub'] as String, style: const TextStyle(fontSize: 10, color: OyaColors.muted)),
                                const SizedBox(height: 4),
                                Text(size['price'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: OyaColors.dark)),
                              ],
                            ),
                          ],
                        ),
                        if (isSelected)
                          Positioned(
                            top: 0, right: 0,
                            child: Container(
                              width: 20, height: 20,
                              decoration: const BoxDecoration(color: OyaColors.violet, shape: BoxShape.circle),
                              child: const Icon(Icons.check_rounded, color: Colors.white, size: 12),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAddons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Add-ons', style: OyaTheme.subheadingStyle),
          const SizedBox(height: 12),
          _AddonTile(
            icon: Icons.verified_user_outlined,
            iconColor: OyaColors.accent,
            iconBg: const Color(0xFFECFDF5),
            title: 'Insurance',
            subtitle: 'Coverage up to \$500',
            value: _insuranceAdded,
            onChanged: (v) => setState(() => _insuranceAdded = v),
          ),
          const SizedBox(height: 12),
          _AddonTile(
            icon: Icons.bolt_rounded,
            iconColor: OyaColors.secondary,
            iconBg: const Color(0xFFFFF7ED),
            title: 'Express',
            subtitle: 'Delivery in 1 hour',
            value: _expressAdded,
            onChanged: (v) => setState(() => _expressAdded = v),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveShipment() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ACTIVE SHIPMENT', style: OyaTheme.mutedStyle.copyWith(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: OyaColors.dark,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: OyaColors.dark.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
            ),
            child: Stack(
              children: [
                Positioned(top: -20, right: -20, child: Container(width: 100, height: 100, decoration: BoxDecoration(color: OyaColors.violet.withOpacity(0.2), shape: BoxShape.circle))),
                Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
                          child: const Icon(Icons.local_shipping_rounded, color: Color(0xFFC4B5FD), size: 24),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('MacBook Pro', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
                                  _StatusBadge(),
                                ],
                              ),
                              SizedBox(height: 2),
                              Text('Arrives in 15 mins', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Picked up', style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.5), fontWeight: FontWeight.w500)),
                            Text('Delivered', style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.5), fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.65,
                            backgroundColor: Colors.white.withOpacity(0.1),
                            valueColor: const AlwaysStoppedAnimation<Color>(OyaColors.violet),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCTA(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: OyaColors.dark,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: OyaColors.dark.withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Continue  •  \$${_totalPrice.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}

class _AddonTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _AddonTile({required this.icon, required this.iconColor, required this.iconBg, required this.title, required this.subtitle, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: OyaTheme.cardDecoration,
    child: Row(
      children: [
        Container(width: 40, height: 40, decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle), child: Icon(icon, color: iconColor, size: 20)),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: OyaTheme.labelStyle.copyWith(fontSize: 14)),
              Text(subtitle, style: OyaTheme.mutedStyle.copyWith(fontSize: 11)),
            ],
          ),
        ),
        Switch(value: value, onChanged: onChanged, activeColor: OyaColors.violet),
      ],
    ),
  );
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(color: OyaColors.violet, borderRadius: BorderRadius.circular(20)),
    child: const Text('On the way', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
  );
}
