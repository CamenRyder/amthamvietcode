import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/manage_device/manage_device_screen.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/modules/manage_device/bloc/manage_device/manage_device_bloc_public.dart';
import 'package:shared/modules/manage_device/models/manage_device_model.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';

class ManageDeviceProvider extends StatefulWidget {
  const ManageDeviceProvider({super.key});

  @override
  State<ManageDeviceProvider> createState() => _ManageDeviceProviderState();
}

class _ManageDeviceProviderState extends State<ManageDeviceProvider> {
  late ManageDeviceBloc manageDeviceBloc;
  late UserInformationBloc userInformationBloc;
  ManageDeviceResponse? manageDeviceResponse;
  UserInformationResponse? userInformationResponse;
  @override
  void initState() {
    // TODO: implement initState
    manageDeviceBloc = ManageDeviceController().manageDeviceBloc;
    userInformationBloc = UserInformationController().userInformationBloc;
    manageDeviceBloc.add(GetManageDevice());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ManageDeviceBloc, ManageDeviceState>(
        bloc: manageDeviceBloc,
        listener: (context, state) {
          print("ManageDeviceBloc1: " + state.toString());
          if (state is ManageDeviceError) {
            if (state.retCode == null) {
              showErrorAlertBVSC(context, state.message!, null, () {
                manageDeviceBloc.emit(ManageDeviceInitial());
              });
            } else {
              showErrorAlertBVSC(
                  context,
                  getCodeECS(
                    int.parse(state.retCode!),
                  ),
                  state.retCode, () {
                if (state.retCode != null) {
                  if (state.retCode == "9" ||
                      state.retCode == "30" ||
                      state.retCode == "37") {
                    print("WatchListState: Outttttt");

                    AuthenticationBloc authenticationBloc =
                        AuthenticationBlocController().authenticationBloc;
                    authenticationBloc.add(AuthenticationLogOut());
                    Future.delayed(const Duration(milliseconds: 50), () {
                      authenticationBloc.add(AuthenticationLogOut());
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/auth', (route) => false);
                    });
                  }
                }
                manageDeviceBloc.emit(ManageDeviceInitial());
              });
              // }
              //   setState(() {
              //     isError = true;
              //   });
              // } else {
              //   setState(() {
              //     isError = false;
              //   });
            }
          }
          if (state is ManageDeviceGetDone) {
            setState(() {
              manageDeviceResponse = state.manageDeviceResponse;
            });
            manageDeviceBloc.add(ManageDeviceGetUserData());
          }
        },
        child: ManageDeviceScreen(manageDeviceResponse: manageDeviceResponse));
  }
}
