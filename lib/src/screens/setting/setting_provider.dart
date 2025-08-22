import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/screens/setting/setting_screen.dart';
import 'package:msvn/src/widgets/dialog/dialog_cicurl.dart';
import 'package:shared/modules/authentication/models/current_user_data.dart';

import '../../config/code_error/res_code.dart';

class SettingProvider extends StatefulWidget {
  const SettingProvider({super.key});

  @override
  State<SettingProvider> createState() => _SettingProviderState();
}

class _SettingProviderState extends State<SettingProvider> {
  final AuthenticationBloc authenticationBloc =
      AuthenticationBlocController().authenticationBloc;
  CurrentUserData? currentUserData = null;
  @override
  void initState() {
    authenticationBloc.add(AuthenticationGetUser());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // return Container();
    return BlocListener<AuthenticationBloc, AuthenticationState>(
        bloc: authenticationBloc,
        listener: (BuildContext context, AuthenticationState state) {
          print("AuthenticationState: " + state.toString());

          if (state is AuthenticationGetUserDone) {
            // Navigator.pop(context);
            setState(() {
              currentUserData = state.currentUserData;
            });
          }
          if (state is AuthenticationError) {
            // Navigator.pop(context);
            if (state.retcode == null) {
              showErrorDialog(context, getCodeECS(int.parse(state.message!)),
                  () {
                Navigator.pop(context);
              });
            } else {
              showErrorDialog(context, getCodeECS(int.parse(state.retcode!)),
                  () {
                Navigator.pop(context);
              });
            }
          }
          if (state is AuthenticationLoading) {
            // dialogCircular(context);
          }
        },
        child: SettingScreen(
          currentUserData: currentUserData,
          authenticationBloc: authenticationBloc,
        ));
  }
}
