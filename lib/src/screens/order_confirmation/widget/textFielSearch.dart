import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

List<String> listSymbol = [];

class SearchScreen extends StatefulWidget {
  Function(String) itemSubmitted;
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
      child: Container(
        // height: 40,
        padding: EdgeInsets.symmetric(
          horizontal: 8,
        ),
        width: GetSize().getWidth(context) * 0.7,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Theme.of(context).shadowColor,
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
              textSelectionTheme:
                  TextSelectionThemeData(selectionColor: Colors.blue)),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
                color: Theme.of(context).shadowColor,
                borderRadius: BorderRadius.circular(14)),
            child: TextField(
              inputFormatters: [
                UpperCaseTextFormatter(),
              ],
              onChanged: (value) {
                widget.itemSubmitted(value);
                // filterHistory(status, type);
                // setState(() {
                //   searchNormal = widget.searchController.text;
                // });
              },
              onEditingComplete: () {
                FocusManager.instance.primaryFocus?.unfocus();
                widget.itemSubmitted(widget.controller.text);
                // filterHistory(status, type);
                // setState(() {
                //   searchNormal = widget.searchController.text;
                // });
              },
              style: GlobalStyles2.normalStyle.copyWith(
                color: Theme.of(context).primaryColorDark,
                fontSize: titleSize,
              ),
              controller: widget.controller,
              cursorColor: Theme.of(context).primaryColorDark,
              decoration: InputDecoration(
                labelStyle: GlobalStyles2.normalStyle.copyWith(
                  fontSize: textSize,
                  color: Theme.of(context).primaryColorDark,
                ),
                hintText: LocaleKeys.searchIdStock.tr(),
                hintStyle: GlobalStyles2.normalStyle.copyWith(
                  color: ColorConstants().grey1IDP,
                  fontSize: titleSize,
                ),
                border: InputBorder.none,
                icon: GestureDetector(
                  onTap: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  child: SvgPicture.asset(
                    'assets/images/svg/search.svg',
                    color: ColorConstants().grey1IDP,
                  ),
                ),
                // suffixIcon: SvgPicture.asset(
                //   'assets/images/svg/microphone.svg',
                //   color: ColorConstants().grey1IDP,
                // ),
                suffixIconConstraints: const BoxConstraints(
                  maxHeight: 16,
                  maxWidth: 16,
                ),
              ),
            ),
          ),

          // SearchScreen(
          //     focusNode: focusNode,
          //     // stockSymbol: '',
          //     controller: widget.searchController,
          //     itemSubmitted: (text) {
          //       orderConfirmGet(widget.fromDate, widget.toDate,
          //           widget.side, widget.searchController.text);
          //     })
        ),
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
