import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/switch_authentication_type.dart';
import 'package:msvn/src/enums/authentication_type.dart';
import 'package:msvn/src/screens/change_authentication_type/page/OTP.dart';
import 'package:msvn/src/screens/change_authentication_type/page/static_pin.dart';
import 'package:msvn/src/screens/change_authentication_type/widget/buttonChangeType.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';

import 'page/dynamic_pin.dart';

class ChangeAuthenticationTypeScreen extends StatefulWidget {
  UserInformationItem userInformationItem;
  String authenTransactionId;
  bool changeDone;

  UserInformationBloc userInformationBloc;
  ChangeAuthenticationTypeScreen(
      {super.key,
      required this.authenTransactionId,
      required this.userInformationBloc,
      required this.userInformationItem,
      required this.changeDone});

  @override
  State<ChangeAuthenticationTypeScreen> createState() =>
      _ChangeAuthenticationTypeScreenState();
}

class _ChangeAuthenticationTypeScreenState
    extends State<ChangeAuthenticationTypeScreen> {
  AuthenticationType? authenticationType;
  int index = 0;

  @override
  void initState() {
    // TODO: implement initState
    // if (widget.userInformationItem != null) {
    //   authenticationType =
    //       getAuthenticationType(widget.userInformationItem.authType!);
    // }

    super.initState();
  }

  Widget build(BuildContext context) {
    if (widget.userInformationItem != null) {
      authenticationType =
          getAuthenticationType(widget.userInformationItem.authType!);
    }
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shadowColor: Colors.transparent,
        title: AutoSizeText(
          maxFontSize: 20,
          minFontSize: 18,
          LocaleKeys.change_authentication_type.tr(),
          style: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        child: ListView(children: [
          SizedBox(
            height: 20,
          ),
          ButtonChangeType(onTap: (i) {
            setState(() {
              index = i;
            });
          }),
          SizedBox(
            height: 10,
          ),
          Text(
            getStringAuthenticationType(getAuthenticationType(
                widget.userInformationItem.authType ?? 0)),
            style: GlobalStyles.normalStyle
                .copyWith(color: ColorConstants().grey6MBKE, fontSize: 14),
          ),
          SizedBox(
            height: 15,
          ),
          if (index == 0) ...[
            StaticPinPage(
                authenTransactionId: widget.authenTransactionId,
                authenticationType: authenticationType!,
                index: index,
                changeDone: widget.changeDone,
                userInformationBloc: widget.userInformationBloc)
          ],
          if (index == 1) ...[
            DynamicPinPage(
              authenTransactionId: widget.authenTransactionId,
              index: index,
              changeDone: widget.changeDone,
              authenticationType: authenticationType!,
              userInformationBloc: widget.userInformationBloc,
            )
          ],
          if (index == 2) ...[
            OTPPage(
              authenTransactionId: widget.authenTransactionId,
              index: index,
              changeDone: widget.changeDone,
              authenticationType: authenticationType!,
              userInformationBloc: widget.userInformationBloc,
            )
          ]
        ]),
      ),
    );
  }
}
