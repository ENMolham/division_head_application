import 'package:division_head_application/Core/error/network_exceptions.dart';
import 'package:division_head_application/Core/extension/screen_size_extension.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/Data/Model/detailes_complaints_page_entity.dart';
import 'package:division_head_application/Features/User/detailes_complaints_page/cubit/detailes_complaints_page_cubit.dart';
import 'package:division_head_application/Features/Widgets/custom_error.dart';
import 'package:division_head_application/Features/Widgets/detailes_complaints_page/custom_container_attachments_complaint.dart';
import 'package:division_head_application/Features/Widgets/detailes_complaints_page/custom_container_detailes_complaint.dart';
import 'package:division_head_application/Features/Widgets/detailes_complaints_page/custom_container_logs_record_complaint.dart';
import 'package:division_head_application/Features/Widgets/detailes_complaints_page/custom_container_replies_complaint.dart';
import 'package:division_head_application/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailesComplaintsPage extends StatefulWidget {
  final String idComplaint;
  const DetailesComplaintsPage({super.key, required this.idComplaint});
  @override
  State<DetailesComplaintsPage> createState() => _DetailesComplaintsPageState();
}

class _DetailesComplaintsPageState extends State<DetailesComplaintsPage> {
  late final DetailesComplaintsPageCubit cubit;
  @override
  void initState() {
    super.initState();
    cubit = getIt<DetailesComplaintsPageCubit>();
    cubit.fakEmitdetailesComplaintsPage(widget.idComplaint);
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
            DetailesComplaintsPageCubit,
            DetailesComplaintsPageState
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
                          .read<DetailesComplaintsPageCubit>()
                          .fakEmitdetailesComplaintsPage(widget.idComplaint);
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
                      DetailesComplaintsPageEntity detailesComplaintsPageEntity,
                    ) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: CustomContainerDetailesComplaint(
                              entity: detailesComplaintsPageEntity,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: CustomContainerRepliesComplaint(
                                    entity: detailesComplaintsPageEntity,
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child:
                                            CustomContainerAttachmentsComplaint(
                                              entity:
                                                  detailesComplaintsPageEntity,
                                            ),
                                      ),
                                      Expanded(
                                        child:
                                            CustomContainerLogsRecordComplaint(
                                              entity:
                                                  detailesComplaintsPageEntity,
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
