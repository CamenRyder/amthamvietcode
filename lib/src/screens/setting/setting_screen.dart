import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:msvn/src/enums/server_app.dart';
import 'package:msvn/src/screens/account_Information/account_information_provider.dart';
import 'package:msvn/src/screens/advance_money_msvn/advance_money_provider.dart';
import 'package:msvn/src/screens/cash_statement/cash_statement_screen.dart';
import 'package:msvn/src/screens/cash_tranfer/cash_tranfert_screen.dart';
import 'package:msvn/src/screens/change_authentication_type/change_authentication_type_provider.dart';
import 'package:msvn/src/screens/command_group_management/command_group_management_provider.dart';
import 'package:msvn/src/screens/customer_point/customer_point_provider.dart';
import 'package:msvn/src/screens/deposits/deposits_provider.dart';
import 'package:msvn/src/screens/flash_deal/flash_deal_screen.dart';
import 'package:msvn/src/screens/list_account/list_account_screen.dart';
import 'package:msvn/src/screens/manage_device/manage_device_provider.dart';
import 'package:msvn/src/screens/market_news/market_news_provider.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:msvn/src/screens/noutification/noutification_screen.dart';
import 'package:msvn/src/screens/orderHistory/orderHistoryScreen.dart';
import 'package:msvn/src/screens/order_confirmation/order_confirmation_provider.dart';
import 'package:msvn/src/screens/order_confirmation/order_confirmation_screen.dart';
import 'package:msvn/src/screens/price_register/price_register_screen.dart';
import 'package:msvn/src/screens/put_through/put_through_provider.dart';
import 'package:msvn/src/screens/referrals/referrals_provider.dart';
import 'package:msvn/src/screens/right_information/right_information_provider.dart';
import 'package:msvn/src/screens/setting/widget/icon_button_custom.dart';
import 'package:msvn/src/screens/statement_msvn/statement_provider.dart';
import 'package:msvn/src/screens/stock_transfer/stock_transfer_provider.dart';
import 'package:msvn/src/widgets/dialog_rating.dart';
import 'package:msvn/src/widgets/icon_language.dart';
import 'package:msvn/src/widgets/icon_theme.dart';
import 'package:msvn/src/widgets/keyboar_custom/content.dart';
import 'package:shared/modules/authentication/models/current_user_data.dart';

import '../../widgets/dialog/dialog_custom_fomt.dart';
import '../change_password/change_password_provider.dart';

class _ModelButton {
  String display;
  String urlIcon;
  Widget? icon;
  Function() onTap;
  _ModelButton(this.display, this.urlIcon, this.onTap, this.icon);
}

class SettingScreen extends StatefulWidget {
  CurrentUserData? currentUserData;
  AuthenticationBloc authenticationBloc;
  SettingScreen(
      {super.key,
      required this.authenticationBloc,
      required this.currentUserData});
  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  // ignore: non_constant_identifier_names
  @override
  Widget build(BuildContext context) {
    return buildForm(context, widget.currentUserData);
  }

