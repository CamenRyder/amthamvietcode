export 'package:easy_localization/easy_localization.dart';
export 'package:flutter_bloc/flutter_bloc.dart';
export 'package:msvn/model/market.dart';
export 'package:msvn/src/config/color_constants.dart';
export 'package:msvn/src/config/global_style.dart';
export 'package:msvn/src/config/size_screen.dart';
export 'package:msvn/translations/locate_keys.g.dart';
export 'package:flutter_svg/svg.dart';
export 'package:auto_size_text/auto_size_text.dart';
export 'package:msvn/src/app.dart';
export 'package:shared/main.dart';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/utils/index_list_state_.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'src/utils/app_state_notifier.dart';
import 'src/utils/my_http_overrides.dart';

InAppLocalhostServer localhostServer = new InAppLocalhostServer();
String version = "321321321";
@pragma('vm:entry-point')
Future<void> main() async {
  await localhostServer.start();
  HttpOverrides.global = new MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('vi')],
      path: 'assets/locales', // <-- change the path of the translation files
      fallbackLocale: const Locale('en'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider<AppStateNotifier>(
            create: (_) => AppStateNotifier(),
          ),
          ChangeNotifierProvider<IndexListState>(
            create: (_) => IndexListState(),
          )
        ],
        child: App(),
      ),
    ),
  );
}
