import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class ButtonChangeType extends StatefulWidget {
  Function(int index)? onTap;
  ButtonChangeType({super.key, this.onTap});

  @override
  State<ButtonChangeType> createState() => _ButtonChangeTypeState();
}

class _ButtonChangeTypeState extends State<ButtonChangeType> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      index = 0;
                    });
                    widget.onTap!(0);
                  },
                  child: Container(
                    child: Center(
                        child: Text(
                     LocaleKeys.static_PIN.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: index == 0
                              ? Colors.black
                              : ColorConstants().yellow2MBKE),
                    )),
                    decoration: BoxDecoration(
                      color: index == 0
                          ? ColorConstants().yellow2MBKE
                          : Color.fromRGBO(43, 46, 55, 0.51),
                      borderRadius: index == 0
                          ? BorderRadius.circular(4)
                          : BorderRadius.only(
                              topLeft: Radius.circular(4),
                              bottomLeft: Radius.circular(4)),
                    ),
                  ),
                ),
              ),
              if (index != 1 && index != 0) ...[
                Container(
                    margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                    width: 1,
                    color: ColorConstants.grey6MBKED),
              ],
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      index = 1;
                    });
                    widget.onTap!(1);
                  },
                  child: Container(
                    child: Center(
                        child: Text(
                      LocaleKeys.dynamic_PIN.tr() ,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: index == 1
                              ? Colors.black
                              : ColorConstants().yellow2MBKE),
                    )),
                    decoration: BoxDecoration(
                      color: index == 1
                          ? ColorConstants().yellow2MBKE
                          : Color.fromRGBO(43, 46, 55, 0.51),
                      borderRadius:
                          index == 1 ? BorderRadius.circular(4) : null,
                    ),
                  ),
                ),
              ),
              if (index != 1 && index != 2) ...[
                Container(
                    margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                    width: 1,
                    color: ColorConstants.grey6MBKED),
              ],
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      index = 2;
                    });
                    widget.onTap!(2);
                  },
                  child: Container(
                    child: Center(
                        child: Text(
                      "OTP",
                      style: GlobalStyles.boldStyle.copyWith(
                        color: index == 2
                            ? Colors.black
                            : ColorConstants().yellow2MBKE,
                      ),
                    )),
                    decoration: BoxDecoration(
                      color: index == 2
                          ? ColorConstants().yellow2MBKE
                          : Color.fromRGBO(43, 46, 55, 0.51),
                      borderRadius:
                          index == 2 ? BorderRadius.circular(4) : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
     
      ],
    );
  }
}
