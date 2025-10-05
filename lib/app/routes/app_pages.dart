import 'package:expense_management_app/app/modules/add_expense/bindings/add_expense_binding.dart';
import 'package:expense_management_app/app/modules/add_expense/views/add_expense_view.dart';
import 'package:expense_management_app/app/modules/add_goal/bindings/add_goal_binding.dart';
import 'package:expense_management_app/app/modules/add_goal/views/add_goal_view.dart';
import 'package:expense_management_app/app/modules/add_income/bindings/add_income_binding.dart';
import 'package:expense_management_app/app/modules/add_income/views/add_income_view.dart';
import 'package:expense_management_app/app/modules/add_income_expense/bindings/add_income_expense_binding.dart';
import 'package:expense_management_app/app/modules/add_income_expense/views/add_income_expense_view.dart';
import 'package:expense_management_app/app/modules/entries/bindings/entries_binding.dart';
import 'package:expense_management_app/app/modules/entries/views/entries_view.dart';
import 'package:expense_management_app/app/modules/home/bindings/home_bindings.dart';
import 'package:expense_management_app/app/modules/home/views/home_view.dart';
import 'package:expense_management_app/app/modules/login/bindings/login_binding.dart';
import 'package:expense_management_app/app/modules/login/views/login_view.dart';
import 'package:expense_management_app/app/modules/notifications/bindings/notification_binding.dart';
import 'package:expense_management_app/app/modules/notifications/views/notifications_view.dart';
import 'package:expense_management_app/app/modules/onboarding/bindings/onboarding_binding.dart';
import 'package:expense_management_app/app/modules/onboarding/views/onboarding_view.dart';
import 'package:expense_management_app/app/modules/overview/bindings/overview_binding.dart';
import 'package:expense_management_app/app/modules/overview/views/overview_view.dart';
import 'package:expense_management_app/app/modules/procurement/bindings/procurent_binding.dart';
import 'package:expense_management_app/app/modules/procurement/views/procuremt_view.dart';

import 'package:expense_management_app/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:expense_management_app/app/modules/reset_password/views/reset_password_view.dart';
import 'package:expense_management_app/app/modules/savings/bindings/savings_binding.dart';
import 'package:expense_management_app/app/modules/savings/views/savings_view.dart';
import 'package:expense_management_app/app/modules/set_remainders/bindings/set_remainders_bindings.dart';
import 'package:expense_management_app/app/modules/set_remainders/views/set_remainders_views.dart';
import 'package:expense_management_app/app/modules/settings/bindings/setting_binding.dart';
import 'package:expense_management_app/app/modules/settings/views/settings_view.dart';
import 'package:expense_management_app/app/modules/splash/bindings/splash_binding.dart';
import 'package:expense_management_app/app/modules/splash/views/splash_view.dart';
import 'package:expense_management_app/app/modules/total_expenses/bindings/total_expenses_binding.dart';
import 'package:expense_management_app/app/modules/total_expenses/views/total_expenses_view.dart';
import 'package:expense_management_app/app/modules/your_goal/bindings/your_goal_binding.dart';
import 'package:expense_management_app/app/modules/your_goal/views/your_goal_view.dart';
import 'package:get/get.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static final INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: _Paths.ONBOARDING,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.SAVINGS,
      page: () => SavingsView(),
      binding: SavingsBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () =>NotificationsView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.SET_REMAINDERS,
      page: () => SetRemaindersView(),
      binding: SetRemaindersBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_INCOME_EXPENSE,
      page: () =>AddIncomeExpenseView(),
      binding: AddIncomeExpenseBinding(),
    ),
    GetPage(
      name: _Paths.TOTAL_EXPENSES,
      page: () => TotalExpensesView(),
      binding: TotalExpensesBinding(),
    ),
    GetPage(
      name: _Paths.ADD_INCOME,
      page: () => AddIncomeView(),
      binding: AddIncomeBinding(),
    ),
    GetPage(
      name: _Paths.ADD_EXPENSE,
      page: () => AddExpenseView(),
      binding: AddExpenseBinding(),
    ),
    GetPage(
      name: _Paths.YOUR_GOAL,
      page: () => YourGoalView(),
      binding: YourGoalBinding(),
    ),
    GetPage(
      name: _Paths.ADD_GOAL,
      page: () => AddGoalView(),
      binding: AddGoalBinding(),
    ),
    GetPage(
      name: _Paths.ENTRIES,
      page: () => EntriesView(),
      binding: EntriesBinding(),
    ),
    GetPage(
      name: _Paths.PROCUREMENT,
      page: () => ProcurementView(),
      binding: ProcurementBinding(),
    ),


  ];
}
