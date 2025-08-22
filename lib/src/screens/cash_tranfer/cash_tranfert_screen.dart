import 'package:flutter/material.dart';

import 'package:msvn/main.dart';
import 'package:msvn/src/screens/cash_tranfer/model/status_history_model.dart';
import 'package:msvn/src/screens/cash_tranfer/sub_screen/money_transfer_screen.dart';
import 'package:msvn/src/screens/cash_tranfer/sub_screen/transfer_history_screen.dart';
import 'package:msvn/src/screens/cash_tranfer/sub_screen/transfer_status_screen.dart';
import 'package:msvn/src/screens/cash_tranfer/widget/money_transfer_history_filter.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:shared/modules/bank_account/bloc/sub_bank_account/bank_account_bloc_public.dart';
import 'package:shared/modules/money_transfer/bloc/status/money_transfer_status_bloc_public.dart';
import 'package:shared/modules/money_transfer/bloc/history/money_transfer_history_bloc_public.dart';
import 'package:shared/modules/money_transfer/bloc/transfer/money_transfer_bloc_public.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';

class CashTranferScreen extends StatefulWidget {
  const CashTranferScreen({super.key});

  @override
  State<CashTranferScreen> createState() => _CashTranferScreenState();
}

class _CashTranferScreenState extends State<CashTranferScreen> {
  late int indexSelect;
  late String accountNo;
  bool _visibleTransfer = false;
  bool _visibleFilter = false;
  static num _tabTransfer = 0;
  static num _tabStatus = 1;
  static num _tabHistory = 2;

  late MoneyTransferBloc moneyTransferBloc;
  late MoneyTransferStatusBloc moneyTransferStatusBloc;
  late MoneyTransferHistoryBloc moneyTransferHistoryBloc;
  late BankAccountBloc bankAccountBloc;
  late UserInformationBloc userInformationBloc;

  late List<StatusHistoryModel> statusmModel;

  @override
  void initState() {
    for (int i = 0; i < subAccoutList.length; i++) {
      if (subAccoutList[i].accountNo == selectAccout) {
        setState(() {
          indexSelect = i;
          accountNo = subAccoutList[indexSelect].accountNo!;
        });
      } else {
        setState(() {
          indexSelect = 0;
          accountNo = subAccoutList[indexSelect].accountNo!;
        });
      }
    }

    moneyTransferBloc = MoneyTransferController().moneyTransferBloc;
    moneyTransferBloc.add(MoneyTransfer(accountNo: accountNo));
    moneyTransferStatusBloc = MoneyTransferController().moneyTransferStatusBloc;
    moneyTransferStatusBloc.add(MoneyTransferStatus(accountNo: accountNo));
    moneyTransferHistoryBloc = MoneyTransferController().moneyTransferHistoryBloc;
    moneyTransferHistoryBloc.add(MoneyTransferHistory(
      accountNo: accountNo,
      beginDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].beginDate!),
      endDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].endDate!),
      status: listStatusHistory[0].statusType!
    ));
    bankAccountBloc = BankAccountController().bankAccountBloc;
    bankAccountBloc.add(getBankAccountDisable());
    userInformationBloc = UserInformationController().userInformationBloc;
    userInformationBloc.add(UserInformationGetCustomer(accountNo: accountNo));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              AutoSizeText(
                "Cash Transfer",
                style: GlobalStyles.boldStyle.copyWith(
                  color: ColorConstants().white1MBKE,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Visibility(
                visible: _visibleTransfer,
                child: ChangeAccout(spaceBetween: false, onChange: (i) {
                  setState(() {
                    moneyTransferStatusBloc.emit(MoneyTransferStatusInitial());
                    moneyTransferHistoryBloc.emit(MoneyTransferHistoryInitial());
                    accountNo = subAccoutList[i].accountNo! ?? subAccoutList[indexSelect].accountNo!;
                  });
                      moneyTransferStatusBloc.add(MoneyTransferStatus(accountNo: accountNo));
                      moneyTransferHistoryBloc.add(MoneyTransferHistory(
                        accountNo: accountNo,
                        beginDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].beginDate!),
                        endDate: DateFormat('yyyyMMdd').format(listStatusHistory[0].endDate!),
                        status: listStatusHistory[0].statusType!
                        )
                      );
                }),
              ),
              const SizedBox(
                width: 50
              ),
              Visibility(
                visible: _visibleFilter,
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return MoneyTransferHistoryFilter(
                          accountNo: accountNo,
                        );
                      }
                    )
                    .then((value) => setState(() {}));
                  },
                child: SvgPicture.asset("assets/images/svg/filter_icon.svg"),
              ),
              ),
            ],
          ),
          bottom: TabBar(
            onTap: (value) {
              setState(() {
                if (value == _tabTransfer) {
                  _visibleTransfer = false;
                  _visibleFilter = false;
                } else if (value == _tabHistory) {
                  _visibleFilter = true;
                  _visibleTransfer = true;
                } else {
                  _visibleFilter = false;
                  _visibleTransfer = true;
                }
              });
            },
            isScrollable: true,
            indicatorColor: const Color(0xFFFECF00),
            indicatorSize: TabBarIndicatorSize.label,
            labelStyle: GlobalStyles.boldStyle.copyWith(),
            indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3.0, color: Color(0xFFFECF00)),
              insets: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            ),
            labelColor: const Color(0xFFFECF00),
            unselectedLabelColor: ColorConstants.grey6MBKED,
            tabs: <Widget>[
              Tab(
                text: LocaleKeys.transfer_name.tr()
              ),
              Tab(
                text: LocaleKeys.status.tr(),
              ),
              Tab(
                text: LocaleKeys.History.tr(),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            MoneyTransferScreen(moneyTransferBloc: moneyTransferBloc, bankAccountBloc: bankAccountBloc, userInformationBloc:  userInformationBloc),
            TransferStatusScreen(accountNo: accountNo, moneyTransferStatusBloc:moneyTransferStatusBloc),
            TransferHistoryScreen(accountNo: accountNo, moneyTransferHistoryBloc:moneyTransferHistoryBloc),
          ],
        ),
      ),
    );
  }
}
