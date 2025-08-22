import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:msvn/src/widgets/custom_dialog.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/biometric/bloc/biometric/biometric_bloc_public.dart';
import 'package:shared/modules/biometric/bloc/bloc_controller.dart';
import 'package:msvn/main.dart';

class BiometricSettingScreen extends StatefulWidget {
  const BiometricSettingScreen({super.key});

  @override
  State<BiometricSettingScreen> createState() => _BiometricSettingScreenState();
}

class _BiometricSettingScreenState extends State<BiometricSettingScreen> {
  late BiometricBloc biometricBloc;
  @override
  void initState() {
    biometricBloc = BiometricBlocController().biometricBloc;

    super.initState();
    if (biometricBloc.state is BiometricOn) {
      textButton = "UNREGISTER CONFIRM";
      saveLoginBiometric = true;
    }

    if (biometricBloc.state is BiometricOff) {
      textButton = "REGISTER";
      saveLoginBiometric = false;
    }
  }

  TextEditingController textController = new TextEditingController();
  late bool saveLoginBiometric;
  bool passnotnull = false;

  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  final LocalAuthentication auth = LocalAuthentication();
  String nameUser = "Lê Thị Ngọc Sương";
  String id = "9-13480128028";
  String textButton = "";
  @override
  Widget build(BuildContext context) {
    return BlocListener<BiometricBloc, BiometricState>(
        bloc: biometricBloc,
        listener: (context, state) {
          if (state is ControllerNull) {
            passnotnull = false;
          }
          ;
          if (state is ControllerNotNull) {
            passnotnull = true;
          }
          // if(state is)
        },
        child: BlocBuilder<BiometricBloc, BiometricState>(
            bloc: biometricBloc,
            builder: (BuildContext context, BiometricState state) {
              return Scaffold(
                backgroundColor: ColorConstants().black2MBKE,
                appBar: AppBar(
                  backgroundColor: ColorConstants().black2MBKE,
                  elevation: 0,
                  shadowColor: ColorConstants().transparentMBKE,
                  title: AutoSizeText(
                    "Face/Touch ID Setting",
                    maxFontSize: 25,
                    minFontSize: 20,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE,
                    ),
                  ),
                ),
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Column(
                          children: [
                            _customerName(),
                            SizedBox(
                              height: 5,
                            ),
                            _customerID(),
                            SizedBox(
                              height: 5,
                            ),
                            AutoSizeText(
                              "Vui lòng nhập mật khẩu của bạn để hủy kích hoạt tính năng này.",
                              maxFontSize: 16,
                              minFontSize: 14,
                              overflow: TextOverflow.clip,
                              textAlign: TextAlign.center,
                              style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                              ),
                            ),
                            _textFieldRegisterOrUnRegister()
                          ],
                        ),
                      ),
                      buttonRegisterOrUnRegister(),
                    ],
                  ),
                ),
              );
            }));
  }

  Future<void> _authenticateWithBiometrics() async {
    bool authenticated = false;

    try {
      authenticated = await auth.authenticate(
        localizedReason:
            'Quét vân tay của bạn (hoặc khuôn mặt hoặc bất cứ thứ gì) để xác thực',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
      if (authenticated == true) {
        biometricBloc.add(ToggleBiometric(password: textController.text));

        //lưu saveloginBiometric vào trong bộ nhớ
      }
      if (saveLoginBiometric == true) {
        Navigator.pop(context);
      }
    } on PlatformException catch (e) {
      ShowToarCustom().showError("Máy bạn không hỗ trợ sinh trắc học");
      return;
    }
    if (!mounted) {
      return;
    }

    final String message = authenticated ? 'Authorized' : 'Not Authorized';
    setState(() {
      // _authorized = message;
    });
    textController.clear();
  }

  dialogConfirm() {
    CustomDialogUtils.customDialog(
        context,
        "Xác nhận",
        "Bạn có chắc chắn muốn hủy đăng nhập bằng sinh trắc học không",
        _authenticateWithBiometrics);
  }

  Widget _customerName() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AutoSizeText(
          "Customer Name: ",
          maxFontSize: 16,
          minFontSize: 14,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants().white2MBKE),
        ),
        AutoSizeText(
          nameUser,
          maxFontSize: 16,
          minFontSize: 14,
          overflow: TextOverflow.clip,
          textAlign: TextAlign.center,
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants().white1MBKE),
        ),
      ],
    );
  }

  Widget buttonRegisterOrUnRegister() {
    return BlocListener<BiometricBloc, BiometricState>(
      bloc: biometricBloc,
      listener: (context, _state) {
        // ignore: prefer_interpolation_to_compose_strings

        if (biometricBloc.state is BiometricOn) {
          textButton = "UNREGISTER CONFIRM";
          saveLoginBiometric = true;
        }

        if (biometricBloc.state is BiometricOff) {
          textButton = "REGISTER";
          saveLoginBiometric = false;
        }
        // if(state is)
      },
      child: BlocBuilder<BiometricBloc, BiometricState>(
          bloc: biometricBloc,
          builder: (BuildContext context, BiometricState state2) {
            biometricBloc.add(GetTypeBiometric(theFirst: false));
            return InkWell(
              onTap: passnotnull
                  ? saveLoginBiometric
                      ? dialogConfirm
                      : _authenticateWithBiometrics
                  : null,
              child: Opacity(
                opacity: passnotnull ? 1 : 0.5,
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: ColorConstants().yellow2MBKE,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: AutoSizeText(
                      textButton,
                      maxFontSize: 18,
                      minFontSize: 14,
                      style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants().grey2MBKE,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
    );
  }

  Widget _customerID() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AutoSizeText(
          "Customer ID: ",
          maxFontSize: 16,
          minFontSize: 14,
          style: GlobalStyles.boldStyle.copyWith(
            color: ColorConstants().white2MBKE,
          ),
        ),
        AutoSizeText(
          id,
          maxFontSize: 16,
          minFontSize: 14,
          overflow: TextOverflow.clip,
          style: GlobalStyles.boldStyle.copyWith(
            color: ColorConstants().white1MBKE,
          ),
        ),
      ],
    );
  }

  Widget _textFieldRegisterOrUnRegister() {
    return TextFormField(
      cursorColor: ColorConstants.white1MBKED,
      controller: textController,
      obscureText: true,
      onChanged: (pass) {
        biometricBloc.add(GetTypeController(password: pass));
      },
      decoration: InputDecoration(
        hintText: 'Password',
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().white1MBKE,
            width: 2,
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(4.0),
            topRight: Radius.circular(4.0),
          ),
        ),
        hintStyle: GlobalStyles.boldStyle.copyWith(
          fontSize: 14,
          color: ColorConstants().white2MBKE,
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().white1MBKE,
            width: 2,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4.0),
            topRight: Radius.circular(4.0),
          ),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().white1MBKE,
            width: 2,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4.0),
            topRight: Radius.circular(4.0),
          ),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Color(0x00000000),
            width: 2,
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(4.0),
            topRight: Radius.circular(4.0),
          ),
        ),
        // suffixIcon: InkWell(
        //   onTap: () {},
        //   focusNode: FocusNode(skipTraversal: true),
        //   child: const Icon(
        //     Icons.visibility_outlined,
        //     // : Icons.visibility_off_outlined,
        //     color: Color(0xFF757575),
        //     size: 22,
        //   ),
        // ),
      ),
      textAlign: TextAlign.center,
      style: GlobalStyles.boldStyle.copyWith(
        fontSize: 14,
        color: ColorConstants().white1MBKE,
      ),
    );
  }
}
