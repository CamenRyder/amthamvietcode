import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:api_sdk/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:shared/modules/priceboard/models/stock_list_response.dart';

List<String> listSymbol = [];

class SearchScreen extends StatefulWidget {
  Function(String)? itemSubmitted;
   
  FocusNode? focusNode;
  TextEditingController controller;
  SearchScreen(
      {super.key,
      this.focusNode,
      required this.itemSubmitted,
      required this.controller});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late PlaceOrderBloc placeOrderBloc;
  GlobalKey<AutoCompleteTextFieldState<String>> key =
      GlobalKey<AutoCompleteTextFieldState<String>>();
  String? selected;
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: FutureBuilder<dynamic>(
        future: ApiSdk.getStockList({'indexCode': ""}),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            // try {} catch (e) {}
            StockListResponse stockListResponse =
                StockListResponse.fromJson(snapshot.data);
            bool checkItem(String item) {
              for (int i = 0; i < stockListResponse.result!.length; i++) {
                if (stockListResponse.result![i] == item) {
                  return true;
                }
              }
              return false;
            }

            listSymbol = stockListResponse.result!;
            return Container(
              decoration: BoxDecoration(
                color: ColorConstants().transparentMBKE,
                borderRadius: BorderRadius.circular(5),
              ),
              height: 45,
              padding: EdgeInsets.only(left: 10, right: 10),
              child: AutoCompleteTextField<String>(
                unFocusOnItemSubmitted: true,
                onFocusChanged: (check) {
                  // widget.placeOrderBloc.add(PlaceOrderGetStart());
                },
                style: GlobalStyles2.normalStyle.copyWith(
                    color: Theme.of(context).primaryColorDark,
                    fontSize: titleSize,
                    fontWeight: FontWeight.w400),
                inputFormatters: [
                  UpperCaseTextFormatter(),
                ],
                focusNode: widget.focusNode,
                decoration: InputDecoration(
                  labelStyle: GlobalStyles2.normalStyle.copyWith(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                  // suffixIcon: SvgPicture.asset(
                  //   'assets/images/svg/microphone.svg',
                  //   color: ColorConstants().grey1IDP,
                  // ),
                  suffixIconConstraints: BoxConstraints(
                    maxHeight: 16,
                    maxWidth: 16,
                  ),
                  hintText: LocaleKeys.searchIdStock.tr(),
                  hintStyle: GlobalStyles2.normalStyle.copyWith(
                      fontWeight: FontWeight.w400, fontSize: titleSize),
                  border: InputBorder.none,
                  icon: GestureDetector(
                    onTap: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      // widget.rightBloc.add(SearchRightPerform(
                      //     symbol: controller.text.toUpperCase()));
                      // setState(() {
                      //   isLoad = true;
                      //   Timer(Duration(seconds: 3), () {
                      //     isLoad = false;
                      //   });
                      // });
                    },
                    child: SvgPicture.asset(
                      'assets/images/svg/search.svg',
                      color: ColorConstants().grey1IDP,
                    ),
                  ),
                ),
                clearOnSubmit: false,
                textSubmitted: (item) {
                  if (item == "") {
                    widget.itemSubmitted!(item);
                  } else if (checkItem(item)) {
                    widget.itemSubmitted!(item);
                  } else {
                    showErrorAlertBVSC(
                        context, LocaleKeys.ECI010.tr(), null, () {});
                  }
                },
                controller: widget.controller,
                cursorColor: Theme.of(context).primaryColorDark,
                itemSubmitted: (item) {
                  widget.itemSubmitted!(item);
                  print("itemSubmitted itemSubmitted: " + item);
                },
                key: key,
                suggestions: stockListResponse.result!,
                itemBuilder: (context, suggestion) => Container(
                  color: Color.fromARGB(211, 32, 32, 32),
                  // color: Colors.black,
                  child: Padding(
                      child: Center(
                          child: AutoSizeText(
                        suggestion,
                        maxFontSize: 20,
                        minFontSize: 16,
                        style: GlobalStyles2.normalStyle.copyWith(
                            fontWeight: FontWeight.w400, fontSize: titleSize),
                      )),
                      padding: EdgeInsets.all(8.0)),
                ),
                itemSorter: (a, b) {
                  if (a == b)
                    return 1;
                  else
                    return 0;
                },
                itemFilter: (suggestion, input) =>
                    suggestion.toLowerCase().startsWith(input.toLowerCase()),
              ),
            );
          } else {
            return TextField(
              onSubmitted: (value) {},
              // unFocusOnItemSubmitted: true,
              // onFocusChanged: (check) {
              //   // widget.placeOrderBloc.add(PlaceOrderGetStart());
              // },
              style: GlobalStyles2.normalStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: titleSize,
                  fontWeight: FontWeight.w400),
              inputFormatters: [
                UpperCaseTextFormatter(),
              ],
              focusNode: widget.focusNode,
              decoration: InputDecoration(
                labelStyle: GlobalStyles2.normalStyle.copyWith(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                // suffixIcon: SvgPicture.asset(
                //   'assets/images/svg/microphone.svg',
                //   color: ColorConstants().grey1IDP,
                // ),
                suffixIconConstraints: BoxConstraints(
                  maxHeight: 16,
                  maxWidth: 16,
                ),
                hintText: LocaleKeys.searchIdStock.tr(),
                hintStyle: GlobalStyles2.normalStyle
                    .copyWith(fontWeight: FontWeight.w400, fontSize: titleSize),
                border: InputBorder.none,
                icon: GestureDetector(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    // widget.rightBloc.add(SearchRightPerform(
                    //     symbol: controller.text.toUpperCase()));
                    // setState(() {
                    //   isLoad = true;
                    //   Timer(Duration(seconds: 3), () {
                    //     isLoad = false;
                    //   });
                    // });
                  },
                  child: SvgPicture.asset(
                    'assets/images/svg/search.svg',
                    color: ColorConstants().grey1IDP,
                  ),
                ),
              ),
              // clearOnSubmit: false,
              // textSubmitted: (item) {
              //   if (item == "") {
              //     widget.itemSubmitted!(item);
              //   } else if (checkItem(item)) {
              //     widget.itemSubmitted!(item);
              //   } else {
              //     showErrorAlertBVSC(
              //         context, LocaleKeys.ECI010.tr(), null, () {});
              //   }
              // },
              controller: widget.controller,
              cursorColor: Theme.of(context).primaryColorDark,
              // itemSubmitted: (item) {
              //   widget.itemSubmitted!(item);
              //   print("itemSubmitted itemSubmitted: " + item);
              // },
              key: key,
              // suggestions: stockListResponse.result!,
              // itemBuilder: (context, suggestion) => Container(
              //   color: Color.fromARGB(211, 32, 32, 32),
              //   // color: Colors.black,
              //   child: Padding(
              //       child: Center(
              //           child: AutoSizeText(
              //         suggestion,
              //         maxFontSize: 20,
              //         minFontSize: 16,
              //         style: GlobalStyles2.normalStyle.copyWith(
              //             fontWeight: FontWeight.w400, fontSize: titleSize),
              //       )),
              //       padding: EdgeInsets.all(8.0)),
              // ),
              // itemSorter: (a, b) {
              //   if (a == b)
              //     return 1;
              //   else
              //     return 0;
              // },
              // itemFilter: (suggestion, input) =>
              //     suggestion.toLowerCase().startsWith(input.toLowerCase()),
            );
          }
        },
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
