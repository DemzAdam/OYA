import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../theme/oya_theme.dart';
import '../services/wallet_service.dart';
import '../services/app_state.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  double _balance = 0;
  final _amountController = TextEditingController();
  bool _loading = false;
  String? _selectedMethod;
  final _walletService = WalletService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadBalance());
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _loadBalance() async {
    final userId = context.read<AppState>().userId;
    if (userId == null) return;
    try {
      final bal = await _walletService.getBalance(userId);
      setState(() => _balance = bal);
    } catch (_) {}
  }

  Future<void> _handleAddMoney() async {
    final userId = context.read<AppState>().userId;
    final amount = double.tryParse(_amountController.text);
    if (userId == null || amount == null || amount <= 0 || _selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an amount and select a payment method')));
      return;
    }
    setState(() => _loading = true);
    try {
      final newBalance = await _walletService.updateWallet(
        userId: userId, amount: amount, type: 'deposit',
        description: 'Top-up via $_selectedMethod', paymentMethod: _selectedMethod,
      );
      setState(() { _balance = newBalance; _amountController.clear(); });
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${amount.toStringAsFixed(0)} CFA added successfully'),
            backgroundColor: OyaColors.accent));
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction failed. Please try again.')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  final _controller = TextEditingController();
  final _quickAmounts = ['1,000', '2,500', '5,000', '10,000'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OyaColors.bg,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _buildBalanceCard(),
                  const SizedBox(height: 24),
                  _buildAmountInput(),
                  const SizedBox(height: 24),
                  _buildPaymentMethods(context),
                  const SizedBox(height: 20),
                  _buildInfoNote(),
                  const SizedBox(height: 24),
                  _buildContinueButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: OyaColors.white,
          border: Border(bottom: BorderSide(color: OyaColors.subtle)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => context.go('/wallet'),
              child: Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: OyaColors.bg, shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back_rounded, color: OyaColors.text, size: 20),
              ),
            ),
            const Expanded(child: Text('Add Money', textAlign: TextAlign.center, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: OyaColors.dark))),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [OyaColors.primary, Color(0xFF1D4ED8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: OyaColors.primary.withOpacity(0.35), blurRadius: 20, offset: const Offset(0, 8))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Current Balance', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(_balance.toStringAsFixed(0).replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ','), style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
                const SizedBox(width: 6),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('CFA', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 18, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enter Amount', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.text)),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: OyaColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: OyaColors.subtle, width: 2),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: OyaColors.dark),
                    decoration: InputDecoration(
                      hintText: '0',
                      hintStyle: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: OyaColors.subtle),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text('CFA', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: OyaColors.muted)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: _quickAmounts.map((amount) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: amount != _quickAmounts.last ? 10 : 0),
                child: GestureDetector(
                  onTap: () => setState(() => _controller.text = amount.replaceAll(',', '')),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: OyaColors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: OyaColors.subtle),
                    ),
                    child: Text(amount, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: OyaColors.text)),
                  ),
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods(BuildContext context) {
    final methods = [
      {'label': 'Mobile Money', 'sub': 'Orange Money, MTN, Moov', 'icon': Icons.phone_android_rounded, 'color1': const Color(0xFFFB923C), 'color2': const Color(0xFFEA580C)},
      {'label': 'Debit/Credit Card', 'sub': 'Visa, Mastercard', 'icon': Icons.credit_card_rounded, 'color1': const Color(0xFF60A5FA), 'color2': const Color(0xFF2563EB)},
      {'label': 'Apple Pay', 'sub': 'Fast & secure', 'icon': Icons.apple_rounded, 'color1': const Color(0xFF475569), 'color2': const Color(0xFF0F172A)},
      {'label': 'Bank Account', 'sub': 'Direct bank transfer', 'icon': Icons.account_balance_rounded, 'color1': const Color(0xFF34D399), 'color2': const Color(0xFF059669)},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select Payment Method', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: OyaColors.text)),
          const SizedBox(height: 12),
          ...methods.map((m) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _PaymentMethodCard(method: m),
          )),
        ],
      ),
    );
  }

  Widget _buildInfoNote() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFBFDBFE)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_rounded, color: OyaColors.primary, size: 20),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Funds will be added to your OYA wallet instantly. No transaction fees for amounts above 1,000 CFA.',
                style: TextStyle(fontSize: 13, color: OyaColors.text, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    final hasAmount = _controller.text.isNotEmpty && _controller.text != '0';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        child: ElevatedButton(
          onPressed: hasAmount ? () {} : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: OyaColors.primary,
            disabledBackgroundColor: OyaColors.subtle,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: hasAmount ? 4 : 0,
            shadowColor: OyaColors.primary.withOpacity(0.4),
          ),
          child: Text(
            'Continue',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: hasAmount ? Colors.white : OyaColors.muted),
          ),
        ),
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  final Map<String, dynamic> method;
  const _PaymentMethodCard({required this.method});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: OyaColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: OyaColors.subtle),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
        ),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [method['color1'] as Color, method['color2'] as Color], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(method['icon'] as IconData, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(method['label'] as String, style: OyaTheme.labelStyle),
                  const SizedBox(height: 2),
                  Text(method['sub'] as String, style: OyaTheme.mutedStyle.copyWith(fontSize: 11)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: OyaColors.muted),
          ],
        ),
      ),
    );
  }
}
