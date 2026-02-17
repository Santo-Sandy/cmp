import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';

class MerchantDashboardScreen extends ConsumerWidget {
  const MerchantDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF122017) : const Color(0xFFF6F8F7),
      appBar: AppBar(
        title: const Text('Merchant Dashboard'),
        elevation: 0,
        backgroundColor:
            isDark ? const Color(0xFF1F2937) : Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () => context.push('/account-switcher'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final authNotifier =
                  ref.read(authStateProvider.notifier);
              await authNotifier.logout();
              if (context.mounted) {
                context.go('/sso-login');
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Card
            Container(
              color: isDark ? const Color(0xFF1F2937) : Colors.white,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, ${authState.userName}!',
                    style: theme.textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Account Type: ${authState.accountType?.toUpperCase() ?? 'Not Set'}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? const Color(0xFF9CA3AF)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),

            // Dashboard Stats
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Stats Grid
                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _StatCard(
                        title: 'Active Listings',
                        value: '24',
                        icon: Icons.list,
                        color: theme.primaryColor,
                      ),
                      _StatCard(
                        title: 'Total Responses',
                        value: '156',
                        icon: Icons.mail,
                        color: Colors.blue,
                      ),
                      _StatCard(
                        title: 'Conversion Rate',
                        value: '28%',
                        icon: Icons.trending_up,
                        color: Colors.green,
                      ),
                      _StatCard(
                        title: 'This Month',
                        value: '\$45K',
                        icon: Icons.attach_money,
                        color: Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Navigation Buttons
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        FilledButton.icon(
                          onPressed: () =>
                              context.push('/merchant/kernel-home'),
                          icon: const Icon(Icons.home),
                          label: const Text('Kernel Home'),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () =>
                              context.push('/merchant/dual-product-home'),
                          icon: const Icon(Icons.shopping_bag),
                          label: const Text('Dual Product Home'),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () =>
                              context.push('/merchant/buyer-responses'),
                          icon: const Icon(Icons.comment),
                          label: const Text('Buyer Responses'),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: () =>
                              context.push('/subscription-plans'),
                          icon: const Icon(Icons.card_membership),
                          label: const Text('Subscription Plans'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      color: isDark ? const Color(0xFF1F2937) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icon,
              color: color,
              size: 28,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: theme.textTheme.labelSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
