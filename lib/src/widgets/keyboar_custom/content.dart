import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:msvn/main.dart';
import 'custom_input.dart';

class Content extends StatefulWidget {
  final bool isDialog;
  num stepValue;
  num maxPrice;
  num minPrce;
  String initValue;
  num priceEnd;
  bool enabled;
  bool newValue;
  Function(String)? onTap;
  String marketName;
  Content(
      {Key? key,
      this.isDialog = false,
      required this.stepValue,
      required this.maxPrice,
      required this.minPrce,
      this.onTap,
      required this.priceEnd,
      required this.enabled,
      required this.newValue,
      required this.initValue,
      required this.marketName})
      : super(key: key);

  @override
  _ContentState createState() => _ContentState();
}

class _ContentState extends State<Content> {
  final FocusNode _nodeText10 = FocusNode();

  var custom3Notifier = ValueNotifier<String>("0");

  TextEditingController _textEditingController = new TextEditingController();

  /// Creates the [KeyboardActionsConfig] to hook up the fields
  /// and their focus nodes to our [FormKeyboardActions].
  KeyboardActionsConfig _buildConfig(BuildContext context) {
    return KeyboardActionsConfig(
      keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
      keyboardBarColor: Colors.grey[200],
      nextFocus: true,
      actions: [
        KeyboardActionsItem(
          onTapAction: () {
            print("onTap Action");
          },
          focusNode: _nodeText10,
          displayActionBar: false,
          footerBuilder: (_) => NumericKeyboard(
            focusNode: _nodeText10,
            notifier: custom3Notifier,
            initValue: value.toString(),
            marketName: widget.marketName,
            priceEnd: widget.priceEnd.toString(),
          ),
        ),
      ],
    );
  }

  setBuild() {
    if (widget.newValue) {
      print("new value: " + widget.newValue.toString());
      value = widget.initValue.toString();
      widget.newValue = false;
      print("new value: " + widget.newValue.toString());
    }
  }

  @override
  void initState() {
    value = widget.initValue;
    // TODO: implement initState
    super.initState();
  }

  String backupInit = "0";
  String value = "";
  @override
  Widget build(BuildContext context) {
    custom3Notifier.value = widget.initValue;
    // print("rebuild initValue 1: " + value.toString());
    // if (widget.initValue != "0") {
    //   setState(() {
    //     value = widget.initValue.toString();
    //   });
    //   widget.initValue = "0";
    // }
    // print("rebuild initValue 2: " + value.toString());
    return KeyboardActions(
      autoScroll: false,
      disableScroll: false,
      isDialog: widget.isDialog,
      config: _buildConfig(context),
      child: SizedBox(
          height: widget.enabled ? 60 : 40,
          // color: Colors.red,
          width: GetSize().getWidth(context) / 2,
          child: widget.enabled
              ? KeyboardCustomInput<String>(
                  focusNode: _nodeText10,
                  notifier: custom3Notifier,
                  builder: (context, val, hasFocus) {
                    print("addListener: " + hasFocus.toString());
                    if (hasFocus! && val != "0") {
                      value = val;
                      widget.onTap!(value);
                    } else if (widget.initValue.toString() != "0") {
                      value = widget.initValue.toString();
                      backupInit = widget.initValue.toString();
                      widget.initValue = "0";
                      widget.onTap!(value);
                    }
                    if (val == "" || val == ".") {
                      value = "0";
                    }
                    // value = val;
                    // if(){}
                    // setBuild();

                    // if (widget.initValue != "0") {
                    //   print("ebuild initValue object");
                    //   value = widget.initValue;

                    //   widget.initValue = "0";
                    // }
                    return Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: ColorConstants.grey1MBKED.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: GetSize().getWidth(context) / 8,
                            height: double.infinity,
                            child: InkWell(
                              onTap: widget.enabled
                                  ? () {
                                      try {
                                        setState(() {
                                          value = (num.parse(value) -
                                                  widget.stepValue)
                                              .toStringAsFixed(2);
                                          custom3Notifier.value = value;
                                        });
                                        print("123456: " +
                                            widget.initValue.toString());
                                        if (widget.onTap != null) {
                                          widget.onTap!(value);
                                        }

                                        print("custom3Notifier.value: " +
                                            custom3Notifier.value);
                                      } catch (e) {}
                                    }
                                  : null,
                              child: Center(
                                child: Text(
                                  "-",
                                  textAlign: TextAlign.center,
                                  style: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().white1MBKE,
                                      fontSize: 25,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                value.toString(),
                                style: GlobalStyles.normalStyle.copyWith(
                                    color: ColorConstants().white1MBKE,
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal),
                              ),
                            ),
                          ),
                          Container(
                            width: GetSize().getWidth(context) / 8,
                            height: double.infinity,
                            child: InkWell(
                              onTap: widget.enabled
                                  ? () {
                                      try {
                                        setState(() {
                                          value = (num.parse(value) +
                                                  widget.stepValue)
                                              .toStringAsFixed(2);
                                          custom3Notifier.value = value;
                                        });

                                        if (widget.onTap != null) {
                                          widget.onTap!(value);
                                        }
                                      } catch (e) {}
                                    }
                                  : null,
                              child: Center(
                                child: Text(
                                  "+",
                                  textAlign: TextAlign.center,
                                  style: GlobalStyles.normalStyle.copyWith(
                                      color: ColorConstants().white1MBKE,
                                      fontSize: 25,
                                      fontWeight: FontWeight.w400),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              : Container(
                  height: 60,
                  decoration: BoxDecoration(
                    color: ColorConstants.grey1MBKED.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: GetSize().getWidth(context) / 8,
                        child: InkWell(
                          onTap: () {
                            if (widget.minPrce == value) {
                              if (widget.onTap != null) {
                                widget.onTap!(value);
                              }
                            } else {
                              value = (num.parse(value) - widget.stepValue)
                                  .toString();
                              if (widget.onTap != null) {
                                widget.onTap!(value);
                              }
                            }
                          },
                          child: Text(
                            "-",
                            textAlign: TextAlign.center,
                            style: GlobalStyles.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 25,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextFormField(
                          showCursor: false,
                          keyboardType: TextInputType.none,
                          textAlign: TextAlign.center,
                          // key: _model.textFieldKey,
                          controller: _textEditingController,
                          // focusNode: focusNode,
                          // onEditingComplete: onEditingComplete,
                          autofocus: false,
                          obscureText: false,
                          decoration: InputDecoration(
                            isCollapsed: true,
                            // hintStyle: FlutterFlowTheme.of(context).bodyText2.override(
                            //       fontFamily: 'Poppins',
                            //       color: FlutterFlowTheme.of(context).primaryBtnText,
                            //     ),
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            focusedErrorBorder: InputBorder.none,
                          ), // style: FlutterFlowTheme.of(context).bodyText1,
                          maxLines: null,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                          // validator: _model.textControllerValidator.asValidator(context),
                        ),
                      ),
                      SizedBox(
                        width: GetSize().getWidth(context) / 8,
                        child: InkWell(
                          onTap: () {
                            try {
                              if (widget.maxPrice == value) {
                                if (widget.onTap != null) {
                                  widget.onTap!(value);
                                }
                              } else {
                                value = (num.parse(value) + widget.stepValue)
                                    .toString();
                                if (widget.onTap != null) {
                                  widget.onTap!(value);
                                }
                              }
                            } catch (e) {}
                          },
                          child: Text(
                            "+",
                            textAlign: TextAlign.center,
                            style: GlobalStyles.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 25,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
    );
  }
}
