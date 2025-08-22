import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/stock_transfer/widget/data_gird_history.dart';
import 'package:msvn/src/screens/stock_transfer/widget/data_gird_transfer.dart';
import 'package:msvn/src/widgets/constants.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate(
            [
              Row(
                children: [
                  Text(
                    LocaleKeys.From_date.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants.grey1MBKED,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    convertDateDateTime(DateTime.now()),
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().mainColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  Spacer(),
                  Text(
                    LocaleKeys.From_date.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants.grey1MBKED,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    convertDateDateTime(DateTime.now()),
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().mainColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    LocaleKeys.symbol.tr() + "   ",
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants.grey1MBKED,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  SizedBox(
                    width: 100,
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
                ],
              ),
              SizedBox(
                width: 10,
              ),
              DataGiridHistoryTab()
            ],
          ),
        ),
      ],
    );
  }
}
