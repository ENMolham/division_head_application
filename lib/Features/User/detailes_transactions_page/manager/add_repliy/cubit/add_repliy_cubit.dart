import 'dart:async';

import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/manager/add_repliy/Data/Model/add_repliy_entity.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/manager/add_repliy/Data/Repostry/basereposotry_add_repliy.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'add_repliy_state.dart';
part 'add_repliy_cubit.freezed.dart';

@injectable
class AddRepliyCubit extends Cubit<AddRepliyState> {
  AddRepliyCubit(this._baseReposotryaddRepliy)
    : super(const AddRepliyState.initial());

  final BaseReposotryaddRepliy _baseReposotryaddRepliy;

  Future<void> emitaddRepliy(
    String idTransaction,
    List<PlatformFile>? files,
    String? text,
    bool isTransaction,
  ) async {
    emit(const AddRepliyState.loading());
    if (isClosed) return;
    final response = await _baseReposotryaddRepliy.addRepliy(
      idTransaction,
      files,
      text,
      isTransaction,
    );
    response.fold((l) => emit(AddRepliyState.error(l)), (r) {
      emit(AddRepliyState.success(r));
    });
  }

  // Future<void> fakEmitaddRepliy(
  //   String idTransaction,
  //   List<PlatformFile>? files,
  //   String? text,
  //   bool isTransaction,
  // ) async {
  //   emit(const AddRepliyState.loading());
  //   if (isClosed) return;
  //   await Future.delayed(const Duration(milliseconds: 1500));
  //   emit(
  //     AddRepliyState.success(AddRepliyEntity(message: "تم ارسال الرد بنجاح")),
  //   );
  //   return;
  // }
}
