import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../features/account/view/account_view.dart';
import '../../../features/auth/view/login_view.dart';
import '../../../features/capture/view/capture_view.dart';
import '../../../features/history/view/history_view.dart';
import '../../../features/home/view/home_view.dart';
import '../../../features/info/view/info_view.dart';
import '../../../features/quality/view/quality_view.dart';
import '../../../features/result/view/result_view.dart';
import '../../models/scan_result.dart';

part 'app_routes.g.dart';

/// Oturum yokken gösterilen tek ekran (`app_router.dart` redirect).
@TypedGoRoute<LoginRoute>(path: '/login')
final class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginView();
}

/// Diğer bütün ekranlar Home'un altındadır; `go` çağrısı yığını Home + hedef yapar.
@TypedGoRoute<HomeRoute>(
  path: '/',
  routes: [
    TypedGoRoute<CaptureRoute>(path: 'capture'),
    TypedGoRoute<QualityRoute>(path: 'quality'),
    TypedGoRoute<ResultRoute>(path: 'result'),
    TypedGoRoute<InfoRoute>(path: 'info/:conditionKey'),
    TypedGoRoute<HistoryRoute>(path: 'history'),
    TypedGoRoute<AccountRoute>(path: 'account'),
  ],
)
final class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeView();
}

final class CaptureRoute extends GoRouteData with $CaptureRoute {
  const CaptureRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CaptureView();
}

/// `$extra` web yenilemesinde kaybolur; o durumda Home'a dönülür.
final class QualityRoute extends GoRouteData with $QualityRoute {
  const QualityRoute({required this.$extra, this.fromHistory = false});

  final ScanResult? $extra;
  final bool fromHistory;

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) =>
      $extra == null ? const HomeRoute().location : null;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      QualityView(result: $extra!, fromHistory: fromHistory);
}

final class ResultRoute extends GoRouteData with $ResultRoute {
  const ResultRoute({required this.$extra});

  final ScanResult? $extra;

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) =>
      $extra == null ? const HomeRoute().location : null;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ResultView(result: $extra!);
}

final class InfoRoute extends GoRouteData with $InfoRoute {
  const InfoRoute({required this.conditionKey, this.$extra});

  final String conditionKey;

  /// Kartın açıldığı tarama; varsa sağ üstteki buton onu kaydeder.
  final ScanResult? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      InfoView(conditionKey: conditionKey, scan: $extra);
}

final class HistoryRoute extends GoRouteData with $HistoryRoute {
  const HistoryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const HistoryView();
}

final class AccountRoute extends GoRouteData with $AccountRoute {
  const AccountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const AccountView();
}
