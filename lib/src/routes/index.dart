// routes for the app
import 'package:flutter/material.dart';
import 'package:msvn/src/screens/biometric_setting/biometric_setting_screen.dart';
import 'package:msvn/src/screens/cash_statement/cash_statement_screen.dart';
import 'package:msvn/src/screens/industries/industries_screen.dart';
import 'package:msvn/src/screens/login/login_screen.dart';
import 'package:msvn/src/screens/setting/setting_provider.dart';
import 'package:msvn/src/screens/share_detail/share_detail_provider.dart';
import 'package:msvn/src/screens/stock_of_industry/stock_of_industry_screen.dart';
import 'package:msvn/src/screens/support_online/support_online_screen.dart';
import 'package:msvn/src/screens/navigator_screen.dart';
import 'package:msvn/src/screens/setting/setting_screen.dart';
import '../screens/onboarding/authentication_screen.dart';
import '../screens/stock_detail/stock_detail_screen.dart';
import '../splash_screen.dart';

Route routes(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return MaterialPageRoute(builder: (_) => SplashScreen());
    // return MaterialPageRoute(builder: (_) => LoginScreen());
    case '/home':
      List<int> index = settings.arguments as List<int>;
      int selectIndex = index[0];
      int tabIndex = index[1];
      return MaterialPageRoute(
          builder: (_) => NavigatorScreen(
                selectIndex: selectIndex,
                tabIndex: tabIndex,
              ));
    case '/auth':
      return MaterialPageRoute(builder: (_) => AuthenticationScreen());
    case '/setting':
      return MaterialPageRoute(builder: (_) => const SettingProvider());
    case '/supportonline':
      return MaterialPageRoute(builder: (_) => const SupportOnlineScreen());
    case '/stockdetail':
      final args = settings.arguments as StockDetailScreenArguments;
      return MaterialPageRoute(builder: (_) => StockDetail(itemId: args.id));
    case '/sharedetail':
      String stockSymbol = settings.arguments as String;
      return MaterialPageRoute(
          builder: (_) => ShareDetailProvider(stockSymbol: stockSymbol));
    case "cashstatement":
      return MaterialPageRoute(builder: (_) => CashStatementScreen());
    case '/biometricsetting':
      return MaterialPageRoute(builder: (_) => BiometricSettingScreen());
    case '/industries':
      return MaterialPageRoute(builder: (_) => IndustriesScreen());
    case '/stockofindustry':
      return MaterialPageRoute(builder: (_) {
        final args = settings.arguments as Map?;
        return StockOfIndustryScreen(sectorId: args?["sectorId"] ?? 0);
      });
    default:
      return MaterialPageRoute(builder: (_) => SplashScreen());
  }
}
