import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_provider.dart';
import '../screens/auth/sso_login_screen.dart';
import '../screens/auth/profile_setup_screen.dart';
import '../screens/common/account_switcher_screen.dart';
import '../screens/merchant/merchant_dashboard_screen.dart';
import '../screens/merchant/merchant_kernel_home_screen.dart';
import '../screens/merchant/merchant_dual_product_home_screen.dart';
import '../screens/merchant/merchant_buyer_responses_screen.dart';
import '../screens/buyer/buyer_rcn_home_screen.dart';
import '../screens/buyer/buyer_dual_product_home_screen.dart';
import '../screens/buyer/buyer_my_activity_screen.dart';
import '../screens/listings/listing_details_screen.dart';
import '../screens/common/subscription_plans_screen.dart';
import '../screens/forms/add_rcn_requirement_form_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/sso-login',
    redirect: (context, state) {
      final isLoggedIn = authState.isAuthenticated;
      final isLoggingIn = state.matchedLocation == '/sso-login';

      // If not logged in and not on login screen, redirect to login
      if (!isLoggedIn && !isLoggingIn) {
        return '/sso-login';
      }

      // If logged in and on login screen, redirect to appropriate home screen
      if (isLoggedIn && isLoggingIn) {
        return authState.userRole == 'merchant' 
            ? '/merchant/dashboard' 
            : '/buyer/rcn-home';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/sso-login',
        name: 'sso-login',
        builder: (context, state) => const SsoLoginScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        name: 'profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),

      // Merchant Routes
      GoRoute(
        path: '/merchant',
        name: 'merchant',
        builder: (context, state) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            path: 'dashboard',
            name: 'merchant-dashboard',
            builder: (context, state) => const MerchantDashboardScreen(),
          ),
          GoRoute(
            path: 'kernel-home',
            name: 'merchant-kernel-home',
            builder: (context, state) => const MerchantKernelHomeScreen(),
          ),
          GoRoute(
            path: 'dual-product-home',
            name: 'merchant-dual-product-home',
            builder: (context, state) => const MerchantDualProductHomeScreen(),
          ),
          GoRoute(
            path: 'buyer-responses',
            name: 'merchant-buyer-responses',
            builder: (context, state) => const MerchantBuyerResponsesScreen(),
          ),
        ],
      ),

      // Buyer Routes
      GoRoute(
        path: '/buyer',
        name: 'buyer',
        builder: (context, state) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            path: 'rcn-home',
            name: 'buyer-rcn-home',
            builder: (context, state) => const BuyerRcnHomeScreen(),
          ),
          GoRoute(
            path: 'dual-product-home',
            name: 'buyer-dual-product-home',
            builder: (context, state) => const BuyerDualProductHomeScreen(),
          ),
          GoRoute(
            path: 'my-activity',
            name: 'buyer-my-activity',
            builder: (context, state) => const BuyerMyActivityScreen(),
          ),
        ],
      ),

      // Common Routes
      GoRoute(
        path: '/account-switcher',
        name: 'account-switcher',
        builder: (context, state) => const AccountSwitcherScreen(),
      ),
      GoRoute(
        path: '/subscription-plans',
        name: 'subscription-plans',
        builder: (context, state) => const SubscriptionPlansScreen(),
      ),

      // Listing & Requirement Routes
      GoRoute(
        path: '/listings/:listingId',
        name: 'listing-details',
        builder: (context, state) {
          final listingId = state.pathParameters['listingId']!;
          return ListingDetailsScreen(listingId: listingId);
        },
      ),
      GoRoute(
        path: '/add-rcn-requirement',
        name: 'add-rcn-requirement',
        builder: (context, state) => const AddRcnRequirementFormScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Text('Route not found: ${state.error}'),
      ),
    ),
  );
});
