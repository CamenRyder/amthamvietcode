import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/src/screens/command_group_management/widget/dialog_widget/dialog_import_pincode.dart'; 
import 'package:msvn/src/screens/command_group_management/widget/item_set_the_group_command.dart';
import 'package:shared/globals.dart' as globals;
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';

class SetTheGroupCommandScreen extends StatefulWidget {
  SubAccountBloc subAccountBloc;
  MethodChannel channel;
  SetTheGroupCommandScreen(
      {super.key, required this.subAccountBloc, required this.channel});

  @override
  State<SetTheGroupCommandScreen> createState() =>
      _SetTheGroupCommandScreenState();
}

class _SetTheGroupCommandScreenState extends State<SetTheGroupCommandScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          size: appBarSize,
          color: ColorConstants().blue1MBKE,
        ),
        title: Text(
          "Đặt lệnh nhóm",
          style: GlobalStyles2.boldStyle.copyWith(
              color: ColorConstants().mainColor,
              fontSize: appBarSize,
              fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverList(
                    delegate: SliverChildListDelegate(
                      [
                        showSelectSubAccount(),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //ngày tạo lệnh
                            Text(
                              "Lệnh không hợp lệ:",
                              style: GlobalStyles2.normalStyle.copyWith(
                                  fontSize: textSize,
                                  color: ColorConstants().grey6MBKE),
                            ),
                            // giá trị
                            Text(
                              "02",
                              style: GlobalStyles2.normalStyle.copyWith(
                                  fontSize: textSize,
                                  color: ColorConstants().white1MBKE),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //ngày tạo lệnh
                            Expanded(
                              child: Text(
                                "Lệnh hợp lệ:",
                                style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    color: ColorConstants().grey6MBKE),
                              ),
                            ),
                            // giá trị
                            Expanded(
                                child: Row(
                              children: [
                                Text(
                                  "02 ",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                                Text(
                                  "Mua",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().green1MBKE),
                                ),
                                Spacer(),
                                Text(
                                  "08 ",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().white1MBKE),
                                ),
                                Text(
                                  "Bán",
                                  style: GlobalStyles2.normalStyle.copyWith(
                                      fontSize: textSize,
                                      color: ColorConstants().red1MBKE),
                                ),
                              ],
                            ))
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //Đầu kỳ
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Giá trị đặt mua",
                                    style: GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().grey15MBKE,
                                        fontSize: textSize),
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
                            ),

                            SizedBox(
                              width: 10,
                            ),
                            //Cuối kỳ

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Giá trị đặt bán",
                                    style: GlobalStyles2.normalStyle.copyWith(
                                        color: ColorConstants().grey15MBKE,
                                        fontSize: textSize),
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
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return ItemSetTheGroupCommand(
                        index: index,
                      );
                    }, childCount: 20),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            //Núc tiếp tục
            Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              margin: const EdgeInsets.only(bottom: 25),
              width: GetSize().getWidth(context),
              height: 50,
              child: Container(
                height: 15,
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: ColorConstants().blue1MBKE
                    // : ColorConstants().yellowRelease.withOpacity(0.4),
                    ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    // setState(() {
                    //   editing = !editing;
                    // });
                    showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return DialogImportPin(
                            pinSave: "",
                            onTabCancel: () {},
                          );
                        });
                  },
                  child: Center(
                    child: Text(
                      LocaleKeys.Continue.tr(),
                      style: GlobalStyles.normalStyle.copyWith(
                          fontSize: appBarSize,
                          color: ColorConstants().white1MBKE,
                          fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  List<String> listsubAccount = [];
  Widget showSelectSubAccount() {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        child: BlocBuilder<SubAccountBloc, SubAccountState>(
          bloc: widget.subAccountBloc,
          builder: (context, state) {
            print("SubAccountState: " + widget.subAccountBloc.state.toString());
            if (state is SubAccount) {
              listsubAccount = state.subAccount;

              return PullDownButton(
                // widthConfiguration:
                //     PullDownMenuWidthConfiguration(double.infinity),
                onCanceled: () {},
                itemBuilder: (context) => [
                  for (int i = 0; i < listsubAccount.length; i++)
                    BuildPullDownMenuItem(
                      showBorder: i < listsubAccount.length - 1 ? true : false,
                      selected:
                          listsubAccount[i].trim() == globals.accountNo.trim()
                              ? true
                              : false,
                      onTap: () async {
                        widget.channel.invokeMethod<void>(
                            "changeAccount", listsubAccount[i]);
                        // _tabController.index = _tabController.index;
                        setState(() {
                      
                          accountNo = listsubAccount[i].trim();
                        });
                      },
                      title: listsubAccount[i],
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
                          LocaleKeys.mts_account_no_title.tr() +
                              " " +
                              accountNo,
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
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );
  }
}
