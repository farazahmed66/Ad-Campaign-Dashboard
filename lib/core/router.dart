import 'package:ad_campaign_performance_dashboard/custom_widget/app_shell.dart';
import 'package:ad_campaign_performance_dashboard/presentation/spend_summary_screen/spend_summary_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../constant/screen_name.dart';
import '../constant/screen_path.dart';
import '../presentation/alert/alert_screen.dart';
import '../presentation/campaign_details/campaign_details_screen.dart';
import '../presentation/campaign_list/campaign_list_screen.dart';
import '../presentation/profile/profile_screen.dart';
import '../presentation/splash/splash_screen.dart';

final goRouterProvider = Provider<GoRouter>(
  (ref) {
    final router = RouterNotifier(ref);
    return GoRouter(
      debugLogDiagnostics: true,
      refreshListenable: router,
      routes: router._routes,
      initialLocation: ScreenPath.splashScreenPath,
    );
  },
);

class RouterNotifier extends ChangeNotifier {
  RouterNotifier(Ref _);

  List<RouteBase> get _routes => [
        GoRoute(
          path: ScreenPath.splashScreenPath,
          name: ScreenName.splashScreen,
          builder: (context, state) => const SplashScreen(),
        ),
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(
              path: ScreenPath.campaignListScreenPath,
              name: ScreenName.campaignListScreen,
              builder: (context, state) => const CampaignListScreen(),
            ),
            GoRoute(
              path: ScreenPath.spendSummaryScreenPath,
              name: ScreenName.spendSummaryScreen,
              builder: (context, state) => const SpendSummaryScreen(),
            ),
            GoRoute(
              path: ScreenPath.alertScreenPath,
              name: ScreenName.alertScreen,
              builder: (context, state) => const AlertsScreen(),
            ),
            GoRoute(
              path: ScreenPath.profileScreenPath,
              name: ScreenName.profileScreen,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
        GoRoute(
          path: ScreenPath.campaignDetailsScreenPath,
          name: ScreenName.campaignDetailsScreen,
          builder: (context, state) {
            final campaignId = state.pathParameters['campaignId'] ?? '';
            return CampaignDetailsScreen(campaignId: campaignId);
          },
        ),
      ];
}
