// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'Core/api/api_consumer.dart' as _i989;
import 'Core/api/dio_consumer.dart' as _i425;
import 'Core/api/logging_interceptor.dart' as _i777;
import 'Core/error/error_interceptor.dart' as _i731;
import 'Core/Network/network_info.dart' as _i1071;
import 'Core/third_party_injection.dart' as _i540;
import 'Core/utils/shared_preference_utils.dart' as _i131;
import 'Features/Auth/login/cubit/login_cubit.dart' as _i323;
import 'Features/Auth/login/cubit/login_password_visibility_cubit.dart' as _i72;
import 'Features/Auth/login/Data/Repostry/basereposotry_login.dart' as _i848;
import 'Features/Auth/login/Data/Repostry/login_reposotry.dart' as _i983;
import 'Features/Auth/login/Data/Web%20Service/login_webservice.dart' as _i786;
import 'Features/Auth/logout/cubit/logout_cubit.dart' as _i883;
import 'Features/Auth/logout/Data/Repostry/basereposotry_logout.dart' as _i926;
import 'Features/Auth/logout/Data/Repostry/logout_reposotry.dart' as _i233;
import 'Features/Auth/logout/Data/Web%20Service/logout_webservice.dart'
    as _i515;
import 'Features/User/complaints_page/cubit/complaints_page_cubit.dart'
    as _i775;
import 'Features/User/complaints_page/Data/Repostry/basereposotry_complaints_page.dart'
    as _i171;
import 'Features/User/complaints_page/Data/Repostry/complaints_page_reposotry.dart'
    as _i709;
import 'Features/User/complaints_page/Data/Web%20Service/complaints_page_webservice.dart'
    as _i828;
import 'Features/User/control_panel/manager/complaints_section/cubit/complaints_section_cubit.dart'
    as _i941;
import 'Features/User/control_panel/manager/complaints_section/Data/Repostry/basereposotry_complaints_section.dart'
    as _i742;
import 'Features/User/control_panel/manager/complaints_section/Data/Repostry/complaints_section_reposotry.dart'
    as _i982;
import 'Features/User/control_panel/manager/complaints_section/Data/Web%20Service/complaints_section_webservice.dart'
    as _i122;
import 'Features/User/control_panel/manager/division_section/cubit/division_section_cubit.dart'
    as _i91;
import 'Features/User/control_panel/manager/division_section/Data/Repostry/basereposotry_division_section.dart'
    as _i772;
import 'Features/User/control_panel/manager/division_section/Data/Repostry/division_section_reposotry.dart'
    as _i635;
import 'Features/User/control_panel/manager/division_section/Data/Web%20Service/division_section_webservice.dart'
    as _i1034;
import 'Features/User/control_panel/manager/get_number_notifications/cubit/get_number_notifications_cubit.dart'
    as _i620;
import 'Features/User/control_panel/manager/get_number_notifications/Data/Repostry/basereposotry_get_number_notifications.dart'
    as _i215;
import 'Features/User/control_panel/manager/get_number_notifications/Data/Repostry/get_number_notifications_reposotry.dart'
    as _i793;
import 'Features/User/control_panel/manager/get_number_notifications/Data/Web%20Service/get_number_notifications_webservice.dart'
    as _i104;
import 'Features/User/control_panel/manager/transactions_section/cubit/transactions_section_cubit.dart'
    as _i620;
import 'Features/User/control_panel/manager/transactions_section/Data/Repostry/basereposotry_transactions_section.dart'
    as _i815;
import 'Features/User/control_panel/manager/transactions_section/Data/Repostry/transactions_section_reposotry.dart'
    as _i379;
import 'Features/User/control_panel/manager/transactions_section/Data/Web%20Service/transactions_section_webservice.dart'
    as _i300;
import 'Features/User/detailes_complaints_page/cubit/detailes_complaints_page_cubit.dart'
    as _i141;
import 'Features/User/detailes_complaints_page/Data/Repostry/basereposotry_detailes_complaints_page.dart'
    as _i963;
import 'Features/User/detailes_complaints_page/Data/Repostry/detailes_complaints_page_reposotry.dart'
    as _i943;
