import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/oya_theme.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  String _activeTab = 'restaurant';
  bool _loading = false;

  // Mock favorites data
  final Map<String, List<Map<String, dynamic>>> _favorites = {
    'restaurant': [
      {'id': '1', 'item_id': 'r1', 'item_name': 'Chez Mama Africa', 'item_image': '🍲', 'item_data': {'rating': 4.8}},
      {'id': '2', 'item_id': 'r2', 'item_name': 'Le Petit Bistro', 'item_image': '🥗', 'item_data': {'rating': 4.5}},
      {'id': '3', 'item_id': 'r3', 'item_name': 'Sahara Grill', 'item_image': '🍖', 'item_data': {'rating': 4.7}},
    ],
    'service': [
      {'id': '4', 'item_id': 's1', 'item_name': 'Express Ride', 'item_image': '🚗', 'item_data': {'rating': 4.9}},
      {'id': '5', 'item_id': 's2', 'item_name': 'Package Delivery', 'item_image': '📦', 'item_data': {'rating': 4.6}},
    ],
  };

  List<Map<String, dynamic>> get _currentFavorites => _favorites[_activeTab] ?? [];

  void _removeFavorite(String itemId) {
    setState(() {
      _favorites[_activeTab]?.removeWhere((f) => f['item_id'] == itemId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: OyaColors.secondary))
                : _currentFavorites.isEmpty
                    ? _buildEmptyState()
                    : _buildFavoritesList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF97316), Color(0xFFEA580C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => context.go('/'),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chevron_left_rounded, color: Colors.white, size: 24),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text('Favorites', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                ],
              ),
              const SizedBox(height: 20),
              // Tabs
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    _TabButton(label: 'Restaurants', isActive: _activeTab == 'restaurant', onTap: () => setState(() => _activeTab = 'restaurant')),
                    _TabButton(label: 'Services', isActive: _activeTab == 'service', onTap: () => setState(() => _activeTab = 'service')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border_rounded, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            _activeTab == 'restaurant' ? 'No favorite restaurants yet' : 'No favorite services yet',
            style: const TextStyle(color: OyaColors.muted, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _currentFavorites.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final fav = _currentFavorites[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: OyaTheme.cardDecoration,
          child: Row(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(color: OyaColors.bg, borderRadius: BorderRadius.circular(16)),
                child: Center(child: Text(fav['item_image'], style: const TextStyle(fontSize: 28))),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fav['item_name'], style: OyaTheme.labelStyle.copyWith(fontSize: 15)),
                    if (fav['item_data']?['rating'] != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text('${fav['item_data']['rating']}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: OyaColors.text)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => _removeFavorite(fav['item_id']),
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: const Color(0xFFFEF2F2), shape: BoxShape.circle),
                  child: const Icon(Icons.delete_outline_rounded, color: Color(0xFFEF4444), size: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabButton({required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isActive ? OyaColors.secondary : Colors.white),
        ),
      ),
    ),
  );
}
