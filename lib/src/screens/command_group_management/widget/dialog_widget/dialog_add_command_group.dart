import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';

class DialogAdCommandGroup extends StatefulWidget {
  const DialogAdCommandGroup({super.key});

  @override
  State<DialogAdCommandGroup> createState() => _DialogAdCommandGroupState();
}

class _DialogAdCommandGroupState extends State<DialogAdCommandGroup> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Stack(
        children: [
          ClipRRect(
            child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                )),
          ),
          Dialog(
            insetPadding: EdgeInsets.only(
              left: 18,
              right: 18,
              // bottom: 188,
            ),
            backgroundColor:
                Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    constraints: BoxConstraints(
                      minWidth: 400,
                      maxWidth: 1500,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // widget.content,

                          Theme(
                            data: Theme.of(context).copyWith(
                                textSelectionTheme: TextSelectionThemeData(
                                    selectionColor: Colors.blue)),
                            child: TextFormField(
                              onChanged: (value) {
                                // setState(() {
                                //   _money = value.replaceAll(",", "");
                                // });
                                // print(_money);
                              },
                              onFieldSubmitted: (value) {
                                FocusManager.instance.primaryFocus?.unfocus;
                                // getNewIDepositCalculations();
                              },
                              // maxLength: 15,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                // NumericTextFormatter(
                                //     // maxValue: 99999999
                                //     maxValue: int.parse(
                                //   widget.advanceInfoResponse != null
                                //       ? widget.advanceInfoResponse!
                                //                   .retCode ==
                                //               "1"
                                //           ? "0"
                                //           : widget.advanceInfoResponse!
                                //                       .result!.length >
                                //                   0
                                //               ? totalMaximumAdvance()
                                //                   .toString()
                                //               : "0"
                                //       : "0",
                                // ))
                              ],
                              // controller: widget.textEditingController,
                              textAlign: TextAlign.center,
                              style: GlobalStyles.normalStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontSize: 28,
                              ),
                              cursorColor: Theme.of(context).primaryColorDark,
                              keyboardType: TextInputType.number,
                              validator: (value) => value!.isEmpty ? "" : null,
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      width: 1,
                                      color: ColorConstants().blue1MBKE),
                                ),
                                counterText: "",
                                hintText: 'Nhập tên nhóm lệnh',
                                hintStyle: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().grey1MBKE,
                                  fontSize: 28,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Text(
                            "Thêm nhóm lệnh mới",
                            style: GlobalStyles2.normalStyle.copyWith(
                                color: ColorConstants().mainColor,
                                fontSize: titleSize,
                                fontWeight: FontWeight.w400),
                          ),

                          Theme(
                            data: Theme.of(context).copyWith(
                                textSelectionTheme: TextSelectionThemeData(
                                    selectionColor: Colors.blue)),
                            child: TextFormField(
                              onChanged: (value) {
                                // setState(() {
                                //   _money = value.replaceAll(",", "");
                                // });
                                // print(_money);
                              },
                              onFieldSubmitted: (value) {
                                FocusManager.instance.primaryFocus?.unfocus;
                                // getNewIDepositCalculations();
                              },
                              // maxLength: 15,
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                // NumericTextFormatter(
                                //     // maxValue: 99999999
                                //     maxValue: int.parse(
                                //   widget.advanceInfoResponse != null
                                //       ? widget.advanceInfoResponse!
                                //                   .retCode ==
                                //               "1"
                                //           ? "0"
                                //           : widget.advanceInfoResponse!
                                //                       .result!.length >
                                //                   0
                                //               ? totalMaximumAdvance()
                                //                   .toString()
                                //               : "0"
                                //       : "0",
                                // ))
                              ],
                              // controller: widget.textEditingController,
                              textAlign: TextAlign.start,
                              style: GlobalStyles.normalStyle.copyWith(
                                color: Theme.of(context).primaryColorDark,
                                fontWeight: FontWeight.w400,
                                fontSize: titleSize,
                              ),
                              cursorColor: Theme.of(context).primaryColorDark,
                              keyboardType: TextInputType.number,
                              validator: (value) => value!.isEmpty ? "" : null,
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                      width: 1,
                                      color: ColorConstants().blue1MBKE),
                                ),
                                counterText: "",
                                hintText: 'Nhập ghi chú  cho nhóm lệnh',
                                hintStyle: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().grey1MBKE,
                                  fontWeight: FontWeight.w400,
                                  fontSize: titleSize,
                                ),
                              ),
                            ),
                          ),

                          //Row button submit
                          Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      // if (widget.onTapCancel != null) {
                                      //   widget.onTapCancel!();
                                      // }

                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Theme.of(context).shadowColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.close.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      // widget.onTapConfirm();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: ColorConstants().blue1MBKE,
                                      ),
                                      child: Text(
                                        LocaleKeys.create_the_command_group
                                            .tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
