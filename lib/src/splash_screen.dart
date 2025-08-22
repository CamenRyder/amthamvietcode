import 'package:flutter/material.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/first_open/first_open_screen.dart';
import 'package:msvn/src/utils/app_state_notifier.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:provider/provider.dart';
import 'package:msvn/src/config/image_constants.dart';
import 'package:shared/globals.dart';
import 'package:shared/modules/theme/bloc/bloc_controller.dart';
import 'package:shared/modules/theme/bloc/theme/theme_bloc_public.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:msvn/main.dart';

import 'widgets/dialog/dialog_cicurl.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late AuthenticationBloc authenticationBloc;
  late ThemeBloc themeBloc;
  bool isOpended = false;

  void checkOpenApp() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    bool flag = pref.getBool("isOpended") ?? false;
    setState(() {
      isOpended = flag;
      sessionID = pref.getString("sessionID") ?? "";
      linkURL = pref.getString("linkURL") ?? "";
      customerId = pref.getString("userId") ?? "";
      accountNo = pref.getString("defaultAccount") ?? "";
    });
  }

  @override
  void initState() {
    authenticationBloc = AuthenticationBlocController().authenticationBloc;
    authenticationBloc.add(AuthenticationLoadInitial());
    authenticationBloc.add(AuthenticationCheckSession());
    themeBloc = ThemeBlocController().themeBloc;
    themeBloc.add(GetTheme());
    checkOpenApp();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ThemeBloc, ThemeState>(
      bloc: themeBloc,
      listener: (BuildContext context, ThemeState state1) {
        if (state1 is ThemeDark) {
          //isDarkMode = true;
          Provider.of<AppStateNotifier>(context, listen: false)
              .updateTheme(true);
        }
        /*if (state1 is ThemeLight) {
          isDarkMode = false;
          Provider.of<AppStateNotifier>(context, listen: false)
              .updateTheme(isDarkMode);
        }*/
      },
      child: Scaffold(
          // backgroundColor: ColorConstants.secondaryAppColor,
          body: BlocListener<AuthenticationBloc, AuthenticationState>(
        bloc: authenticationBloc,
        listener: (BuildContext context, AuthenticationState state) {
          print("AuthenticationState: " + state.toString());
          if (state is AuthenticationCheckSessionDone) {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', arguments: [0, 0], (route) => false);
          }
          if (state is AuthenticationError) {
            print(state.message);

            if (!isOpended) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FirstOpenScreen(),
                  ),
                  (route) => false);
            } else {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/auth', (route) => false);
            }
          }
          if (state is AuthenticationCheckSessionFails) {
            if (!isOpended) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FirstOpenScreen(),
                  ),
                  (route) => false);
            } else {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/auth', (route) => false);
              // if (state is AppAutheticated) {
              //   if (state.message != null) {
              //     ShowToarCustom()
              //         .showError("Error: " + getCodeECS(int.parse(state.message!)));
              //   }
              // Navigator.pushNamedAndRemoveUntil(
              //     context, '/home', arguments: [0, 0], (route) => false);
              // }
              // if (state is ExpiredSessionID) {
              //   Navigator.pushNamedAndRemoveUntil(
              //       context, '/auth', (route) => false);
              // }
              // if (state is AuthenticationStart) {
              //   Navigator.pushNamedAndRemoveUntil(
              //       context, '/auth', (route) => false);
              // }
              // if (state is UserLogoutState) {
              //   Navigator.pushNamedAndRemoveUntil(
              //       context, '/auth', (route) => false);
              // }
              // if (state is AuthenticationFailure) {
              //   Navigator.pushNamedAndRemoveUntil(
              //       context, '/auth', (route) => false);
              // }
              // if (state is AuthenticationLoading) {
              //   dialogCircular(context);
              // }
            }
          }
        },
        child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
            bloc: authenticationBloc,
            builder: (BuildContext context, AuthenticationState state) {
              return Image.asset(
                AllImages().logo,
                fit: BoxFit.cover,
                width: GetSize().getWidth(context),
                height: GetSize().getHeight(context),
              );
            }),
      )),
    );
  }

  getTheme() async {
    final SharedPreferences sharedPreferences = await prefs;
    try {
      bool saveLoginTheme = sharedPreferences.getBool("DarkTheme") ?? true;
      if (saveLoginTheme == true) {
        //isDarkMode = true;
      } else {
        //isDarkMode = false;
      }
    } catch (e) {
      //isDarkMode = false;
    }
    setState(() {
      //isDarkMode;
    });
  }
}
