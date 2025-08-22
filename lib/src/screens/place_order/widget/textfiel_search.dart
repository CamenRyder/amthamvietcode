import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:api_sdk/main.dart';
import 'package:flutter/services.dart';
// import 'package:msvn/src/widgets/custom_dialog.dart';ggk
import 'package:msvn/main.dart';
import 'package:shared/modules/place_order/bloc/place_order/place_order_bloc_public.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

class TextFieldSearch extends StatefulWidget {
  String stockSymbol;
  PlaceOrderBloc? placeOrderBloc;
  Function(String, bool)? itemSubmitted;
  bool disable;
    TextFieldSearch(
      {super.key,
      required this.stockSymbol,
       this.placeOrderBloc,
      this.itemSubmitted,
      this.disable = false});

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

  confimsss() {
    Navigator.pop(context);
  }

  String demoText = "";
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<dynamic>(
      future: ApiSdk.getStockList({'indexCode': ""}),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          print(snapshot.data.toString());

          StockListResponse stockListResponse =
              StockListResponse.fromJson(snapshot.data);
          List<String> getListStock() {
            List<String> _list = [];
            for (int i = 0; i < stockListResponse.result!.length; i++) {
              if (stockListResponse.result![i].length <= 3) {
                _list.add(stockListResponse.result![i]);
              }
            }
            return _list;
          }

          return AutoCompleteTextField<String>(
            unFocusOnItemSubmitted: true,
            onFocusChanged: (check) {
              setState(() {
                demoText = controller.text;
              });
              if (widget.placeOrderBloc != null) {
                widget.placeOrderBloc!.add(PlaceOrderGetStart());
              }
            },
            style: GlobalStyles.boldStyle.copyWith(
              color: Colors.white,
            ),
            inputFormatters: [
              UpperCaseTextFormatter(),
            ],
            decoration: InputDecoration(
              
              focusColor: Colors.transparent, isDense: true,
              focusedBorder: InputBorder.none,
              border: InputBorder.none,
              hintText: "Search Stock", enabled: !widget.disable,
              labelStyle: GlobalStyles.normalStyle,
              hintStyle: GlobalStyles.normalStyle,
              // suffixIcon: Icon(Icons.search)
            ),
            clearOnSubmit: false,
            textSubmitted: (data) {
              //bấm phím xong sau khi nhâp mã
              // print("submit12");
              bool present = false;
              for (int i = 0; i < stockListResponse.result!.length; i++) {
                if (stockListResponse.result![i] == data) {
                  present = true;
                }
              }
              if (present == true) {
                if (widget.itemSubmitted != null) {
                  widget.itemSubmitted!(data, true);
                }
                // if (widget.itemSubmitted != null) {
                //   widget.itemSubmitted!(data,true);
                // }
              } else {
                if (controller.text == "") {
                  setState(() {
                    controller.text = "";
                  });
                } else {
                  setState(() {
                    controller.text = demoText;
                  });
                }

                widget.itemSubmitted!(controller.text, false);
                // CustomDialogUtils.customDialog(
                //     context, "Error", LocaleKeys.ECI010.tr(), confimsss);
                // ShowToarCustom().showError("cổ phiếu không tồn tại");
              }
            },
            controller: controller,
            cursorColor: Colors.transparent,
            itemSubmitted: (item) {
              if (widget.itemSubmitted != null) {
                widget.itemSubmitted!(item, true);
              }
              // if (widget.itemSubmitted != null) {
              //   widget.itemSubmitted!(item);
              // }
              setState(() {
                controller.text = item;
              });
            },
            key: key,
            suggestions: getListStock(),
            itemBuilder: (context, suggestion) => Container(
              color: Color.fromARGB(211, 32, 32, 32),
              // color: Colors.black,
              child: Padding(
                  child: Center(
                      child: Text(
                    suggestion,
                    style: GlobalStyles.boldStyle.copyWith(fontSize: 14),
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
