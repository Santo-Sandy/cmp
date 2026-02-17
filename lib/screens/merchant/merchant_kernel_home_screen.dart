import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// ============== MERCHANT SCREENS ==============

class MerchantKernelHomeScreen extends ConsumerWidget {
  const MerchantKernelHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'Kernel Products',
      description: 'Manage your kernel product listings',
      icon: Icons.hardware,
    );
  }
}

class MerchantDualProductHomeScreen extends ConsumerWidget {
  const MerchantDualProductHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'Dual Products',
      description: 'Manage your RCN and Kernel products',
      icon: Icons.dashboard,
    );
  }
}

class MerchantBuyerResponsesScreen extends ConsumerWidget {
  const MerchantBuyerResponsesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'Buyer Responses',
      description: 'View and manage responses from buyers',
      icon: Icons.mail,
    );
  }
}

// ============== BUYER SCREENS ==============

class BuyerRcnHomeScreen extends ConsumerWidget {
  const BuyerRcnHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'RCN Products',
      description: 'Browse and search RCN product listings',
      icon: Icons.shopping_cart,
    );
  }
}

class BuyerDualProductHomeScreen extends ConsumerWidget {
  const BuyerDualProductHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'All Products',
      description: 'Browse RCN and Kernel products',
      icon: Icons.apps,
    );
  }
}

class BuyerMyActivityScreen extends ConsumerWidget {
  const BuyerMyActivityScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'My Activity',
      description: 'Track your purchases and inquiries',
      icon: Icons.history,
    );
  }
}

// ============== COMMON SCREENS ==============

class AccountSwitcherScreen extends ConsumerWidget {
  const AccountSwitcherScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _buildDashboardScreen(
      context: context,
      title: 'Switch Account',
      description: 'Switch between your merchant and buyer accounts',
      icon: Icons.swap_horiz,
    );
  }
}

class SubscriptionPlansScreen extends ConsumerWidget {
  const SubscriptionPlansScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text('Subscription Plans'),
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose Your Plan',
              style: theme.textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Upgrade to unlock premium features and increase your limits',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            // Plan Cards
            _buildPlanCard(
              context,
              name: 'Basic',
              price: 'Free',
              features: [
                'Up to 5 listings',
                'Basic analytics',
                'Email support',
              ],
            ),
            const SizedBox(height: 16),
            _buildPlanCard(
              context,
              name: 'Pro',
              price: '\$99/month',
              features: [
                'Unlimited listings',
                'Advanced analytics',
                'Priority support',
                'Custom branding',
              ],
              highlighted: true,
            ),
            const SizedBox(height: 16),
            _buildPlanCard(
              context,
              name: 'Enterprise',
              price: 'Custom',
              features: [
                'Everything in Pro',
                'Dedicated account manager',
                'API access',
                'Custom integrations',
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============== LISTING & FORM SCREENS ==============

class ListingDetailsScreen extends ConsumerWidget {
  final String listingId;
  const ListingDetailsScreen({
    Key? key,
    required this.listingId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text('Listing Details'),
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Listing ID: $listingId',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      context,
                      'Product Name',
                      'Premium Kernel Widget',
                    ),
                    _buildDetailRow(
                      context,
                      'Quantity',
                      '1,000 units',
                    ),
                    _buildDetailRow(
                      context,
                      'Price',
                      '\$50 per unit',
                    ),
                    _buildDetailRow(
                      context,
                      'Status',
                      'Active',
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {},
                        child: const Text('Send Inquiry'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddRcnRequirementFormScreen extends ConsumerStatefulWidget {
  const AddRcnRequirementFormScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AddRcnRequirementFormScreen> createState() =>
      _AddRcnRequirementFormScreenState();
}

class _AddRcnRequirementFormScreenState
    extends ConsumerState<AddRcnRequirementFormScreen> {
  late TextEditingController _productNameController;
  late TextEditingController _quantityController;
  late TextEditingController _descriptionController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _productNameController = TextEditingController();
    _quantityController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _quantityController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('RCN requirement posted successfully!')),
        );
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text('Post RCN Requirement'),
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What do you need?',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Post your RCN requirement and get responses from verified suppliers',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _productNameController,
              decoration: const InputDecoration(
                labelText: 'Product Name / Requirement',
                prefixIcon: Icon(Icons.shopping_bag_outlined),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Required Quantity',
                prefixIcon: Icon(Icons.numbers),
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Description',
                prefixIcon: Icon(Icons.description_outlined),
                alignLabelWithHint: true,
              ),
              enabled: !_isLoading,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _isLoading ? null : _handleSubmit,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text('Post Requirement'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============== HELPER FUNCTIONS ==============

Widget _buildDashboardScreen({
  required BuildContext context,
  required String title,
  required String description,
  required IconData icon,
}) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  return Scaffold(
    backgroundColor: isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
    appBar: AppBar(
      title: Text(title),
      elevation: 0,
      backgroundColor: isDark ? const Color(0xFF1F2937) : Colors.white,
    ),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 80,
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                size: 40,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: theme.textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            const Text(
              'Content coming soon',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildDetailRow(
  BuildContext context,
  String label,
  String value,
) {
  final theme = Theme.of(context);

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium,
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

Widget _buildPlanCard(
  BuildContext context, {
  required String name,
  required String price,
  required List<String> features,
  bool highlighted = false,
}) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;

  return Card(
    color: highlighted
        ? theme.primaryColor.withOpacity(0.1)
        : (isDark ? const Color(0xFF1F2937) : Colors.white),
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (highlighted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Popular',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: const Color(0xFF0f172a),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            price,
            style: theme.textTheme.displaySmall?.copyWith(
              color: theme.primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),
          Column(
            children: features
                .map(
                  (feature) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: theme.primaryColor,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Text(feature),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {},
              child: Text(
                highlighted ? 'Get Started' : 'Learn More',
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
