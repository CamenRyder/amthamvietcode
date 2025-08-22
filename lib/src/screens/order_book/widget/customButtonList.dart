import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class CustomButtonList extends StatefulWidget {
  Function(int) changeType;
  String textIndex2;
  CustomButtonList(
      {super.key, required this.changeType, required this.textIndex2});

  @override
  State<CustomButtonList> createState() => _CustomButtonTimeState();
}

class _CustomButtonTimeState extends State<CustomButtonList> {
  int index = 0;
  @override
  void initState() {
    // TODO: implement initState
    setState(() {
      index = 0;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: GetSize().getWidth(context),
      child: Center(
        child: ListView(
          // mainAxisAlignment: MainAxisAlignment.center,
          scrollDirection: Axis.horizontal,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  index = 0;
                });
                widget.changeType(0);
              },
              child: Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Center(
                    child: Text(
                  LocaleKeys.all.tr(),
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
                )),
                decoration: BoxDecoration(
                  color: index == 0
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 0
                      ? BorderRadius.circular(4)
                      : BorderRadius.only(
                          topLeft: Radius.circular(4),
                          bottomLeft: Radius.circular(4)),
                ),
              ),
            ),
            if (index != 1 && index != 0) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 1;
                });
                widget.changeType(1);
              },
              child: Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Center(
                    child: Text(
                  LocaleKeys.pending.tr(),
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
                )),
                decoration: BoxDecoration(
                  color: index == 1
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 1 ? BorderRadius.circular(4) : null,
                ),
              ),
            ),
            if (index != 1 && index != 2) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 2;
                });
                widget.changeType(2);
              },
              child: Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Center(
                    child: Text(
                  widget.textIndex2,
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
                )),
                decoration: BoxDecoration(
                  color: index == 2
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 2 ? BorderRadius.circular(4) : null,
                ),
              ),
            ),
            if (index != 2 && index != 3) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 3;
                });
                widget.changeType(3);
              },
              child: Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Center(
                    child: Text(
                  LocaleKeys.cancelled.tr(),
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
                )),
                decoration: BoxDecoration(
                  color: index == 3
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 3 ? BorderRadius.circular(4) : null,
                ),
              ),
            ),
            if (index != 3 && index != 4) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 4;
                });
                widget.changeType(4);
              },
              child: Container(
                padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
                child: Center(
                    child: Text(
                  LocaleKeys.rejected.tr(),
                  textAlign: TextAlign.center,
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
                )),
                decoration: BoxDecoration(
                  color: index == 4
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 4 ? BorderRadius.circular(4) : null,
                ),
              ),
            ),

            // if (index != 4 && index != 5) ...[
            //   Container(
            //       margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
            //       width: 1,
            //       color: ColorConstants.grey6MBKED),
            // ],
            // InkWell(
            //   onTap: () {
            //     setState(() {
            //       index = 5;
            //     });
            //   },
            //   child: Container(
            //     padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            //     child: Center(
            //         child: Text(
            //       LocaleKeys.cancelled.tr(),
            //       style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            //     )),
            //     decoration: BoxDecoration(
            //       color: index == 5
            //           ? Color.fromRGBO(255, 208, 0, 0.333)
            //           : Color.fromRGBO(43, 46, 55, 0.51),
            //       borderRadius: index == 5
            //           ? BorderRadius.circular(4)
            //           : BorderRadius.only(
            //               topRight: Radius.circular(4),
            //               bottomRight: Radius.circular(4)),
            //     ),
            //   ),
            // ),
            // if (index != 5 && index != 6) ...[
            //   Container(
            //       margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
            //       width: 1,
            //       color: ColorConstants.grey6MBKED),
            // ],
            // InkWell(
            //   onTap: () {
            //     setState(() {
            //       index = 6;
            //     });
            //   },
            //   child: Container(
            //     padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
            //     child: Center(
            //         child: Text(
            //       LocaleKeys.unsuccessfully.tr(),
            //       style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            //     )),
            //     decoration: BoxDecoration(
            //       color: index == 6
            //           ? Color.fromRGBO(255, 208, 0, 0.333)
            //           : Color.fromRGBO(43, 46, 55, 0.51),
            //       borderRadius: index == 6
            //           ? BorderRadius.circular(4)
            //           : BorderRadius.only(
            //               topRight: Radius.circular(4),
            //               bottomRight: Radius.circular(4)),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
