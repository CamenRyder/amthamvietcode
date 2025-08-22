import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/bank_account/model/bank_account_model.dart';

class SelectBankAccountNo extends StatefulWidget {
  const SelectBankAccountNo({super.key});

  @override
  State<SelectBankAccountNo> createState() => _SelectState();
}

class _SelectState extends State<SelectBankAccountNo> {
  late BankAccountBloc bankAccountBloc;
  List<PullDownMenuEntry> itemBank = [];
  List<BankAccountItem> listBankAccount = [];
  int selectTop = 0;

  bool iShow = false;
  @override
  void initState() {
    bankAccountBloc = BankAccountController().bankAccountBloc;
    bankAccountBloc.add(SubBankAccount(accountNo: selectAccout));
    super.initState();
  }

  Widget build(BuildContext context) {
    return BlocBuilder<BankAccountBloc, BankAccountState>(
      bloc: bankAccountBloc,
      builder: (BuildContext context, BankAccountState state) {
        if (state is SubBankAccountDone) {
          listBankAccount = [];
          itemBank = [];
          listBankAccount = state.bankAccountModel.result!;
          for (int i = 0; i < listBankAccount.length; i++) {
            itemBank.add(
              PullDownMenuItem.selectable(
                title: listBankAccount[i].bankAccount.toString(),
                selected: selectTop == 0 ? true : false,
                onTap: () async {
                  selectTop = i;
                  setState(() {
                    iShow = !iShow;
                  });
                },
              ),
            );
          }

          itemBank;
        }
        if (state is BankAccountError) {
          if (state.retcode == null) {
            showErrorDialog(context, getCodeECS(int.parse(state.message!)), () {
              Navigator.pop(context);
            });
          } else {
            showErrorDialog(context, getCodeECS(int.parse(state.retcode!)), () {
              Navigator.pop(context);
            });
          }
        }
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.bank_account_no.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                SizedBox(
                  width: 160,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: PullDownButton(
                      onCanceled: () {
                        setState(() {
                          iShow = !iShow;
                        });
                      },
                      itemBuilder: (context) => itemBank,
                      position: PullDownMenuPosition.automatic,
                      buttonBuilder: (context, showMenu) => CupertinoButton(
                          onPressed: () {
                            showMenu();
                            iShow = !iShow;
                          },
                          padding: EdgeInsets.zero,
                          child: Row(
                            children: [
                              Text(
                                listBankAccount.length == 0
                                    ? "-"
                                    : listBankAccount[selectTop]
                                        .bankAccount
                                        .toString(),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: normalSize,
                                ),
                              ),
                              Spacer(),
                              if (iShow == true) ...[
                                Icon(Icons.keyboard_arrow_right,
                                    color: ColorConstants().yellow1MBKE)
                              ] else ...[
                                Icon(Icons.keyboard_arrow_down,
                                    color: ColorConstants().yellow1MBKE)
                              ]
                            ],
                          )),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.beneficiary.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Text(
                  listBankAccount.length == 0
                      ? "-"
                      : listBankAccount[selectTop].beneficiary ?? "-",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.bank_name.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Text(
                  listBankAccount.length == 0
                      ? "-"
                      : listBankAccount[selectTop].bankName ?? "-",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.branch.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                ),
                Text(
                  listBankAccount.length == 0
                      ? "-"
                      : listBankAccount[selectTop].province ?? "-",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE, fontSize: 14),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
          ],
        );
      },
    );
  }
}
