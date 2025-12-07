import 'package:expense_management_app/app/modules/Budget/bindings/budget_binding.dart';
import 'package:expense_management_app/app/modules/Budget/views/budget_view.dart';
import 'package:expense_management_app/app/modules/add_bill/bindings/add_bill_binding.dart';
import 'package:expense_management_app/app/modules/add_bill/views/add_bill_view.dart';
import 'package:expense_management_app/app/modules/add_budget/bindings/add_budget_binding.dart';
import 'package:expense_management_app/app/modules/add_budget/views/add_budget_view.dart';
import 'package:expense_management_app/app/modules/add_debt/bindings/add_debt_binding.dart';
import 'package:expense_management_app/app/modules/add_debt/views/add_debt_view.dart';
import 'package:expense_management_app/app/modules/add_expense/bindings/add_expense_binding.dart';
import 'package:expense_management_app/app/modules/add_expense/views/add_expense_view.dart';
import 'package:expense_management_app/app/modules/add_goal/bindings/add_goal_binding.dart';
import 'package:expense_management_app/app/modules/add_goal/views/add_goal_view.dart';
import 'package:expense_management_app/app/modules/add_income/bindings/add_income_binding.dart';
import 'package:expense_management_app/app/modules/add_income/views/add_income_view.dart';
import 'package:expense_management_app/app/modules/add_income_expense/bindings/add_income_expense_binding.dart';
import 'package:expense_management_app/app/modules/add_income_expense/views/add_income_expense_view.dart';
import 'package:expense_management_app/app/modules/add_investment/bindings/add_investment_binding.dart';
import 'package:expense_management_app/app/modules/add_investment/views/add_investment_view.dart';
import 'package:expense_management_app/app/modules/debt/bindings/debt_binding.dart';
import 'package:expense_management_app/app/modules/debt/views/debt_view.dart';
import 'package:expense_management_app/app/modules/debt_details/bindings/debt_details_binding.dart';
import 'package:expense_management_app/app/modules/debt_details/views/debt_details_view.dart';
import 'package:expense_management_app/app/modules/donation/bindings/donation_binding.dart';
import 'package:expense_management_app/app/modules/donation/views/donation_view.dart';
import 'package:expense_management_app/app/modules/entries/bindings/entries_binding.dart';
import 'package:expense_management_app/app/modules/entries/views/entries_view.dart';
import 'package:expense_management_app/app/modules/home/bindings/home_bindings.dart';
import 'package:expense_management_app/app/modules/home/views/home_view.dart';
import 'package:expense_management_app/app/modules/investment/bindings/investment_binding.dart';
import 'package:expense_management_app/app/modules/investment/views/investment_view.dart';
import 'package:expense_management_app/app/modules/login/bindings/login_binding.dart';
import 'package:expense_management_app/app/modules/login/views/login_view.dart';
import 'package:expense_management_app/app/modules/notifications/bindings/notification_binding.dart';
import 'package:expense_management_app/app/modules/notifications/views/notifications_view.dart';
import 'package:expense_management_app/app/modules/onboarding/bindings/onboarding_binding.dart';
import 'package:expense_management_app/app/modules/onboarding/views/onboarding_view.dart';

import 'package:expense_management_app/app/modules/procurement/bindings/procurent_binding.dart';
import 'package:expense_management_app/app/modules/procurement/views/procuremt_view.dart';
import 'package:expense_management_app/app/modules/remainders/bindings/remainders_binding.dart';

import 'package:expense_management_app/app/modules/remainders/views/remainders_view.dart';







import 'package:expense_management_app/app/modules/reset_password/bindings/reset_password_binding.dart';
import 'package:expense_management_app/app/modules/reset_password/views/reset_password_view.dart';
import 'package:expense_management_app/app/modules/savings/bindings/savings_binding.dart';
import 'package:expense_management_app/app/modules/savings/views/savings_view.dart';
import 'package:expense_management_app/app/modules/set_remainders/bindings/set_remainders_bindings.dart';
import 'package:expense_management_app/app/modules/set_remainders/views/set_remainders_views.dart';
import 'package:expense_management_app/app/modules/settings/bindings/settings_bindings.dart';
import 'package:expense_management_app/app/modules/settings/views/settings_view.dart';
import 'package:expense_management_app/app/modules/splash/bindings/splash_binding.dart';
import 'package:expense_management_app/app/modules/splash/views/splash_view.dart';
import 'package:expense_management_app/app/modules/total_balance/bindings/total_balance_binding.dart';
import 'package:expense_management_app/app/modules/total_balance/views/total_balance_view.dart';
import 'package:expense_management_app/app/modules/total_expenses/bindings/total_expenses_binding.dart';
import 'package:expense_management_app/app/modules/total_expenses/views/total_expenses_view.dart';
import 'package:expense_management_app/app/modules/total_income/bindings/total_income_binding.dart';
import 'package:expense_management_app/app/modules/total_income/views/total_income_view.dart';
import 'package:expense_management_app/app/modules/update_goal/bindings/update_goal_binding.dart';
import 'package:expense_management_app/app/modules/update_goal/views/update_goal_view.dart';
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
      name: _Paths.REMAINDERS,
      page: () => RemaindersView(),
      binding: RemaindersBinding(),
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
    GetPage(
      name: _Paths.SETTINGS,
      page: () => SettingsView(),
      binding: SettingsBinding(),
    ),

    GetPage(
      name: _Paths.ADD_BILL,
      page: () => AddBillView(),
      binding: AddBillBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BUDGET,
      page: () => AddBudgetView(),
      binding: AddBudgetBinding(),
    ),

    GetPage(
      name: _Paths.BUDGET,
      page: () => BudgetView(),
      binding: BudgetBinding(),
    ),
    GetPage(
      name: _Paths.UPDATE_GOAL,
      page: () => UpdateGoalView(),
      binding: UpdateGoalBinding(),
    ),
    GetPage(
      name: _Paths.DEBT,
      page: () => DebtView(),
      binding: DebtBinding(),
    ),
    GetPage(
      name: _Paths.INVESTMENT,
      page: () => InvestmentView(),
      binding: InvestmentBinding(),
    ),
    GetPage(
      name: _Paths.DONATION,
      page: () => DonationView(),
      binding: DonationBinding(),
    ),
    GetPage(
      name: _Paths.ADD_DEBT,
      page: () => AddDebtView(),
      binding:AddDebtBinding() ,
    ),
    GetPage(
      name: _Paths.DEBT_DETAILS,
      page: () => DebtDetailsView(),
      binding: DebtDetailsBinding() ,
    ),
    GetPage(
      name: _Paths.ADD_INVESTMENT,
      page: () => AddInvestmentView(),
      binding: AddInvestmentBinding() ,
    ),
    GetPage(
      name: _Paths.TOTAL_INCOME,
      page: () => TotalIncomeView(),
      binding: TotalIncomeBinding() ,
    ),
    GetPage(
      name: _Paths.TOTAL_BALANCE,
      page: () => TotalBalanceView(),
      binding: TotalBalanceBinding()
    ),



  ];
}
