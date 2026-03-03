import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/routes/app_route_error.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/auth/details_view.dart';
import 'package:yuno/view/client/auth/details_view2.dart';
import 'package:yuno/view/client/auth/login_view.dart';
import 'package:yuno/view/client/auth/otp_screen.dart';
import 'package:yuno/view/client/auth/signup_view.dart';
import 'package:yuno/view/client/auth/splash_view.dart';
import 'package:yuno/view/client/home/book_reservation_view.dart';
import 'package:yuno/view/client/home/edit_profile_view.dart';
import 'package:yuno/view/client/home/home_view.dart';
import 'package:yuno/view/client/home/main_wraper.dart';
import 'package:yuno/view/client/home/privacy_view.dart';
import 'package:yuno/view/client/home/profile_view.dart';
import 'package:yuno/view/client/home/public_profile_view.dart';
import 'package:yuno/view/client/home/resver_ratereivew.dart';
import 'package:yuno/view/client/home/select_brand_to_review_view.dart';
import 'package:yuno/view/client/home/survey_view.dart';
import 'package:yuno/view/client/home/termandcondition_view.dart';
import 'package:yuno/view/client/home/vendor_view.dart';

class AppRoutesConfig {
  AppRoutesConfig._();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: AppRoutesConst.splash,
    redirect: (context, state) {
      if (state.matchedLocation == AppRoutesConst.main) {
        return AppRoutesConst.mainHome;
      }
      return null;
    },
    routes: [
      GoRoute(
        name: AppRoutesConst.splash,
        path: '/',
        pageBuilder: (context, state) {
          return MaterialPage(child: SplashView());
        },
      ),
      GoRoute(
        path: '/main',
        redirect: (context, state) {
          final path = state.uri.path;
          if (path == '/main' || path == '/main/') {
            return AppRoutesConst.mainHome;
          }
          return null;
        },
        routes: [
          StatefulShellRoute.indexedStack(
            builder: (context, state, navigationShell) {
              return MainScreen(navigationShell: navigationShell);
            },
            branches: [
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: 'home',
                    name: AppRoutesConst.mainHome,
                    pageBuilder: (context, state) =>
                        const MaterialPage(child: HomeView()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: 'reserve',
                    name: AppRoutesConst.mainReserve,
                    pageBuilder: (context, state) =>
                        const MaterialPage(child: ReserveRateView()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: 'vendors',
                    name: AppRoutesConst.mainVendors,
                    pageBuilder: (context, state) =>
                        const MaterialPage(child: VendorView()),
                  ),
                ],
              ),
              StatefulShellBranch(
                routes: [
                  GoRoute(
                    path: 'profile',
                    name: AppRoutesConst.mainProfile,
                    pageBuilder: (context, state) =>
                        const MaterialPage(child: ProfileView()),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        name: AppRoutesConst.login,
        path: '/login',
        pageBuilder: (context, state) {
          return MaterialPage(child: LoginView());
        },
      ),
      GoRoute(
        name: AppRoutesConst.logout,
        path: '/logout',
        pageBuilder: (context, state) {
          return MaterialPage(child: LoginView());
        },
      ),
      GoRoute(
        name: AppRoutesConst.signup,
        path: '/signup',
        pageBuilder: (context, state) {
          return MaterialPage(child: SignupView());
        },
      ),
      GoRoute(
        name: AppRoutesConst.otp,
        path: '/otp',
        pageBuilder: (context, state) {
          return MaterialPage(child: OtpScreen());
        },
      ),
      GoRoute(
        name: AppRoutesConst.home,
        path: '/home',
        pageBuilder: (context, state) {
          return MaterialPage(child: HomeView());
        },
      ),
      GoRoute(
        name: AppRoutesConst.details,
        path: '/details',
        pageBuilder: (context, state) {
          return MaterialPage(child: DetailsView());
        },
      ),
      GoRoute(
        name: AppRoutesConst.details2,
        path: '/details2',
        pageBuilder: (context, state) {
          return MaterialPage(child: DetailsView2());
        },
      ),
      GoRoute(
        path: 'profile',
        name: AppRoutesConst.profile,
        pageBuilder: (context, state) {
          return MaterialPage(child: ProfileView());
        },
      ),
      GoRoute(
        path: '/edit-profile',
        name: AppRoutesConst.editprofile,
        pageBuilder: (context, state) {
          return MaterialPage(child: EditProfileView());
        },
      ),

      GoRoute(
        path: '/privacy-policy',
        name: AppRoutesConst.privacyPolicy,
        pageBuilder: (context, state) {
          return MaterialPage(child: PrivacyPolicyView());
        },
      ),
      GoRoute(
        path: '/terms-and-condition',
        name: AppRoutesConst.termsAndCondition,
        pageBuilder: (context, state) {
          return MaterialPage(child: TermandconditionView());
        },
      ),
      GoRoute(
        path: '/book-a-reservation',
        name: AppRoutesConst.bookReservation,
        pageBuilder: (context, state) {
          return MaterialPage(child: BookReservationView());
        },
      ),
      GoRoute(
        path: '/public-profile',
        name: AppRoutesConst.publicProfile,
        pageBuilder: (context, state) {
          return MaterialPage(child: PublicProfileView());
        },
      ),
      GoRoute(
        path: '/Survey',
        name: AppRoutesConst.survey,
        pageBuilder: (context, state) {
          return MaterialPage(child: const SurveyView());
        },
      ),
      GoRoute(
        path: '/select-brand-to-review',
        name: AppRoutesConst.selectBrandToReview,
        pageBuilder: (context, state) {
          return MaterialPage(child: const SelectBrandToReviewView());
        },
      ),
    ],
    errorPageBuilder: (context, state) {
      return MaterialPage(child: AppRouteErrorView());
    },
  );
}