import 'Features/User/detailes_complaints_page/Data/Web%20Service/detailes_complaints_page_webservice.dart'
    as _i720;
import 'Features/User/detailes_transactions_page/cubit/detailes_transactions_page_cubit.dart'
    as _i608;
import 'Features/User/detailes_transactions_page/Data/Repostry/basereposotry_detailes_transactions_page.dart'
    as _i191;
import 'Features/User/detailes_transactions_page/Data/Repostry/detailes_transactions_page_reposotry.dart'
    as _i69;
import 'Features/User/detailes_transactions_page/Data/Web%20Service/detailes_transactions_page_webservice.dart'
    as _i856;
import 'Features/User/detailes_transactions_page/manager/add_repliy/cubit/add_repliy_cubit.dart'
    as _i1031;
import 'Features/User/detailes_transactions_page/manager/add_repliy/Data/Repostry/add_repliy_reposotry.dart'
    as _i770;
import 'Features/User/detailes_transactions_page/manager/add_repliy/Data/Repostry/basereposotry_add_repliy.dart'
    as _i462;
import 'Features/User/detailes_transactions_page/manager/add_repliy/Data/Web%20Service/add_repliy_webservice.dart'
    as _i765;
import 'Features/User/detailes_transactions_page/manager/change_status/cubit/change_status_cubit.dart'
    as _i923;
import 'Features/User/detailes_transactions_page/manager/change_status/Data/Repostry/basereposotry_change_status.dart'
    as _i429;
import 'Features/User/detailes_transactions_page/manager/change_status/Data/Repostry/change_status_reposotry.dart'
    as _i410;
import 'Features/User/detailes_transactions_page/manager/change_status/Data/Web%20Service/change_status_webservice.dart'
    as _i569;
import 'Features/User/employee_detailes_page/cubit/employee_detailes_page_cubit.dart'
    as _i5;
import 'Features/User/employee_detailes_page/Data/Repostry/basereposotry_employee_detailes_page.dart'
    as _i17;
import 'Features/User/employee_detailes_page/Data/Repostry/employee_detailes_page_reposotry.dart'
    as _i616;
import 'Features/User/employee_detailes_page/Data/Web%20Service/employee_detailes_page_webservice.dart'
    as _i6;
import 'Features/User/employees_page/cubit/employees_page_cubit.dart' as _i371;
import 'Features/User/employees_page/Data/Repostry/basereposotry_employees_page.dart'
    as _i566;
import 'Features/User/employees_page/Data/Repostry/employees_page_reposotry.dart'
    as _i567;
import 'Features/User/employees_page/Data/Web%20Service/transactions_page_webservice.dart'
    as _i710;
import 'Features/User/notification_page/cubit/notification_cubit.dart' as _i912;
import 'Features/User/notification_page/Data/Repostry/basereposotry_notification.dart'
    as _i101;
import 'Features/User/notification_page/Data/Repostry/notification_reposotry.dart'
    as _i95;
import 'Features/User/notification_page/Data/Web%20Service/notification_webservice.dart'
    as _i927;
import 'Features/User/transactions_page/cubit/transactions_page_cubit.dart'
    as _i146;
import 'Features/User/transactions_page/Data/Repostry/basereposotry_transactions_page.dart'
    as _i1038;
import 'Features/User/transactions_page/Data/Repostry/transactions_page_reposotry.dart'
    as _i638;
