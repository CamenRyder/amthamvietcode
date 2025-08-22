import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/sub_account/bloc/default_account/default_account_bloc_public.dart';
// import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/sub_account/model/sub_account_model.dart';
import 'package:shared/modules/sub_account/resources/sub_account_repository.dart';

class accout {
  String name;
  String code;
  accout({required this.name, required this.code});
}

List<SubAccountItem> subAccoutList = [];

class ChangeAccout extends StatefulWidget {
  bool spaceBetween;
  Color? color;
  bool blackFont;
  ServerAppType? serverAppType;
  //please order
  void Function()? showMenuButton;
  void Function(int i)? onChange;
  double? price;
  PlaceOrderBloc? placeOrderBloc;
  String? sympo;
  bool disable;
  String? accountNo;
  TextStyle? style;
  ChangeAccout(
      {Key? key,
      this.blackFont = false,
      this.color,
      this.sympo,
      this.price,
      this.serverAppType,
      this.placeOrderBloc,
      this.onChange,
      this.spaceBetween = true,
      this.showMenuButton,
      this.disable = false,
      this.style,
      this.accountNo})
      : super(key: key);

  @override
  State<ChangeAccout> createState() => _ChangeAccoutState();
}

class _ChangeAccoutState extends State<ChangeAccout> {
  late DefaultAccountBloc defautAccountBloc;
  List<PullDownMenuItem> listAccout = [];
  @override
  void initState() {
    defautAccountBloc = SubAccountController().defautAccountBloc;
    defautAccountBloc.add(GetDefaultAccount());

    selectedAccIdx = getSelectedAccId();
    print("đúng " + selectedAccIdx.toString());
    getListAccout();
    super.initState();
  }

  int getSelectedAccId() {
    print("đúng " + widget.accountNo.toString());
    for (int i = 0; i < SubAccountRepository().subAccounts.length; i++) {
      print("đúng1111 " +
          widget.accountNo.toString() +
          " " +
          SubAccountRepository().subAccounts[i].subAccId.toString());
      if (widget.accountNo == SubAccountRepository().subAccounts[i].subAccId) {
        return i;
      }
    }
    for (int i = 0; i < SubAccountRepository().subAccounts.length; i++) {
      print("đúng2222 " +
          widget.accountNo.toString() +
          " " +
          SubAccountRepository().subAccounts[i].subAccId.toString());
      if (selectAccout == SubAccountRepository().subAccounts[i].subAccId) {
        return i;
      }
    }
    return 0;
  }

  getListAccout() {
    listAccout = [];
    for (int i = 0; i < SubAccountRepository().subAccounts.length; i++) {
      listAccout.add(
        PullDownMenuItem.selectable(
            title: SubAccountRepository().subAccounts[i].subAccId ?? "0",
            selected: selectedAccIdx == i ? true : false,
            onTap: () {
              listAccout.clear();
              //setState(() {
              selectedAccIdx = i;
              //});
              getListAccout();
              if (widget.onChange != null) {
                widget.onChange!(i);
                setState(() {
                  //iShow = !iShow;//Hien
                  iShow = false;
                });
              }
            },
            iconWidget: Text(SubAccountRepository().subAccounts[i].type ?? "")),
      );
    }
  }

  String _accoutNo() {
    try {
      return SubAccountRepository().subAccounts[selectedAccIdx].subAccId ?? "";
    } catch (e) {
      return "Chọn tài khoản";
    }
  }

  late int selectedAccIdx;
  bool iShow = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<DefaultAccountBloc, DefaultAccountState>(
      bloc: defautAccountBloc,
      listener:
          (BuildContext context, DefaultAccountState defaultAccountState) {
        if (defaultAccountState is GetDefaultAccountDone) {
          // print("defaultAccountState: " + defaultAccountState.defaultAccount);
          setState(() {
            selectAccout = defaultAccountState.defaultAccount;
          });

          defautAccountBloc.emit(DefaultAccountInitial());
        }
      },
      child: PullDownButton(
        onCanceled: widget.disable == true
            ? null
            : () {
                setState(() {
                  iShow = !iShow;
                });
              },
        itemBuilder: (context) => listAccout,
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: widget.disable == true
              ? null
              : () {
                  showMenu();
                  if (widget.placeOrderBloc != null) {
                    widget.placeOrderBloc!.add(PlaceOrderGetStart());
                  }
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
                  _accoutNo(),
                  style: widget.style ??
                      GlobalStyles.normalStyle.copyWith(
                          fontSize: 16,
                          color: widget.serverAppType == ServerAppType.BVSC
                              ? ColorConstants().blue1MBKE
                              : Colors.green),
                ),
                if (widget.spaceBetween == true) ...[
                  Spacer(),
                ],
                if (iShow == true) ...[
                  Icon(Icons.keyboard_arrow_right,
                      color: widget.color ?? ColorConstants().white1MBKE)
                ] else ...[
                  Icon(Icons.keyboard_arrow_down,
                      color: widget.color ?? ColorConstants().white1MBKE)
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}
