import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/Data/Model/detailes_transactions_page_entity.dart';
import 'package:division_head_application/Features/User/detailes_transactions_page/cubit/detailes_transactions_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_container_attachments.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_container_detailes.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_container_logs_record.dart';
import 'package:division_head_application/Features/Widgets/detailes_transactions_page/custom_container_replies.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailesTransactionsPage extends StatefulWidget {
  final String id;
  final bool isMyTransaction;
  const DetailesTransactionsPage({
    super.key,
    required this.id,
    required this.isMyTransaction,
  });
  @override
  State<DetailesTransactionsPage> createState() =>
      _DetailesTransactionsPageState();
}

class _DetailesTransactionsPageState extends State<DetailesTransactionsPage> {
  late final DetailesTransactionsPageCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = getIt<DetailesTransactionsPageCubit>();
    cubit.fakEmitdetailesTransactionsPage(widget.id);
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Builder(
        builder: (context) {
          return BlocBuilder<
            DetailesTransactionsPageCubit,
            DetailesTransactionsPageState
          >(
            builder: (context, state) {
              return state.when(
                error: (NetworkExceptions networkExceptions) {
                  return CustomError(
                    width: context.screenWidth,
                    height: context.height(745),
                    iconsSize: context.iconSize(50),
                    error: NetworkExceptions.getErrorMessage(networkExceptions),
                    onPressed: () {
                      context
                          .read<DetailesTransactionsPageCubit>()
                          .fakEmitdetailesTransactionsPage(widget.id);
                    },
                    errorTextSize: context.fontSize(12),
                  );
                },
                initial: () => SizedBox(),
                loading: () {
                  return SizedBox(
                    child: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: context.width(4),
                      ),
                    ),
                  );
                },
                success:
                    (
                      DetailesTransactionsPageEntity
                      detailesTransactionsPageEntity,
                    ) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: CustomContainerDetailes(
                              entity: detailesTransactionsPageEntity,
                              isMyTransaction: widget.isMyTransaction,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: CustomContainerReplies(
                                    entity: detailesTransactionsPageEntity,
                                    isMyTransaction: widget.isMyTransaction,
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: CustomContainerAttachments(
                                          entity:
                                              detailesTransactionsPageEntity,
                                        ),
                                      ),
                                      Expanded(
                                        child: CustomContainerLogsRecord(
                                          entity:
                                              detailesTransactionsPageEntity,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
              );
            },
          );
        },
      ),
    );
  }
}
