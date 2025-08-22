import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/money_transfer.dart';
import 'package:msvn/src/screens/cash_tranfer/model/status_history_model.dart';
import 'package:msvn/src/widgets/error_alert.dart';
import 'package:shared/modules/money_transfer/bloc/history/money_transfer_history_bloc_public.dart';

DateTime fromDate = listStatusHistory[0].beginDate!;
DateTime toDate = listStatusHistory[0].endDate!;
DateTime initialFromDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day - 91);
DateTime initialToDate = DateTime(
    DateTime.now().year, DateTime.now().month, DateTime.now().day - 1);

String textStatus = LocaleKeys.all.tr();
num? itemStatus;

class MoneyTransferHistoryFilter extends StatefulWidget {
  String accountNo;

  MoneyTransferHistoryFilter({
    Key? key,
    required this.accountNo,
  }) : super(key: key);

  @override
  State<MoneyTransferHistoryFilter> createState() => _MoneyTransferHistoryFilterState();
}

class _MoneyTransferHistoryFilterState extends State<MoneyTransferHistoryFilter> {
  late MoneyTransferStatusBloc moneyTransferStatusBloc;
  late MoneyTransferHistoryBloc moneyTransferHistoryBloc;
  late List<StatusHistoryModel> statusHistoryModel;

  TextEditingController minController = TextEditingController();
  TextEditingController maxController = TextEditingController();

  static List listHistoryType = [-1, 3, 4, 5, 9, 10];//Type Status History

  @override
  void initState() {
    moneyTransferStatusBloc = MoneyTransferController().moneyTransferStatusBloc;
    moneyTransferHistoryBloc = MoneyTransferController().moneyTransferHistoryBloc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final double width = GetSize().getWidth(context) * 0.4;
    final double height = GetSize().getWidth(context) * 0.1;
    return Dialog(
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Container(
          height: 300,
          padding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).dialogBackgroundColor,
            // color: ColorConstants().grey2MBKE,
            borderRadius: BorderRadius.circular(
              8,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            textStatus = LocaleKeys.all.tr();
                            fromDate = initialFromDate;
                            toDate = initialToDate;
                          });
                        },
                        icon: Icon(
                          Icons.restore,
                          size: 30,
                          color: ColorConstants().white1MBKE
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.close,
                          size: 30,
                          color: ColorConstants().white1MBKE
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height:43,
                    child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                LocaleKeys.status.tr(),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().grey15MBKE,
                                  fontSize: 16,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  showStatusHistory();
                                },
                                child: Container(
                                  width: width,
                                  height: height,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      width: 0.5,
                                      color: ColorConstants.white1MBKED
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        textStatus,
                                        style: GlobalStyles.normalStyle.copyWith(
                                          color: ColorConstants().blue1MBKE,
                                          fontSize: 16,
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              )
                            ],
                          ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                          height:43,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                LocaleKeys.From_date.tr(),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().grey15MBKE,
                                  fontSize: 16,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => showDatePicker(
                                  context: context,
                                  initialDate: listStatusHistory[0].beginDate!,
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(2100),
                                ).then((value) {
                                  if (value != null) {
                                    setState(() {
                                      var update = DateTime(
                                        value.year,
                                        value.month,
                                        value.day,
                                      );
                                      fromDate = update;
                                    });
                                  }
                                }),
                                child: Container(
                                  width: width,
                                  height: height,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      width: 0.5,
                                      color: ColorConstants.white1MBKED
                                    )
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(fromDate),
                                        style: GlobalStyles.normalStyle.copyWith(
                                          color: ColorConstants().blue1MBKE,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        color: ColorConstants().blue1MBKE,
                                        size: 16,
                                      )
                                    ],
                                  ),
                                )
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Container(
                          height:43,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                LocaleKeys.To_date.tr(),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().grey15MBKE,
                                  fontSize: 16,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => showDatePicker(
                                  context: context,
                                  initialDate: listStatusHistory[0].endDate!,
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime(2100),
                                ).then((value) {
                                  if (value != null) {
                                    setState(() {
                                      var update = DateTime(
                                        value.year,
                                        value.month,
                                        value.day,
                                      );
                                      toDate = update;
                                    });
                                  }
                                }),
                                child: Container (
                                  width: width,
                                  height: height,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      width: 0.5,
                                      color: ColorConstants.white1MBKED,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        DateFormat('dd/MM/yyyy')
                                            .format(toDate)
                                            .toString(),
                                        style: GlobalStyles.normalStyle.copyWith(
                                          color: ColorConstants().blue1MBKE,
                                          fontSize: 16,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        color: ColorConstants().blue1MBKE,
                                        size: 16,
                                      )
                                    ],
                                  ),
                                )
                              ),
                            ],
                          ),
                        ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 1),
                    width: GetSize().getWidth(context) * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: ColorConstants().blue1MBKE,
                    ),
                    child: MaterialButton(
                      height: 5,
                      onPressed: () {
                        if (fromDate.compareTo(toDate) > 0) {
                          showErrorAlert(
                            context,
                            LocaleKeys.ECI251.tr(),
                          );
                        } else {
                          if (toDate.compareTo(initialToDate) > 0) {
                            showErrorAlert(
                              context,
                              LocaleKeys.ECI381.tr(),
                            );
                          } else if (fromDate.compareTo(initialFromDate) < 0) {
                            showErrorAlert(
                              context,
                              LocaleKeys.ECI249.tr(),
                            );
                          } else {
                            setState(() {
                              listStatusHistory[0].beginDate = fromDate;
                              listStatusHistory[0].endDate = toDate;
                              listStatusHistory[0].statusType = itemStatus ?? -1;// All type
                            });
                            moneyTransferHistoryBloc.add(MoneyTransferHistory(
                              accountNo: widget.accountNo,
                              beginDate: DateFormat('yyyyMMdd').format(fromDate),
                              endDate: DateFormat('yyyyMMdd').format(toDate),
                              status: itemStatus ?? -1//All type
                              )
                            );
                            Navigator.pop(context);
                          }
                        }
                      },
                      child: Text(
                        LocaleKeys.Search.tr(),
                        style: GlobalStyles.normalStyle.copyWith(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> showErrorAlert(BuildContext context, String title) {
    return showDialog(
        context: context,
        builder: (context) {
          return ErrorAlert(
            title: title,
          );
        });
  }

  Future<dynamic> showStatusHistory() {
    return showDialog(
      barrierColor: Colors.white.withOpacity(0),
      barrierDismissible: true,
        context: context,
        builder: (context) {
          final double width = GetSize().getWidth(context) * 0.1;
          final double height = GetSize().getWidth(context) * 0.1;
          return Dialog(
            insetPadding: EdgeInsets.all(100),
            child: Container(
              width: 50,
              height: 200,
              color: Colors.black,
              child: ListView.builder(
                itemCount: listHistoryType.length,
                itemBuilder: (context, index) {
                  HistoryMoneyTransfer statusType = processMoneyTransferHistory(listHistoryType[index]);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        textStatus = statusType.statusText.toString();
                        itemStatus = listHistoryType[index];
                        Navigator.pop(context);
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: 10, top: 5, right: 10, bottom: 5),
                      child: Text(
                        statusType.statusText.toString(),
                        style: TextStyle(
                          fontSize: 16
                        ),
                      ),
                    )
                  );
                },
              ),
            ),
          );
        });
  }
}