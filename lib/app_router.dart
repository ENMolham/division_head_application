import 'package:division_head_application/Core/utils/shared_preference_utils.dart';
import 'package:division_head_application/Features/Auth/login/presentation/login_page.dart';
import 'package:division_head_application/Features/User/complaints_page/presentation/complaints_page.dart';
import 'package:division_head_application/Features/User/control_panel/presentation/control_panel_page.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/presentation/detailes_complaints_page.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/presentation/detailes_transactions_page.dart';
import 'package:division_head_application/Features/User/employee_detailes_page/presentation/employee_detailes_page.dart';
import 'package:division_head_application/Features/User/employees_page/presentation/employees_page.dart';
import 'package:division_head_application/Features/User/transactions_page/presentation/transactions_page.dart';
import 'package:division_head_application/Features/User/navbar/navbar.dart';
import 'package:division_head_application/injection.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const String login = '/login';
  static const String controlPanel = '/control-panel';
  static const String transactions = '/transactions';
  static const String archivedTransactions = '/transactions/archived';
  static const String employees = '/employees';
  static const String complaints = '/complaints';
  static String transactionDetails(String transactionId) =>
      '/transactions/details/$transactionId';
  static String archivedTransactionDetails(String transactionId) =>
      '/transactions/archived/details/$transactionId';
  static String employeeDetails(String employeeId) =>
      '/employees/details/$employeeId';
  static String employeeTransactionDetails(
    String employeeId,
    String transactionId,
  ) => '/employees/details/$employeeId/transactions/$transactionId';
  static String complaintDetails(String complaintId) =>
      '/complaints/details/$complaintId';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  redirect: (context, state) {
    final prefs = getIt<SharedPreferencesUtils>();
    final isLoggedIn = prefs.getUserName().isNotEmpty;
    final isLoginPage = state.matchedLocation == AppRoutes.login;
    if (!isLoggedIn && !isLoginPage) return AppRoutes.login;
    if (isLoggedIn && isLoginPage) return AppRoutes.controlPanel;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        final prefs = getIt<SharedPreferencesUtils>();
        return Navbar(
          nameUser: prefs.getUserName(),
          imageUserUrl: prefs.getImageUrl(),
          governmentEntityUser: prefs.getGovernmentEntity(),
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.controlPanel,
          builder: (context, state) => const ControlPanelPage(),
        ),

        // ─── المعاملات ───────────────────────────────────────
        GoRoute(
          path: AppRoutes.transactions,
          builder: (context, state) => TransactionsPage(isArchived: false),
          routes: [
            GoRoute(
              path: 'details/:transactionId',
              builder: (context, state) => DetailesTransactionsPage(
                id: state.pathParameters['transactionId']!,
                isMyTransaction: state.extra as bool,
              ),
            ),

            // ─── الأرشيف ──────────────────────────────────────
            GoRoute(
              path: 'archived',
              builder: (context, state) => TransactionsPage(isArchived: true),
              routes: [
                GoRoute(
                  path: 'details/:transactionId',
                  builder: (context, state) => DetailesTransactionsPage(
                    id: state.pathParameters['transactionId']!,
                    isMyTransaction: state.extra as bool,
                  ),
                ),
              ],
            ),
          ],
        ),

        // ─── الموظفون ─────────────────────────────────────────
        GoRoute(
          path: AppRoutes.employees,
          builder: (context, state) => const EmployeesPage(),
          routes: [
            GoRoute(
              path: 'details/:employeeId',
              builder: (context, state) => EmployeeDetailesPage(
                idEmployee: state.pathParameters['employeeId']!,
              ),
              routes: [
                GoRoute(
                  path: 'transactions/:transactionId',
                  builder: (context, state) => DetailesTransactionsPage(
                    id: state.pathParameters['transactionId']!,
                    isMyTransaction: false,
                  ),
                ),
              ],
            ),
          ],
        ),

        // ─── الشكاوى ──────────────────────────────────────────
        GoRoute(
          path: AppRoutes.complaints,
          builder: (context, state) => const ComplaintsPage(),
          routes: [
            GoRoute(
              path: 'details/:complaintId',
              builder: (context, state) => DetailesComplaintsPage(
                idComplaint: state.pathParameters['complaintId']!,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
