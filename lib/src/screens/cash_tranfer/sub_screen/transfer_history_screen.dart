import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/enums/money_transfer.dart';
import 'package:msvn/src/screens/cash_tranfer/model/status_history_model.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../main.dart';
import 'package:shared/modules/money_transfer/bloc/history/money_transfer_history_bloc_public.dart';

class TransferHistoryScreen extends StatefulWidget {
  String accountNo;
  MoneyTransferHistoryBloc moneyTransferHistoryBloc;
  TransferHistoryScreen({required this.accountNo, required this.moneyTransferHistoryBloc});

  @override
  State<TransferHistoryScreen> createState() => _TransferHistoryScreenState();
}

class _TransferHistoryScreenState extends State<TransferHistoryScreen> {

  late List<StatusHistoryModel> statusHistoryModel;

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  // final List<dynamic> data = [
  //   {
  //     'title': 'Chuyển tiền ra ngoài',
  //     'status': 'Đã xử lý',
  //     'fromAccount': 'Lê Thị Ngọc',
  //     'toAccount': '***000007',
  //     'money': '11,111,111',
  //     'time': '22/09/2022',
  //     'remark': 'Hello',
  //   },
  //   {
  //     'title': 'Chuyển tiền ra ngoài',
  //     'status': 'Đã xử lý',
  //     'fromAccount': 'Lê Thị Ngọc',
  //     'toAccount': '***000007',
  //     'money': '12,111,112',
  //     'time': '22/09/2022',
  //     'remark': 'Hi',
  //   },
  //   {
  //     'title': 'Chuyển tiền ra ngoài',
  //     'status': 'Đã xử lý',
  //     'fromAccount': 'Lê Thị Ngọc',
  //     'toAccount': '***000007',
  //     'money': '13,111,113',
  //     'time': '22/09/2022',
  //     'remark': 'Welcome',
  //   },
  //   {
  //     'title': 'Chuyển tiền ra ngoài',
  //     'status': 'Đã xử lý',
  //     'fromAccount': 'Lê Thị Ngọc',
  //     'toAccount': '***000007',
  //     'money': '14,111,114',
  //     'time': '22/09/2022',
  //     'remark': 'Chuyển tiền trước',
  //   },
  // ];

  void _onRefresh() async {
    widget.moneyTransferHistoryBloc.add(
      MoneyTransferHistory(
        accountNo: widget.accountNo,
        beginDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].beginDate!),
        endDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].endDate!),
        status: listStatusHistory[0].statusType!
      )
    );
    Timer(Duration(milliseconds: 100), () {
      _refreshController.refreshCompleted();
    });
  }

  @override
  Widget build(BuildContext context) {
    final double width = GetSize().getWidth(context) * 0.9;
    return SmartRefresher(
      enablePullDown: true,
      enablePullUp: false,
      controller: _refreshController,
      onRefresh: _onRefresh,
      child: Stack(
        children: [
          Container(
              padding: EdgeInsets.symmetric(
                horizontal: 15,
              ),
              child: BlocBuilder<MoneyTransferHistoryBloc, MoneyTransferHistoryState>(
                bloc:widget.moneyTransferHistoryBloc,
                builder: (context, state) {
                  // print("MoneyTransferState: "+state.toString());
                  if (state is MoneyTransferHistoryInitial) {
                    return Center(
                      child: SizedBox(
                        width: 30,
                        height: 30,
                        child: CircularProgressIndicator(
                          color: Colors.amber,
                        ),
                      ),
                    );
                  }
                  if(state is MoneyTransferHistoryFailure){
                    ShowToarCustom().showError(state.message);
                  }
                  if (state is MoneyTransferHistoryDone) {
                    if (state.moneyTransferHistoryModel.result!.length != 0) {
                    return ListView.builder(
                itemCount: state.moneyTransferHistoryModel.result!.length,
                itemBuilder: ((context, index) {
                  StatusMoneyTransfer statusType = processMoneyTransferStatus(state.moneyTransferHistoryModel.result![index].transferType!,
                    state.moneyTransferHistoryModel.result![index].status!);
                return Container(
                  margin: EdgeInsets.all(5),
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  width: width,
                  height: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Theme.of(context).shadowColor,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].transferType! == null
                            ? "-"
                            : statusType.transferText.toString(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.status.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                                  state.moneyTransferHistoryModel.result![index] == null
                                  ? "-"
                                  : state.moneyTransferHistoryModel.result![index].status! == null
                                  ? "-"
                                  : statusType.statusText.toString(),
                                  style: GlobalStyles.normalStyle.copyWith(
                                    fontSize: 16,
                                    color: statusType.statusColorType,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.Sending_Account.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].accountNo! == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].accountNo!.toString(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.Receiving_Account.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].receiverAccount! == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].receiverAccount!.toString(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.Amount.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].amount! == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].amount!.convertDoubleNumber(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.Request_Date.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                                ? "-"
                                : state.moneyTransferHistoryModel.result![index].transDate! == null
                                    ? "-"
                                    : convertTimeString(state
                                    .moneyTransferHistoryModel
                                    .result![index]
                                    .transDate!.toString()),
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE, fontSize: 14),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.Remark.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).hintColor,
                            ),
                          ),
                          Text(
                            state.moneyTransferHistoryModel.result![index] == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].remark! == null
                            ? "-"
                            : state.moneyTransferHistoryModel.result![index].remark!.toString(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
                }),
               );
                    } else {
                      return Padding(
                        padding: EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              LocaleKeys.No_data_to_display.tr(),
                              style: TextStyle(fontSize: 15),
                            ),
                          ],
                        ),
                      );
                    }
                  } else {
                    return Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            LocaleKeys.No_data_to_display.tr(),
                            style: TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    );
                  }
                },
              )),
        ],
      ),
    );
  }
}