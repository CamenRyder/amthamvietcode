import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class DialogStockTransfer extends StatefulWidget {
  const DialogStockTransfer({super.key});

  @override
  State<DialogStockTransfer> createState() => _DialogStockTransferState();
}

class _DialogStockTransferState extends State<DialogStockTransfer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: AlertDialog(
        insetPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        backgroundColor: Color(0xFF171E26),
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Container(
          padding: EdgeInsets.only(left: 20, right: 20),
          color: Color(0xFF262B32),
          width: double.infinity,
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Stock transfer",
                textAlign: TextAlign.center,
                softWrap: true,
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().mainColor,
                  fontSize: 18,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                "X",
                style: GlobalStyles.normalStyle.copyWith(fontSize: 20),
              )
            ],
          ),
        ),
        content: Container(
          padding: EdgeInsets.only(left: 20, right: 20),
          height: 100,
          width: GetSize().getWidth(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Text(
                "From 1209786 to 1209781",
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants.grey1MBKED,
                  fontSize: 14,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Symbol ACB, volume 8",
                style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants.grey1MBKED,
                  fontSize: 14,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    "Comfirmation code (static PIN)",
                    style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants.grey1MBKED,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 25,
                      child: TextFormField(
                        // controller: _model.textController,
                        autofocus: false,
                        obscureText: false,
                        decoration: InputDecoration(
                          isCollapsed: false,
                          contentPadding: EdgeInsets.only(top: 5, bottom: 5),
                          // labelText: 'Label here...',
                          // labelStyle: FlutterFlowTheme.of(context).labelMedium,
                          // hintStyle: FlutterFlowTheme.of(context).labelMedium,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1,
                            ),
                          ),
                        ),
                        // style: FlutterFlowTheme.of(context).bodyMedium,
                        // validator: _model.textControllerValidator.asValidator(context),
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        actions: <Widget>[
          // selectTexField(),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        // width: double.infinity,
                        height: 40,
                        child: Center(
                            child: Text(LocaleKeys.agree.tr(),
                                style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().black1MBKE))),
                        decoration: BoxDecoration(
                          color: ColorConstants().mainColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    )),
              ),
              // Expanded(
              //   child: Padding(
              //       padding: const EdgeInsets.only(left: 30, right: 30),
              //       child: InkWell(
              //           onTap: () {
              //             // if (textEditingController.text == "") {
              //             //   showErrorDialog(context, LocaleKeys.ECI422.tr(),
              //             //       () {
              //             //     Navigator.pop(context);
              //             //   });
              //             // } else {
              //             //   widget.ontap!(textEditingController.text, savePin);
              //             // }
              //           },
              //           child: styleButtton)),
              // ),
            ],
          ),
        ],
      ),
    );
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
          SizedBox(
            width: double.infinity,
            child: Dialog(
              backgroundColor:
                  Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
              child: GestureDetector(
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: 400,
                      maxWidth: 1500,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.only(left: 20, right: 20),
                            color: Color(0xFF262B32),
                            width: double.infinity,
                            height: 50,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Stock transfer",
                                  textAlign: TextAlign.center,
                                  softWrap: true,
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants().mainColor,
                                    fontSize: 18,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  "X",
                                  style: GlobalStyles.normalStyle
                                      .copyWith(fontSize: 20),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 20, right: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "From 1209786 to 1209781",
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants.grey1MBKED,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  "Symbol ACB, volume 8",
                                  style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants.grey1MBKED,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      "Comfirmation code (static PIN)",
                                      style: GlobalStyles.normalStyle.copyWith(
                                        color: ColorConstants.grey1MBKED,
                                        fontSize: 14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: SizedBox(
                                        height: 25,
                                        child: TextFormField(
                                          // controller: _model.textController,
                                          autofocus: false,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isCollapsed: false,
                                            // labelText: 'Label here...',
                                            // labelStyle: FlutterFlowTheme.of(context).labelMedium,
                                            // hintStyle: FlutterFlowTheme.of(context).labelMedium,
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.white,
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.white,
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.white,
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.white,
                                                width: 1,
                                              ),
                                            ),
                                          ),
                                          // style: FlutterFlowTheme.of(context).bodyMedium,
                                          // validator: _model.textControllerValidator.asValidator(context),
                                        ),
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          )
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