import 'Features/User/transactions_page/Data/Web%20Service/transactions_page_webservice.dart'
    as _i139;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final thirdPartyInjection = _$ThirdPartyInjection();
    gh.factory<_i72.LoginPasswordVisibilityCubit>(
      () => _i72.LoginPasswordVisibilityCubit(),
    );
    gh.singleton<_i777.LoggingInterceptor>(() => _i777.LoggingInterceptor());
    gh.singleton<_i731.ErrorInterceptor>(() => _i731.ErrorInterceptor());
    gh.singleton<_i361.Dio>(() => thirdPartyInjection.dio);
    gh.singleton<_i895.Connectivity>(() => thirdPartyInjection.connectivity);
    gh.singleton<_i131.SharedPreferencesUtils>(
      () => thirdPartyInjection.sharedPreferencesUtils,
    );
    gh.lazySingleton<_i1071.NetworkInfo>(
      () => _i1071.NetworkInfoImpl(connectivity: gh<_i895.Connectivity>()),
    );
    gh.singleton<_i989.ApiConsumer>(() => _i425.DioConsumer(gh<_i361.Dio>()));
    gh.singleton<_i720.DetailesComplaintsPageWebService>(
      () => _i720.DetailesComplaintsPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i300.TransactionsSectionWebService>(
      () => _i300.TransactionsSectionWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i815.BaseReposotrytransactionsSection>(
      () => _i379.TransactionsSectionReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        transactionsSectionWebService:
            gh<_i300.TransactionsSectionWebService>(),
      ),
    );
    gh.singleton<_i122.ComplaintsSectionWebService>(
      () => _i122.ComplaintsSectionWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i927.NotificationWebService>(
      () => _i927.NotificationWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i515.LogOutWebService>(
      () => _i515.LogOutWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i139.TransactionsPageWebService>(
      () => _i139.TransactionsPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i742.BaseReposotrycomplaintsSection>(
      () => _i982.ComplaintsSectionReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        complaintsSectionWebService: gh<_i122.ComplaintsSectionWebService>(),
      ),
    );
    gh.singleton<_i710.EmployeesPageWebService>(
      () => _i710.EmployeesPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i1034.DivisionSectionWebService>(
      () => _i1034.DivisionSectionWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i6.EmployeeDetailesPageWebService>(
      () => _i6.EmployeeDetailesPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i101.BaseReposotrynotification>(
      () => _i95.NotificationReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        notificationWebService: gh<_i927.NotificationWebService>(),
      ),
    );
    gh.factory<_i620.TransactionsSectionCubit>(
      () => _i620.TransactionsSectionCubit(
        gh<_i815.BaseReposotrytransactionsSection>(),
      ),
    );
    gh.singleton<_i17.BaseReposotryemployeeDetailesPage>(
      () => _i616.EmployeeDetailesPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        employeeDetailesPageWebService:
            gh<_i6.EmployeeDetailesPageWebService>(),
      ),
    );
    gh.factory<_i5.EmployeeDetailesPageCubit>(
      () => _i5.EmployeeDetailesPageCubit(
        gh<_i17.BaseReposotryemployeeDetailesPage>(),
      ),
    );
    gh.singleton<_i569.ChangeStatusWebService>(
      () => _i569.ChangeStatusWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i828.ComplaintsPageWebService>(
      () => _i828.ComplaintsPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i786.LoginWebService>(
      () => _i786.LoginWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i104.GetNumberNotificationsWebService>(
      () => _i104.GetNumberNotificationsWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i171.BaseReposotrycomplaintsPage>(
      () => _i709.ComplaintsPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        complaintsPageWebService: gh<_i828.ComplaintsPageWebService>(),
      ),
    );
    gh.singleton<_i856.DetailesTransactionsPageWebService>(
      () =>
          _i856.DetailesTransactionsPageWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i765.AddRepliyWebService>(
      () => _i765.AddRepliyWebServiceImpl(gh<_i989.ApiConsumer>()),
    );
    gh.singleton<_i462.BaseReposotryaddRepliy>(
      () => _i770.AddRepliyReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        addRepliyWebService: gh<_i765.AddRepliyWebService>(),
      ),
    );
    gh.singleton<_i566.BaseReposotryemployeesPage>(
      () => _i567.EmployeesPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        employeesPageWebService: gh<_i710.EmployeesPageWebService>(),
      ),
    );
    gh.singleton<_i963.BaseReposotrydetailesComplaintsPage>(
      () => _i943.DetailesComplaintsPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        detailesComplaintsPageWebService:
            gh<_i720.DetailesComplaintsPageWebService>(),
      ),
    );
    gh.singleton<_i1038.BaseReposotrytransactionsPage>(
      () => _i638.TransactionsPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        transactionsPageWebService: gh<_i139.TransactionsPageWebService>(),
      ),
    );
    gh.factory<_i912.NotificationCubit>(
      () => _i912.NotificationCubit(gh<_i101.BaseReposotrynotification>()),
    );
    gh.factory<_i941.ComplaintsSectionCubit>(
      () => _i941.ComplaintsSectionCubit(
        gh<_i742.BaseReposotrycomplaintsSection>(),
      ),
    );
    gh.singleton<_i848.BaseReposotryLogin>(
      () => _i983.LoginReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        loginWebService: gh<_i786.LoginWebService>(),
      ),
    );
    gh.factory<_i371.EmployeesPageCubit>(
      () => _i371.EmployeesPageCubit(gh<_i566.BaseReposotryemployeesPage>()),
    );
    gh.singleton<_i191.BaseReposotrydetailesTransactionsPage>(
      () => _i69.DetailesTransactionsPageReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        detailesTransactionsPageWebService:
            gh<_i856.DetailesTransactionsPageWebService>(),
      ),
    );
    gh.singleton<_i215.BaseReposotrygetNumberNotifications>(
      () => _i793.GetNumberNotificationsReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        getNumberNotificationsWebService:
            gh<_i104.GetNumberNotificationsWebService>(),
      ),
    );
    gh.singleton<_i926.BaseReposotrylogOut>(
      () => _i233.LogOutReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        logOutWebService: gh<_i515.LogOutWebService>(),
      ),
    );
    gh.factory<_i146.TransactionsPageCubit>(
      () => _i146.TransactionsPageCubit(
        gh<_i1038.BaseReposotrytransactionsPage>(),
      ),
    );
    gh.factory<_i1031.AddRepliyCubit>(
      () => _i1031.AddRepliyCubit(gh<_i462.BaseReposotryaddRepliy>()),
    );
    gh.singleton<_i429.BaseReposotrychangeStatus>(
      () => _i410.ChangeStatusReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        changeStatusWebService: gh<_i569.ChangeStatusWebService>(),
      ),
    );
    gh.singleton<_i772.BaseReposotrydivisionSection>(
      () => _i635.DivisionSectionReposotryImpl(
        networkInfo: gh<_i1071.NetworkInfo>(),
        divisionSectionWebService: gh<_i1034.DivisionSectionWebService>(),
      ),
    );
    gh.factory<_i775.ComplaintsPageCubit>(
      () => _i775.ComplaintsPageCubit(gh<_i171.BaseReposotrycomplaintsPage>()),
    );
    gh.factory<_i923.ChangeStatusCubit>(
      () => _i923.ChangeStatusCubit(gh<_i429.BaseReposotrychangeStatus>()),
    );
    gh.factory<_i608.DetailesTransactionsPageCubit>(
      () => _i608.DetailesTransactionsPageCubit(
        gh<_i191.BaseReposotrydetailesTransactionsPage>(),
      ),
    );
    gh.factory<_i141.DetailesComplaintsPageCubit>(
      () => _i141.DetailesComplaintsPageCubit(
        gh<_i963.BaseReposotrydetailesComplaintsPage>(),
      ),
    );
    gh.factory<_i883.LogOutCubit>(
      () => _i883.LogOutCubit(
        gh<_i926.BaseReposotrylogOut>(),
        gh<_i131.SharedPreferencesUtils>(),
      ),
    );
    gh.factory<_i323.LoginCubit>(
      () => _i323.LoginCubit(
        gh<_i848.BaseReposotryLogin>(),
        gh<_i131.SharedPreferencesUtils>(),
      ),
    );
    gh.factory<_i620.GetNumberNotificationsCubit>(
      () => _i620.GetNumberNotificationsCubit(
        gh<_i215.BaseReposotrygetNumberNotifications>(),
      ),
    );
    gh.factory<_i91.DivisionSectionCubit>(
      () => _i91.DivisionSectionCubit(gh<_i772.BaseReposotrydivisionSection>()),
    );
    return this;
  }
}

class _$ThirdPartyInjection extends _i540.ThirdPartyInjection {}
