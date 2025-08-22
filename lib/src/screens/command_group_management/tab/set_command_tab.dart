import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/sub_screen/set_the_group_command.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';

import '../widget/item_set_command_tab.dart';

class SetCommandTab extends StatefulWidget {
  bool editing;
  SubAccountBloc subAccountBloc;
  MethodChannel channel;
  SetCommandTab(
      {super.key,
      required this.editing,
      required this.subAccountBloc,
      required this.channel});

  @override
  State<SetCommandTab> createState() => _SetCommandTabState();
}

class _SetCommandTabState extends State<SetCommandTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: PullDownButton(
                // widthConfiguration: => ko bk là gì nhưg mà update
                //     PullDownMenuWidthConfiguration(double.infinity),
                onCanceled: () {},
                itemBuilder: (context) => [
                  // for (int i = 0; i < listsubAccount.length; i++)
                  BuildPullDownMenuItem(
                    // showBorder: i < listsubAccount.length - 1 ? true : false,
                    // selected: indexPurpose == 1 ? true : false,
                    onTap: () async {},
                    title: "deposit_for_trade", selected: true,
                  ),
                ],
                position: PullDownMenuPosition.automatic,
                buttonBuilder: (context, showMenu) => CupertinoButton(
                  onPressed: () {
                    showMenu();
                  },
                  padding: EdgeInsets.zero,
                  child: Container(
                    padding: EdgeInsets.only(bottom: 10),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.5,
                          color: ColorConstants().mainColor,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "722 - Nhóm 1",
                          style: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().white1MBKE,
                            fontWeight: FontWeight.w600,
                            fontSize: titleSize,
                          ),
                        ),
                        Icon(
                          Icons.arrow_drop_down_sharp,
                          size: 30,
                          color: ColorConstants().white1MBKE,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 25,
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SetTheGroupCommandScreen(
                              channel: widget.channel,
                              subAccountBloc: widget.subAccountBloc,
                              // stockSymbol: "BID",
                            )));
              },
              child: Container(
                // height: 45,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        LocaleKeys.placeOrder.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().mainColor,
                          fontSize: 15,
                        ),
                      )
                    ]),
                decoration: BoxDecoration(
                  color: Theme.of(context).shadowColor,
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //Đầu kỳ
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Giá trị đặt mua",
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: ColorConstants().grey15MBKE, fontSize: textSize),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(0.convertNumberUS() + "đ",
                    style: GlobalStyles2.normalStyle.copyWith(
                        fontWeight: FontWeight.w400,
                        color: ColorConstants().white1MBKE,
                        fontSize: appBarSize))
              ],
            ),

            SizedBox(
              width: 10,
            ),
            //Cuối kỳ

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Giá trị đặt bán",
                  style: GlobalStyles2.normalStyle.copyWith(
                      color: ColorConstants().grey15MBKE, fontSize: textSize),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(0.convertNumberUS() + "đ",
                    style: GlobalStyles2.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE,
                        fontWeight: FontWeight.w400,
                        fontSize: appBarSize))
              ],
            )
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    Column(
                      children: [
                        for (int index = 0; index < 10; index++)
                          ItemSetCommandTab(
                              index: index, editing: widget.editing)
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        widget.editing
            ? SizedBox(
                height: 40,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Xoá",
                      style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().mainColor,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w400),
                    ),
                    Text(
                      "Sửa",
                      style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().mainColor,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              )
            : SizedBox()
      ],
    );
  }
}
