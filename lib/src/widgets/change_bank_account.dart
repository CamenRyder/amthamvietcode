import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/bank_account/model/bank_account_model.dart';

class accout {
  String name;
  String code;
  accout({required this.name, required this.code});
}

// List<BankAccountItem> subBankAccountList = [
//   BankAccountItem(
//     beneficiary:"Huy Gao",
//     bankAccount: "1015867389",
//     bankName: "VCB"
//   ),
//   BankAccountItem(
//     beneficiary:"Huy Nguyen",
//     bankAccount: "1015867777",
//     bankName: "VIB"
//   )
// ];
List<BankAccountItem> subBankAccountList = [];

class ChangeBankAccout extends StatefulWidget {
  bool spaceBetween;
  Color color;
  bool blackFont;
  void Function()? showMenuButton;
  void Function(int i)? onChange;
  double? price;
  String? sympo;
  bool disable;
  String? bankAccount;
  ChangeBankAccout(
      {Key? key,
      this.blackFont = false,
      this.color = Colors.white,
      this.sympo,
      this.price,
      this.onChange,
      this.spaceBetween = true,
      this.showMenuButton,
      this.disable = false,
      this.bankAccount})
      : super(key: key);

  @override
  State<ChangeBankAccout> createState() => _ChangeBankAccoutState();
}

class _ChangeBankAccoutState extends State<ChangeBankAccout> {
  List<PullDownMenuItem> listBankAccout = [];
  late BankAccountBloc bankAccountBloc;
  @override
  void initState() {
    bankAccountBloc = BankAccountController().bankAccountBloc;
    selectAcc = selectAccountNo();
    getListBankAccout();
    super.initState();
  }

  getListBankAccout() {
    listBankAccout = [];
    for (int i = 0; i < subBankAccountList.length; i++) {
      listBankAccout.add(
        PullDownMenuItem.selectable(
            title: subBankAccountList[i].beneficiary ?? "",
            selected: selectAcc == i ? true : false,
            onTap: () {
              listBankAccout.clear();

              setState(() {
                selectAcc = i;
                itemBankAccount = i;
                selectBankAccout = subBankAccountList[i].bankAccount!;
              });
              if (widget.onChange != null) {
                widget.onChange!(i);
                setState(() {
                  iShow = !iShow;
                });
              }
              getListBankAccout();
            },
            iconWidget: Text(subBankAccountList[i].bankAccount ?? "0")),
      );
    }
  }

  int selectAccountNo() {
    for (int i = 0; i < subBankAccountList.length; i++) {
      if (i == itemBankAccount) {
        return i;
      }
    }
    return 0;
  }

  int selectAcc = 0;
  bool iShow = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<BankAccountBloc, BankAccountState>(
        bloc: bankAccountBloc,
        listener: (BuildContext context, BankAccountState bankAccountState) {
          if (bankAccountState is SubBankAccountDone) {
            subBankAccountList.clear();
            if (bankAccountState.bankAccountModel.result! != null) {
              setState(() {
                selectBankAccout =
                    bankAccountState.bankAccountModel.result![0].bankAccount!;
                bankAccountState.bankAccountModel.result!.forEach((v) {
                  subBankAccountList.add(new BankAccountItem(
                      beneficiary: v.beneficiary,
                      bankAccount: v.bankAccount,
                      bankName: v.bankName));
                });
              });
            }
            getListBankAccout();
          } else if (bankAccountState is BankAccountError) {
            subBankAccountList.clear();
          }
        },
        child: subBankAccountList.length != 0
            ? PullDownButton(
                onCanceled: widget.disable == true
                    ? null
                    : () {
                        setState(() {
                          iShow = !iShow;
                        });
                      },
                itemBuilder: (context) => listBankAccout,
                position: PullDownMenuPosition.automatic,
                buttonBuilder: (context, showMenu) => CupertinoButton(
                  onPressed: widget.disable == true
                      ? null
                      : () {
                          print(listBankAccout.length);
                          showMenu();
                          if (widget.showMenuButton != null) {
                            widget.showMenuButton!();
                          }
                          setState(() {
                            iShow = !iShow;
                          });
                        },
                  padding: EdgeInsets.zero,
                  child: Center(
                    child: Row(
                      children: [
                        AutoSizeText(
                          subBankAccountList[selectAcc].bankAccount ?? "0",
                          maxFontSize: 14,
                          minFontSize: 12,
                          style: GlobalStyles.normalStyle
                              .copyWith(color: Colors.yellow),
                        ),
                        if (widget.spaceBetween == true) ...[
                          Spacer(),
                        ],
                        if (iShow == true) ...[
                          Icon(Icons.keyboard_arrow_right,
                              color: ColorConstants().white1MBKE)
                        ] else ...[
                          Icon(Icons.keyboard_arrow_down,
                              color: ColorConstants().white1MBKE)
                        ]
                      ],
                    ),
                  ),
                ),
              )
            : Center(
                child: CircularProgressIndicator(
                  color: ColorConstants().yellow2MBKE,
                ),
              ));
  }
}
