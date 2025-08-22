import 'dart:async';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/enums/money_transfer.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shared/modules/money_transfer/bloc/status/money_transfer_status_bloc_public.dart';
import 'package:shared/modules/money_transfer/model/money_transfer_status_model.dart';

class TransferStatusScreen extends StatefulWidget {
  String accountNo;
  MoneyTransferStatusBloc moneyTransferStatusBloc;
  TransferStatusScreen({required this.accountNo, required this.moneyTransferStatusBloc});

  @override
  State<TransferStatusScreen> createState() => _TransferStatusScreenState();
}

class _TransferStatusScreenState extends State<TransferStatusScreen> {
 
  MoneyTransferStatusModel? moneyTransferStatusModel;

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
    widget.moneyTransferStatusBloc.add(
      MoneyTransferStatus(
        accountNo: widget.accountNo
        )
    );
    Timer(Duration(milliseconds: 100), () {
      _refreshController.refreshCompleted();
    });
  }

  TextEditingController textEditingController = new TextEditingController();

  TextEditingController noteEditingController = new TextEditingController();
  @override
  Widget build(BuildContext context) {
    final double width = GetSize().getWidth(context) * 0.9;
    // final double height = GetSize().getHeight(context) * 0.15;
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
              child: BlocBuilder<MoneyTransferStatusBloc, MoneyTransferStatusState>(
                bloc:widget.moneyTransferStatusBloc,
                builder: (context, state) {
                  // print("MoneyTransferStatusState: "+state.toString());
                  if (state is MoneyTransferStatusInitial) {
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
                  if(state is MoneyTransferStatusFailure){
                    ShowToarCustom().showError(state.message);
                  }
                  if (state is MoneyTransferStatusDone) {
                    if (state.moneyTransferStatusModel.result!.length != 0) {
              //  print("money transfer status: " + state.moneyTransferStatusModel.result![0].contractNo!);
              //  print("AccountNo: " + widget.accountNo);
                    return ListView.builder(
                itemCount: state.moneyTransferStatusModel.result!.length,
                itemBuilder: ((context, index) {
                  StatusMoneyTransfer mtsStatus = processMoneyTransferStatus(state.moneyTransferStatusModel.result![index].transferType!,
                    state.moneyTransferStatusModel.result![index].status!);
                return Container(
                  margin: EdgeInsets.all(5),
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  width: width,
                  height: 240,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Theme.of(context).shadowColor,
                    border: Border.all(
                      width: 0.5,
                      color: ColorConstants().grey12MBKE,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.moneyTransferStatusModel.result![index] == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].transferType! == null
                            ? "-"
                            : mtsStatus.transferText.toString(),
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
                                  state.moneyTransferStatusModel.result![index] == null
                                  ? "-"
                                  : state.moneyTransferStatusModel.result![index].status! == null
                                  ? "-"
                                  : mtsStatus.statusText.toString(),
                                  style: GlobalStyles.normalStyle.copyWith(
                                    fontSize: 16,
                                    color: mtsStatus.statusColorType,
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
                            state.moneyTransferStatusModel.result![index] == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].accountNo! == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].accountNo!.toString(),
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
                            state.moneyTransferStatusModel.result![index] == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].receiverAccount! == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].receiverAccount!.toString(),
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
                            state.moneyTransferStatusModel.result![index] == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].amount! == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].amount!.convertDoubleNumber(),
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
                            state.moneyTransferStatusModel.result![index] == null
                                ? "-"
                                : state.moneyTransferStatusModel.result![index].transTime! == null
                                    ? "-"
                                    : convertTimeString(state
                                    .moneyTransferStatusModel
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
                            state.moneyTransferStatusModel.result![index] == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].remark! == null
                            ? "-"
                            : state.moneyTransferStatusModel.result![index].remark!.toString(),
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
