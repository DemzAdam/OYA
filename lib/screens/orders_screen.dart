import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/order_service.dart';
import '../services/app_state.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _activeTab = 'active';
  List<OyaOrder> _orders = [];
  bool _loading = false;
  final _orderService = OrderService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadOrders());
  }

  Future<void> _loadOrders() async {
    final userId = context.read<AppState>().userId;
    if (userId == null) return;
    setState(() => _loading = true);
    try {
      final orders = await _orderService.getUserOrders(userId);
      setState(() => _orders = orders);
    } catch (_) {
      setState(() => _orders = []);
    } finally {
      setState(() => _loading = false);
    }
  }

  List<OyaOrder> get _filteredOrders {
    if (_activeTab == 'active') {
      return _orders.where((o) =>
          ['pending', 'confirmed', 'in_transit', 'preparing'].contains(o.status)).toList();
    }
    return _orders.where((o) =>
        ['delivered', 'completed', 'cancelled'].contains(o.status)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Column(
        children: [
          _buildHeader(),
          _buildTabs(),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: OyaColors.primary))
                : _filteredOrders.isEmpty
                    ? _buildEmpty()
                    : RefreshIndicator(
                        onRefresh: _loadOrders,
                        color: OyaColors.primary,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _filteredOrders.length,
                          itemBuilder: (_, i) => _OrderCard(order: _filteredOrders[i]),
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          child: Row(
            children: [
              const Expanded(
                child: Text('My Orders',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: OyaColors.text)),
              ),
              GestureDetector(
                onTap: _loadOrders,
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: OyaColors.bg,
                    shape: BoxShape.circle,
                    border: Border.all(color: OyaColors.subtle),
                  ),
                  child: const Icon(Icons.refresh_rounded, color: OyaColors.muted, size: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Row(
        children: [
          _Tab(label: 'Active', active: _activeTab == 'active',
              onTap: () => setState(() => _activeTab = 'active')),
          const SizedBox(width: 8),
          _Tab(label: 'History', active: _activeTab == 'history',
              onTap: () => setState(() => _activeTab = 'history')),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              color: OyaColors.primary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.receipt_long_rounded, color: OyaColors.primary, size: 40),
          ),
          const SizedBox(height: 16),
          Text(
            _activeTab == 'active' ? 'No active orders' : 'No past orders',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: OyaColors.text),
          ),
          const SizedBox(height: 8),
          Text(
            _activeTab == 'active'
                ? 'Book a ride or order food to get started'
                : 'Your order history will appear here',
            style: const TextStyle(color: OyaColors.muted, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          if (_activeTab == 'active') ...[
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => context.go('/ride'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [OyaColors.primary, Color(0xFF1D4ED8)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text('Book a Ride',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _Tab({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: active ? OyaColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : OyaColors.muted,
            )),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OyaOrder order;
  const _OrderCard({required this.order});

  Color get _statusColor {
    switch (order.status) {
      case 'delivered':
      case 'completed': return OyaColors.accent;
      case 'cancelled': return const Color(0xFFE05252);
      case 'in_transit': return OyaColors.primary;
      default: return OyaColors.secondary;
    }
  }

  IconData get _typeIcon {
    switch (order.orderType) {
      case 'ride': return Icons.directions_car_rounded;
      case 'food': return Icons.restaurant_rounded;
      case 'package': return Icons.local_shipping_rounded;
      default: return Icons.receipt_long_rounded;
    }
  }

  String get _statusLabel {
    switch (order.status) {
      case 'pending': return 'Pending';
      case 'confirmed': return 'Confirmed';
      case 'preparing': return 'Preparing';
      case 'in_transit': return 'In Transit';
      case 'delivered': return 'Delivered';
      case 'completed': return 'Completed';
      case 'cancelled': return 'Cancelled';
      default: return order.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: OyaColors.subtle),
        boxShadow: OyaShadows.card,
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: OyaColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(_typeIcon, color: OyaColors.primary, size: 24),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.dropoffAddress ?? order.orderType.toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: OyaColors.text),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '#${order.id} · ${order.totalAmount.toStringAsFixed(0)} CFA',
                  style: const TextStyle(fontSize: 12, color: OyaColors.muted),
                ),
              ],
            ),
          ),
          // Status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(_statusLabel,
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _statusColor)),
          ),
        ],
      ),
    );
  }
}
