import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/widgets/currency_input_formatter.dart';
import 'package:msvn/translations/locate_keys.g.dart';

class InputMinMaxAmount extends StatelessWidget {
  const InputMinMaxAmount({
    Key? key,
    required this.minController,
    required this.maxController,
  }) : super(key: key);

  final TextEditingController minController;
  final TextEditingController maxController;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            child: Theme(
              data: Theme.of(context).copyWith(
                  textSelectionTheme:
                      TextSelectionThemeData(selectionColor: Colors.blue)),
              child: TextField(
                inputFormatters: <TextInputFormatter>[NumericTextFormatter()],
                cursorColor: Theme.of(context).primaryColorDark,
                controller: minController,
                keyboardType: TextInputType.number,
                style: GlobalStyles2.normalStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: 15,
                ),
                // maxLength: 10,
                decoration: InputDecoration(
                  counterText: "",
                  hintText: LocaleKeys.Minimum_amount.tr(),
                  hintStyle: GlobalStyles2.normalStyle.copyWith(
                    fontSize: 10,
                    color: ColorConstants().grey15MBKE,
                  ),
                  suffixIcon:
                      SvgPicture.asset("assets/images/svg/dollar_icon.svg"),
                  suffixIconConstraints: BoxConstraints(
                    maxHeight: 14,
                    maxWidth: 14,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 10,
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.only(right: 10),
            child: Theme(
              data: Theme.of(context).copyWith(
                  textSelectionTheme:
                      TextSelectionThemeData(selectionColor: Colors.blue)),
              child: TextField(
                inputFormatters: <TextInputFormatter>[NumericTextFormatter()],
                cursorColor: Theme.of(context).primaryColorDark,
                controller: maxController,
                keyboardType: TextInputType.number,
                style: GlobalStyles2.normalStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: 15,
                ),
                // maxLength: 10,
                decoration: InputDecoration(
                  counterText: "",
                  hintText: LocaleKeys.Maximum_amount.tr(),
                  hintStyle: GlobalStyles2.normalStyle.copyWith(
                    fontSize: 10,
                    color: ColorConstants().grey15MBKE,
                  ),
                  suffixIcon:
                      SvgPicture.asset("assets/images/svg/dollar_icon.svg"),
                  suffixIconConstraints: BoxConstraints(
                    maxHeight: 14,
                    maxWidth: 14,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
