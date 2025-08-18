import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:adapty_flutter/adapty_flutter.dart';
import '../providers/profile_manager.dart';
import '../constants.dart';

class PaywallView extends StatefulWidget {
  const PaywallView({super.key});

  @override
  State<PaywallView> createState() => _PaywallViewState();
}

class _PaywallViewState extends State<PaywallView> {
  // AdaptyPaywall stored for potential future use (analytics, etc.)
  List<AdaptyPaywallProduct>? _products;
  bool _isLoading = true;
  bool _isPurchasing = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPaywall();
  }

  Future<void> _loadPaywall() async {
    try {
      setState(() {
        _isLoading = true;
        _error = null;
      });

      final paywall = await Adapty().getPaywall(
        placementId: AppConstants.placementId,
      );
      final products = await Adapty().getPaywallProducts(paywall: paywall);

      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load paywall: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _makePurchase(AdaptyPaywallProduct product) async {
    setState(() {
      _isPurchasing = true;
      _error = null;
    });

    try {
      final purchaseResult = await Adapty().makePurchase(product: product);

      switch (purchaseResult) {
        case AdaptyPurchaseResultSuccess(profile: final profile):
          if (mounted) {
            context.read<ProfileManager>().onProfileUpdate(profile);

            // Show success and close paywall
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Purchase successful! Welcome to Premium!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 3),
              ),
            );

            Navigator.of(
              context,
            ).pop(true); // Return true to indicate successful purchase
          }
          break;
        case AdaptyPurchaseResultUserCancelled():
        case AdaptyPurchaseResultPending():
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isPurchasing = false;
        });

        // Check if it's a user cancellation (don't show error for cancellations)
        final errorMessage = e.toString();
        if (errorMessage.contains('USER_CANCELLED')) {
          // User cancelled - just reset the state, don't show error
          return;
        }

        // For actual errors, show the error message
        setState(() {
          _error = 'Purchase failed: $e';
        });
      }
    }
  }

  Future<void> _restorePurchases() async {
    setState(() {
      _isPurchasing = true;
      _error = null;
    });

    try {
      final profile = await Adapty().restorePurchases();

      if (mounted) {
        context.read<ProfileManager>().onProfileUpdate(profile);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Purchases restored successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );

        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Restore failed: $e';
          _isPurchasing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upgrade to Premium'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildPaywallContent(),
    );
  }

  Widget _buildPaywallContent() {
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              _error ?? 'Unknown error',
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _loadPaywall, child: const Text('Retry')),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Premium features list
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.star, size: 48, color: Colors.amber.shade600),
                  const SizedBox(height: 16),
                  const Text(
                    'Unlock Premium Features',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),

                  _buildFeatureItem(
                    icon: Icons.history,
                    title: 'View Entry History',
                    description: 'Access all your past journal entries',
                  ),

                  _buildFeatureItem(
                    icon: Icons.cloud_sync,
                    title: 'Cloud Sync',
                    description: 'Keep your entries synced across devices',
                  ),

                  _buildFeatureItem(
                    icon: Icons.insights,
                    title: 'Insights & Analytics',
                    description: 'Track your journaling patterns',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Products list
          if (_products != null && _products!.isNotEmpty) ...[
            const Text(
              'Choose Your Plan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            ..._products!.map((product) => _buildProductCard(product)),
          ],

          const SizedBox(height: 24),

          // Restore purchases button
          TextButton(
            onPressed: _isPurchasing ? null : _restorePurchases,
            child: _isPurchasing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Restore Purchases'),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(AdaptyPaywallProduct product) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.localizedTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (product.localizedDescription.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          product.localizedDescription,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ],
                  ),
                ),
                Text(
                  product.price.localizedString ?? 'Price unavailable',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isPurchasing ? null : () => _makePurchase(product),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isPurchasing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text('Subscribe', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
