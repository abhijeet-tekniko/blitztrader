import 'package:get/get.dart';

import '../modules/TextFieldTest/bindings/text_field_test_binding.dart';
import '../modules/TextFieldTest/views/text_field_test_view.dart';
import '../modules/add_market_watch/bindings/add_market_watch_binding.dart';
import '../modules/add_market_watch/views/add_market_watch_view.dart';
import '../modules/all_strategies/bindings/all_strategies_binding.dart';
import '../modules/all_strategies/views/all_strategies_view.dart';
import '../modules/buy_sell/bindings/buy_sell_binding.dart';
import '../modules/buy_sell/views/buy_sell_view.dart';
import '../modules/change_password/bindings/change_password_binding.dart';
import '../modules/change_password/views/change_password_view.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import '../modules/forgot_password/bindings/forgot_password_binding.dart';
import '../modules/forgot_password/views/forgot_password_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/inside_stock/bindings/inside_stock_binding.dart';
import '../modules/inside_stock/views/inside_stock_view.dart';
import '../modules/live_strategies/bindings/live_strategies_binding.dart';
import '../modules/live_strategies/views/live_strategies_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/market_watch/bindings/market_watch_binding.dart';
import '../modules/market_watch/views/market_watch_view.dart';
import '../modules/notification/bindings/notification_binding.dart';
import '../modules/notification/views/notification_view.dart';
import '../modules/orders/bindings/orders_binding.dart';
import '../modules/orders/views/orders_view.dart';
import '../modules/registration_successful/bindings/registration_successful_binding.dart';
import '../modules/registration_successful/views/registration_successful_view.dart';
import '../modules/set_password/bindings/set_password_binding.dart';
import '../modules/set_password/views/set_password_view.dart';
import '../modules/sign_up/bindings/sign_up_binding.dart';
import '../modules/sign_up/views/sign_up_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/strategies/bindings/strategies_binding.dart';
import '../modules/strategies/views/strategies_view.dart';
import '../modules/strategies_detail/bindings/strategies_detail_binding.dart';
import '../modules/strategies_detail/views/strategies_detail_view.dart';
import '../modules/strategies_inside/bindings/strategies_inside_binding.dart';
import '../modules/strategies_inside/views/strategies_inside_view.dart';
import '../modules/subscription_setup/bindings/subscription_setup_binding.dart';
import '../modules/subscription_setup/views/subscription_setup_view.dart';
import '../modules/verification/bindings/verification_binding.dart';
import '../modules/verification/views/verification_view.dart';
import '../modules/view_more/bindings/view_more_binding.dart';
import '../modules/view_more/views/view_more_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      children: [
        GetPage(
          name: _Paths.HOME,
          page: () => const HomeView(),
          binding: HomeBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.REGISTRATION_SUCCESSFUL,
      page: () => const RegistrationSuccessfulView(),
      binding: RegistrationSuccessfulBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASSWORD,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: _Paths.VERIFICATION,
      page: () => const VerificationView(),
      binding: VerificationBinding(),
    ),
    GetPage(
      name: _Paths.SET_PASSWORD,
      page: () => const SetPasswordView(),
      binding: SetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.MARKET_WATCH,
      page: () => const MarketWatchView(),
      binding: MarketWatchBinding(),
    ),
    GetPage(
      name: _Paths.ORDERS,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: _Paths.STRATEGIES,
      page: () => const StrategiesView(),
      binding: StrategiesBinding(),
    ),
    GetPage(
      name: _Paths.VIEW_MORE,
      page: () => const ViewMoreView(),
      binding: ViewMoreBinding(),
    ),
    GetPage(
      name: _Paths.TEXT_FIELD_TEST,
      page: () => const TextFieldTestView(),
      binding: TextFieldTestBinding(),
    ),
    GetPage(
      name: _Paths.INSIDE_STOCK,
      page: () => const InsideStockView(),
      binding: InsideStockBinding(),
      children: [
        GetPage(
          name: _Paths.INSIDE_STOCK,
          page: () => const InsideStockView(),
          binding: InsideStockBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.LIVE_STRATEGIES,
      page: () => const LiveStrategiesView(),
      binding: LiveStrategiesBinding(),
    ),
    GetPage(
      name: _Paths.ALL_STRATEGIES,
      page: () => const AllStrategiesView(),
      binding: AllStrategiesBinding(),
    ),
    GetPage(
      name: _Paths.STRATEGIES_DETAIL,
      page: () => const StrategiesDetailView(),
      binding: StrategiesDetailBinding(),
    ),
    GetPage(
      name: _Paths.STRATEGIES_INSIDE,
      page: () => const StrategiesInsideView(),
      binding: StrategiesInsideBinding(),
    ),
    GetPage(
      name: _Paths.SUBSCRIPTION_SETUP,
      page: () => const SubscriptionSetupView(),
      binding: SubscriptionSetupBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.ADD_MARKET_WATCH,
      page: () => const AddMarketWatchView(),
      binding: AddMarketWatchBinding(),
    ),
    GetPage(
      name: _Paths.BUY_SELL,
      page: () => const BuySellView(),
      binding: BuySellBinding(),
    ),
  ];
}
