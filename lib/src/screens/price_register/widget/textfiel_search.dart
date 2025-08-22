import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:api_sdk/main.dart';
import 'package:flutter/services.dart';
import 'package:msvn/src/widgets/custom_dialog.dart'; 
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

class TextFieldSearch extends StatefulWidget {
  String stockSymbol;
  PlaceOrderBloc placeOrderBloc;
  Function(String)? itemSubmitted;
  TextFieldSearch(
      {super.key,
      required this.stockSymbol,
      required this.placeOrderBloc,
      this.itemSubmitted});

  @override
  State<TextFieldSearch> createState() => _TextFieldSearchState();
}

class _TextFieldSearchState extends State<TextFieldSearch> {
  late PlaceOrderBloc placeOrderBloc;
  GlobalKey<AutoCompleteTextFieldState<String>> key =
      GlobalKey<AutoCompleteTextFieldState<String>>();
  String? selected;
  TextEditingController controller = new TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    controller.text = widget.stockSymbol;

    placeOrderBloc = PlaceOrderController().placeOrderBloc;
    setState(() {
      controller;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<dynamic>(
      future: ApiSdk.getStockList({'indexCode': ""}),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          try {} catch (e) {}
          StockListResponse stockListResponse =
              StockListResponse.fromJson(snapshot.data);
          return AutoCompleteTextField<String>(
            unFocusOnItemSubmitted: true,
            onFocusChanged: (check) {
              widget.placeOrderBloc.add(PlaceOrderGetStart());
            },
            style: GlobalStyles.boldStyle.copyWith(
              color: Colors.white,
              fontSize: 28,
            ),
            inputFormatters: [
              UpperCaseTextFormatter(),
            ],
            decoration: InputDecoration(
              focusColor: Colors.transparent,
              focusedBorder: InputBorder.none,
              border: InputBorder.none,
              hintText: "Search Stock Code:",
              labelStyle: GlobalStyles.normalStyle,
              hintStyle: GlobalStyles.normalStyle,
              // suffixIcon: Icon(Icons.search)
            ),
            clearOnSubmit: false,
            textSubmitted: (data) {
              bool present = false;
              for (int i = 0; i < stockListResponse.result!.length; i++) {
                if (stockListResponse.result![i] == data) {
                  present = true;
                }
              }
              if (present == true) {
                widget.placeOrderBloc.add(PlaceOrderGetAll(
                  symbol: data,
                  accountNo: "",
                  price: 0,
                ));
              } else {
                // ShowToarCustom().showError(" ");
                CustomDialogUtils.customDialog(
                    context, "Error", LocaleKeys.ECI010.tr(), () {
                  Navigator.pop(context);
                });
              }
            },
            controller: controller,
            cursorColor: Colors.transparent,
            itemSubmitted: (item) {
              if (widget.itemSubmitted != null) {
                widget.itemSubmitted!(item);
              }
              if (widget.itemSubmitted != null) {
                widget.itemSubmitted!(item);
              }
              setState(() {
                controller.text = item;
              });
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
                    style: GlobalStyles.boldStyle,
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
          );
        } else {
          return Center(
            child: CircularProgressIndicator(
              color: ColorConstants().yellow2MBKE,
            ),
          );
        }
      },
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