  Widget buildForm(BuildContext context, CurrentUserData? currentUserData) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shadowColor: Colors.transparent,
        title: leading(),
        centerTitle: false,
        actions: [
          action(),
        ],
      ),
      // backgroundColor: ColorConstants().black2MBKE,
      body: CustomScrollView(slivers: <Widget>[
        // SliverAppBar(
        //   // backgroundColor: ColorConstants().black2MBKE,
        //   elevation: 0,
        //   shadowColor: ColorConstants().transparentMBKE,
        //   title: leading(),
        //   actions: <Widget>[
        //     action(),
        //   ],
        // ),
        _businessCard(currentUserData),
        _titleSliver(LocaleKeys.statments.tr()),
        _statementsSliver(),
        _titleSliver(LocaleKeys.utilities.tr()),
        _utilitiesSliver(),
        _titleSliver(LocaleKeys.setting.tr()),
        _settingSliver(),
        SliverList(
          delegate: SliverChildListDelegate([
            Center(
              child: Container(
                  margin: EdgeInsets.all(10),
                  constraints: BoxConstraints(minHeight: 14),
                  width: GetSize().getWidth(context) * 5.5 / 6,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5.0),
                        child: CircleAvatar(
                          radius: 2.5,
                          backgroundColor: ColorConstants().green1MBKE,
                        ),
                      ),
                      SizedBox(
                        width: GetSize().getWidth(context) * 4.7 / 6,
                        child: AutoSizeText(
                          maxFontSize: 16,
                          minFontSize: 14,
                          LocaleKeys.streamingConnected.tr(),
                          overflow: TextOverflow.clip,
                          textAlign: TextAlign.center,
                          style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().green1MBKE,
                            fontSize: 14,
                          ),
                        ),
                      )
                    ],
                  )),
            ),
            SizedBox(
              height: 16.0,
            ),
            Image.asset(
              'assets/images/png/logoApp.png',
              height: 40,
              width: GetSize().getWidth(context) / 4,
            ),
            Center(
              child: Text(
                'Investment Bank',
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  Widget leading() {
    return AutoSizeText('More',
        maxFontSize: 25,
        style: Theme.of(context)
            .textTheme
            .labelMedium!
            .copyWith(fontWeight: FontWeight.w500));
  }

  Widget action() {
    SubAccountBloc subAccountBloc;
    return Container(
      padding: EdgeInsets.only(right: 5),
      // color: ColorConstants().black2MBKE,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NoutificationScreen()),
              );
            },
            child: SvgPicture.asset(
              'assets/images/svg/nouti_icon.svg',
              color: Theme.of(context).primaryColorDark,
            ),
          ),
          SizedBox(width: 5),

          IconThemeForm(), // SizedBox(height: 60, width: 60,
          // // child:  DropdownButtonExample()
          // ),

          IconLanguage(
              // color: Colors.white,
              ),

          InkWell(
              onTap: () {
                dialogCustomFomt(
                    context,
                    null,
                    LocaleKeys.logout.tr(),
                    Container(
                      height: 40,
                      child: Center(
                        child: Text(
                          LocaleKeys.logout_confirmation.tr(),
                        ),
                      ),
                    ), () {
                  PriceboardBlocController()
                      .priceboardBloc!
                      .stopHubConnection();
                  Future.delayed(const Duration(milliseconds: 500), () {
                    widget.authenticationBloc.add(AuthenticationLogOut());
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/auth', (route) => false);
                  });
                });
              },
              child: SvgPicture.asset(
                'assets/images/svg/log_icon.svg',
                color: Theme.of(context).primaryColorDark,
              ))
        ],
      ),
    );
  }

  Widget _titleSliver(String title) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Center(
          child: SizedBox(
            width: GetSize().getWidth(context) * 5.5 / 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 25,
                ),
                AutoSizeText(title,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium!
                        .copyWith(fontWeight: FontWeight.w500, fontSize: 20)),
              ],
            ),
          ),
        ),
      ]),
    );
  }

  Widget _statementsSliver() {
    List<_ModelButton> statments = [
      _ModelButton(LocaleKeys.orderBook.tr(), "orderHistory_icon.svg", () {
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => NavigatorScreen(
                      selectIndex: 2,
                    )),
            (route) => false);
      }, null),
      // _ModelButton(LocaleKeys.stockStatement.tr(), "stockStatement_icon.svg",
      //     () {}, null),
      _ModelButton(LocaleKeys.statement.tr(), "cashStatement_icon.svg", () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => StatemetnProvider(
                    serverAppType: ServerAppType.MSVN,
                    isIpad: false,
                  )),
        );
      }, null),
      //Order history
      // _ModelButton(LocaleKeys.Order_history.tr(), "cashStatement_icon.svg", () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
      //   );
      // }, null)
    ];
    return SliverList(
      delegate: SliverChildBuilderDelegate(((context, index) {
        return Center(
          child: Container(
            constraints: BoxConstraints(
              maxWidth: GetSize().getWidth(context) * 5.5 / 6,
            ),
            child: Column(
              children: [
                Center(
                  child: IconButtonCustom(
                      urlIcon:
                          // ignore: prefer_interpolation_to_compose_strings
                          "assets/images/svg/setting_icon/" +
                              statments[index].urlIcon,
                      text: statments[index].display,
                      onTap: statments[index].onTap),
                ),
                Container(
                    height: 0.3,
                    width: double.infinity,
                    color: ColorConstants().grey5MBKE)
              ],
            ),
          ),
        );
      }), childCount: statments.length),
    );
  }

  Widget _utilitiesSliver() {
    List<_ModelButton> utilities = [
      // _ModelButton("THQ", "cashTransfer_icon.svg", () {
      //   // Navigator.push(
      //   //   context,
      //   //   MaterialPageRoute(builder: (context) => THQScreen()),
      //   // );
      // }, null),
      // _ModelButton("iDeposit", "cashTransfer_icon.svg", () {
      //   // Navigator.push(
      //   //   context,
      //   //   MaterialPageRoute(builder: (context) => IdepositScreen()),
      //   // );
      // }, null),
      // _ModelButton(LocaleKeys.statement.tr(), "cashTransfer_icon.svg", () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //         builder: (context) => StatemetnProvider(
      //               serverAppType: ServerAppType.MSVN,
      //             )),
      //   );
      // }, null),
      // _ModelButton(LocaleKeys.mts_deposit_title.tr(), "cashTransfer_icon.svg",
      //     () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //         builder: (context) => DepositsProvider(isIpad: false)),
      //   );
      // }, null),

      _ModelButton(LocaleKeys.Order_history.tr(), "cashTransfer_icon.svg", () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
        );
      }, null),
      _ModelButton("Điểm người dùng", "cashTransfer_icon.svg", () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CustomerPointProvider()),
        );
      }, null),
      //
      _ModelButton(LocaleKeys.cashTransfer.tr(), "cashTransfer_icon.svg", () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CashTranferScreen()),
        );
      }, null),
      _ModelButton(
          LocaleKeys.stockTransfer.tr(), "stockTransfer_icon.svg", () {}, null),
      _ModelButton(LocaleKeys.priceAlertsSetting.tr(), "cashTransfer_icon.svg",
          () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PriceRegisterScreen()),
        );
      }, null),
      _ModelButton(
          LocaleKeys.orderConfirmation.tr(), "orderConfirmation_icon.svg", () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OrderConfirmationProvider(
                      isIpad: false,
                    )));
      }, null),
      _ModelButton(
          LocaleKeys.sellOddLotShares.tr(), "sellOddLotShares_icon.svg", () {
        CustomDialogRangting.ratingDialog(context);
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => TransactionDetailScreen()),
        // );
      }, null),
      _ModelButton(LocaleKeys.recommended_flas_deal.tr(), "", () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => FlashDealScreen()));
      },
          FaIcon(
            FontAwesomeIcons.ticketSimple,
            color: ColorConstants.grey6MBKED,
          )),
      _ModelButton(
          LocaleKeys.rightInformation.tr(), "rightInformation_icon.svg", () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => RightInformationProvider()));
      }, null),
      _ModelButton(LocaleKeys.advance_money.tr(), "cashAdvance_icon.svg", () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => AdvancedMoneyProvider(
                    selectTab: 0,
                    isIpad: false,
                  )),
        );
      }, null),
      _ModelButton(LocaleKeys.loyaltyPoint.tr(), "loyaltyPoint_icon.svg", () {
        // Navigator.push(
        //     context, MaterialPageRoute(builder: (context) => DemoApp()));
      }, null),
      _ModelButton(LocaleKeys.signOnline.tr(), "signOnline_icon.svg", () {
        // Navigator.push(context,
        //     MaterialPageRoute(builder: (context) => ReferralsProvider()));
      }, null),
      _ModelButton(LocaleKeys.referal.tr(), "referal_icon.svg", () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => ReferralsProvider()));
      }, null),
      _ModelButton(LocaleKeys.put_through.tr(), "accountInformation_icon.svg",
          () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => PutThroughProvider(
                      priorClose: 0,
                    )));
      }, null),
    ];

    return SliverList(
      delegate: SliverChildBuilderDelegate(((context, index) {
        return Center(
          child: Container(
            constraints: BoxConstraints(
              maxWidth: GetSize().getWidth(context) * 5.5 / 6,
            ),
            child: Column(
              children: [
                Center(
                  child: IconButtonCustom(
                      icon: utilities[index].icon,
                      urlIcon:
                          // ignore: prefer_interpolation_to_compose_strings
                          "assets/images/svg/setting_icon/" +
                              utilities[index].urlIcon,
                      text: utilities[index].display,
                      onTap: utilities[index].onTap),
                ),
                Container(
                    height: 0.3,
                    width: double.infinity,
                    color: ColorConstants().grey5MBKE)
              ],
            ),
          ),
        );
      }), childCount: utilities.length),
    );
  }

  Widget _settingSliver() {
    List<_ModelButton> setting = [
      _ModelButton("diuuuu", "accountInformation_icon.svg", () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => CommandGroupManagementProvider()));
      }, null),
      _ModelButton("Stock Transfer", "accountInformation_icon.svg", () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => StockTransferProvider()));
      }, null),
      _ModelButton("Market news", "orderHistory_icon.svg", () {
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => MarketNewsProvider()),
            (route) => false);
      }, null),

      _ModelButton(LocaleKeys.accountList.tr(), "accountInformation_icon.svg",
          () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => ListAccountScreen()));
      }, null),

      _ModelButton(LocaleKeys.changePassword.tr(), "changePassword_icon.svg",
          () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => ChangePasswordProvider()));
      }, null),
      _ModelButton(LocaleKeys.changeAuthenticationType.tr(), "pinCode_icon.svg",
          () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ChangeAuthenticationTypeProvider()));
      }, null),
      _ModelButton(
          LocaleKeys.manageNotificationDevice.tr(), "noutiDevi_icon.svg", () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => ManageDeviceProvider()));
      }, null),
      // _ModelButton(LocaleKeys.priceAlertsSetting.tr(), "nouti_icon.svg", () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(builder: (context) => NoutificationScreen()),
      //   );
      // }, null),
      _ModelButton(LocaleKeys.faceTouchIDSetting.tr(), "face_tounch_icon.svg",
          () {
        Navigator.pushNamed(context, "/biometricsetting");
      }, null),
      _ModelButton(LocaleKeys.notificationMethodSetting.tr(),
          "noutiSetting_icon.svg", () {}, null),
    ];
    return SliverList(
      delegate: SliverChildBuilderDelegate(((context, index) {
        return Center(
          child: Container(
            constraints: BoxConstraints(
              maxWidth: GetSize().getWidth(context) * 5.5 / 6,
            ),
            child: Column(
              children: [
                Center(
                    child: IconButtonCustom(
                  urlIcon:
                      // ignore: prefer_interpolation_to_compose_strings
                      "assets/images/svg/setting_icon/" +
                          setting[index].urlIcon,
                  text: setting[index].display,
                  onTap: setting[index].onTap,
                )),
                Container(
                    height: 0.3,
                    width: double.infinity,
                    color: ColorConstants().grey5MBKE)
              ],
            ),
          ),
        );
      }), childCount: setting.length),
    );
  }

  Widget _businessCard(CurrentUserData? currentUserData) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Stack(
          children: [
            Center(
              child: Opacity(
                opacity: 0.06,
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: 50,
                    maxHeight: 110,
                  ),
                  width: GetSize().getWidth(context) * 5.5 / 6,
                  alignment: Alignment.centerRight,
                  child: Image.asset(
                    'assets/images/png/logo_circle2.png',
                  ),
                ),
              ),
            ),
            if (currentUserData == null) ...[
              SizedBox()
            ] else ...[
              _information(currentUserData.inforUser![0])
            ],
            // Generated code for this Container Widget...
          ],
        ),
      ]),
    );
  }

  Widget _information(InforUser? inforUser) {
    return Center(
      child: InkWell(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AccoutInformationProvider(
                        isSetting: true,
                      )));
        },
        child: Container(
          constraints: BoxConstraints(
              maxWidth: GetSize().getWidth(context) * 5.5 / 6,
              minHeight: 50,
              maxHeight: 110),

          // ignore: sort_child_properties_last
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 10,
              ),
              CircleAvatar(
                minRadius: 20,
                maxRadius: 30,
                backgroundImage: avatar == null
                    ? Image.network(
                        'https://w7.pngwing.com/pngs/340/946/png-transparent-avatar-user-computer-icons-software-developer-avatar-child-face-heroes-thumbnail.png',
                      ).image
                    : FileImage(
                        avatar!,
                      ),
              ),
              const SizedBox(
                width: 5,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      AutoSizeText(
                          maxFontSize: 16,
                          minFontSize: 14,
                          'Default account: ',
                          overflow: TextOverflow.clip,
                          style: Theme.of(context).textTheme.labelMedium),
                      AutoSizeText(
                        maxFontSize: 16,
                        minFontSize: 14,
                        textAlign: TextAlign.end,
                        inforUser!.accountNo ?? "0000000",
                        overflow: TextOverflow.clip,
                        style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().yellow2MBKE,
                          fontSize: 14,
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_down,
                          color: ColorConstants().yellow2MBKE)
                    ]),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8.0, 0, 8.0),
                      child: AutoSizeText(
                          maxFontSize: 16,
                          minFontSize: 14,
                          textAlign: TextAlign.start,
                          inforUser.customerName ?? "",
                          overflow: TextOverflow.clip,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(fontWeight: FontWeight.w400)),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        AutoSizeText(
                            maxFontSize: 16,
                            minFontSize: 14,
                            'Member since: ',
                            overflow: TextOverflow.clip,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w400)),
                        AutoSizeText(
                            maxFontSize: 16,
                            minFontSize: 14,
                            'Jan 15, 2022 ',
                            overflow: TextOverflow.clip,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium!
                                .copyWith(fontWeight: FontWeight.w400)),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          decoration: BoxDecoration(
            color: const Color(0x5E2E353D),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                color: Color(0x3E000000),
                offset: Offset(0, 4),
              )
            ],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
