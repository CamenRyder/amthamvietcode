import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:api_sdk/main.dart';
import 'package:flutter/services.dart';
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';

import '../../../widgets/dialog_time.dart';

class TextFieldSearch extends StatefulWidget {
  String stockSymbol;
  Function(String)? itemSubmitted;
  TextFieldSearch({super.key, required this.stockSymbol, this.itemSubmitted});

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
    _cgmOperationScreenBloc =
        CGMOperationScreenController().cgmOperationScreenBloc;
    placeOrderBloc = PlaceOrderController().placeOrderBloc;
    _cgmOperationScreenBloc.add(CGMOperationScreenEventGetStockList(listName: ""));
    // setState(() {
    //   controller;
    // });
    super.initState();
  }

  List<String> listStock = [];
  late CGMOperationScreenBloc _cgmOperationScreenBloc;
  @override
  Widget build(BuildContext context) {
    return BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
        bloc: _cgmOperationScreenBloc,
        listener: (BuildContext context, CGMOperationScreenState state) {
          print("CGMOperationScreenState: " + state.toString());

          if (state is CGMOperationScreenGetStockListDone) {
            setState(() {
              listStock = [];

              for (int i = 0; i < state.listStock.length; i++) {
                if (state.listStock[i].length == 3) {
                  listStock.add(state.listStock[i]);
                }
              }
            });
            _cgmOperationScreenBloc.emit(CGMOperationScreenInitial());
          }
        },
        child: AutoCompleteTextField<String>(
          unFocusOnItemSubmitted: true,
          onFocusChanged: (check) {
            // widget.placeOrderBloc.add(PlaceOrderGetStart());
          },
          style: GlobalStyles.normalStyle.copyWith(
            color: Theme.of(context).primaryColorDark,
          ),
          inputFormatters: [
            UpperCaseTextFormatter(),
          ],
          decoration: InputDecoration(
            labelStyle: GlobalStyles.normalStyle.copyWith(
              fontSize: 17,
              color: Colors.black,
            ),
            suffixIcon: SvgPicture.asset(
              'assets/images/svg/microphone.svg',
              color: ColorConstants().grey1IDP,
            ),
            suffixIconConstraints: BoxConstraints(
              maxHeight: 17,
              maxWidth: 17,
            ),
            hintText: LocaleKeys.Search_by_securities_code.tr(),
            hintStyle: GlobalStyles.normalStyle.copyWith(
              color: ColorConstants().grey1IDP,
              fontSize: 14,
            ),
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
          textSubmitted: (data) {
            bool present = false;
            for (int i = 0; i < listStock.length; i++) {
              if (listStock[i] == data) {
                present = true;
              }
            }
            if (present == true && controller.text.split(" ") == "") {
            } else {
              // ShowToarCustom().showError(" ");
              showErrorAlertBVSC(context, LocaleKeys.ECI010.tr(), null, () {});
            }
          },
          controller: controller,
          cursorColor: Theme.of(context).primaryColorDark,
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
          suggestions: listStock,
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
        ));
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
