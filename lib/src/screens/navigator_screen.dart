import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/screens/asset/asset_screen.dart';
import 'package:msvn/src/screens/market_place/market_screen.dart';
import 'package:msvn/src/screens/setting/setting_provider.dart';
import 'package:msvn/src/screens/stock_board/stock_board_screen.dart';
import 'package:msvn/src/widgets/move_floating_button.dart';
import 'package:msvn/src/screens/order_book/orderBookScreen.dart';
import 'package:msvn/src/widgets/custom_dialog.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:shared/main.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository.dart';
import 'package:shared/modules/priceboard/resources/priceboard_repository_controller.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_controller.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_event.dart';

int countshow = 1;

class NavigatorScreen extends StatefulWidget {
  int selectIndex;
  int? tabIndex;
  int selectIndexCode;
  String? nameWatchlist;
  NavigatorScreen(
      {super.key,
      required this.selectIndex,
      this.tabIndex,
      this.selectIndexCode = 0,
      this.nameWatchlist});

  @override
  State<NavigatorScreen> createState() => _NavigatorScreenState();
}

class _NavigatorScreenState extends State<NavigatorScreen> {
  late Timer _timer;
  late SubAccountBloc subAccountBloc;
  int _selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    if (widget.selectIndex != null) {
      _selectedIndex = widget.selectIndex;
    }
    subAccountBloc = SubAccountController().subAccountBloc;
    subAccountBloc.add(GetSubAccount());
    if (PriceboardBlocController().priceboardBloc == null) {
      PriceboardRepositoryController().priceboardRepository =
          PriceboardRepository();
      PriceboardBlocController().priceboardBloc = PriceboardBloc();
    }
    // if (countshow == 1) {
    //   _timer = Timer.periodic(Duration(seconds: 5), (timer) {
    //     CustomDialogUtils.banerDialog(
    //       context,
    //     );
    //     countshow = 0;
    //     timer.cancel();
    //   });
    // }
    HubConnectionCustomController()
        .hubConnectioBloc
        .startHubConnection(); // màn hình watchlist sử dụng socket
    SocketStockboardController()
        .socketStockboardBloc
        .add(OnInitialSocketStockboardEvent());
  }

  static TextStyle optionStyle = GlobalStyles.normalStyle
      .copyWith(fontSize: 30, fontWeight: FontWeight.bold);

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> _widgetOptions = <Widget>[
      MarketScreen(),
      // PriceBoardScreen(
      //   selectIndexCode: widget.selectIndexCode,
      //   nameWatchlist: widget.nameWatchlist,
      // ),
      StockBoardScreen(),
      OrderBookScreen(
        tabIndex: widget.tabIndex,
      ),
      AssetScreen(),
      const SettingProvider()
    ];

    return BlocListener<SubAccountBloc, SubAccountState>(
        bloc: subAccountBloc,
        listener: (BuildContext context, SubAccountState state) {
          if (state is SubAccountExpiredSessionId) {
            CustomDialogUtils.customDialog(
                context, "Error", getCodeECS(int.parse(state.code)), null);
          }
        },
        child: Stack(
          children: [
            Scaffold(
              // backgroundColor: ColorConstants().black2MBKE,
              body: _widgetOptions.elementAt(_selectedIndex),

              bottomNavigationBar: BottomNavigationBar(
                // backgroundColor: ColorConstants().black2MBKE,
                elevation: 0,
                unselectedLabelStyle: GlobalStyles.normalStyle
                    .copyWith(fontSize: 9, color: ColorConstants().grey1MBKE),
                selectedLabelStyle: GlobalStyles.normalStyle
                    .copyWith(fontSize: 9, color: ColorConstants().yellow2MBKE),
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    // backgroundColor: ColorConstants().black2MBKE,
                    activeIcon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/chose_market_icon.svg'),
                    icon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/market_icon.svg'),
                    label: LocaleKeys.market.tr(),
                  ),
                  BottomNavigationBarItem(
                    // backgroundColor: ColorConstants().black2MBKE,
                    activeIcon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/chose_watchList_icon.svg'),
                    icon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/watchList_icon.svg'),
                    label: LocaleKeys.watchlist.tr(),
                  ),
                  BottomNavigationBarItem(
                    // backgroundColor: ColorConstants().black2MBKE,
                    activeIcon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/chose_orderBook_icon.svg'),
                    icon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/oderBook_icon.svg'),
                    label: LocaleKeys.orderBook.tr(),
                  ),
                  BottomNavigationBarItem(
                    // backgroundColor: ColorConstants().black2MBKE,
                    activeIcon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/chose_assets_icon.svg'),
                    icon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/assets_icon.svg'),
                    label: LocaleKeys.assets.tr(),
                  ),
                  BottomNavigationBarItem(
                    // backgroundColor: ColorConstants().black2MBKE,
                    activeIcon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/chose_more_icon.svg'),
                    icon: SvgPicture.asset(
                        'assets/images/svg/navigator_icon/more_icon.svg'),
                    label: LocaleKeys.more.tr(),
                  )
                ],
                currentIndex: _selectedIndex, showUnselectedLabels: true,
                selectedItemColor: ColorConstants().yellow2MBKE,
                onTap: _onItemTapped,
              ),
            ),
            MoveFloatingButton()
          ],
        ));
  }

  @override
  void dispose() {
    super.dispose();
    // _timer.cancel();
    // PriceboardBlocController().priceboardBloc = null;
    // PriceboardRepositoryController().priceboardRepository = null;
  }
}
