import 'package:flutter/material.dart';
import 'package:flutter_verification_code/flutter_verification_code.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/custombutton.dart';

class Verification extends StatefulWidget {
  Verification({Key? key, required this.function, this.twoButton = false})
      : super(key: key);
  final Function function;
  bool twoButton;
  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  bool _onEditing = true;

  String _code = "";

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              VerificationCode(
                textStyle: GlobalStyles.normalStyle.copyWith(
                  fontSize: 25.0,
                  color: Theme.of(context).primaryColorDark,
                ),
                keyboardType: TextInputType.number,
                length: 6,
                itemSize: 36,
                cursorColor: Colors.blue,
                onCompleted: (String value) {
                  setState(() {
                    _code = "$_code$value";
                  });
                  print(".....................code: $_code");
                },
                onEditing: (bool value) {
                  setState(() {
                    _code = "";
                    _onEditing = value;
                  });
                  if (!_onEditing) {
                    FocusScope.of(context).unfocus();
                  }
                  ;
                },
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          widget.twoButton
              ? Align(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 15),
                        width: GetSize().getWidth(context) * 0.3,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Theme.of(context).shadowColor,
                        ),
                        child: MaterialButton(
                          height: 35,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            LocaleKeys.Cancel.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: Theme.of(context).primaryColorDark,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 15),
                        width: GetSize().getWidth(context) * 0.3,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: _code.length == 6
                              ? ColorConstants().blue1MBKE
                              : ColorConstants().blue1MBKE.withOpacity(0.5),
                        ),
                        child: MaterialButton(
                          height: 35,
                          onPressed: () {
                            widget.function();
                          },
                          child: Text(
                            LocaleKeys.Confirm.tr(),
                            style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 15,
                              color: ColorConstants().black4MBKE,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : CustomButton(
                  color: ColorConstants().blue1MBKE,
                  title: LocaleKeys.Continue.tr(),
                  function: () {
                    widget.function();
                  },
                ),
        ],
      ),
    );
  }
}
