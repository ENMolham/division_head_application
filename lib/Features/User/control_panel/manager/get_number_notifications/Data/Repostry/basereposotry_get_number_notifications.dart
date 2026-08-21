import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:dartz/dartz.dart';
import 'package:division_head_application/Features/User/control_panel/manager/get_number_notifications/Data/Model/get_number_notifications_entity.dart';

abstract class BaseReposotrygetNumberNotifications {
  Future<Either<NetworkExceptions, GetNumberNotificationsEntity>>
  getNumberNotifications();
}
