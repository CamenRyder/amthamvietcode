import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/right_information/model/right_information_model.dart';
import 'package:msvn/src/widgets/constants.dart';

class RightInformationItem extends StatefulWidget {
  int index;
  RightInformationModel rightInformationModel;
  RightInformationItem(
      {super.key, required this.index, required this.rightInformationModel});

  @override
  State<RightInformationItem> createState() => _RightInformationItemState();
}

class _RightInformationItemState extends State<RightInformationItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.rightInformationModel.detail != "") ...[
          Text(
            widget.rightInformationModel.detail,
            maxLines: 3,
            style: GlobalStyles2.boldStyle.copyWith(
                fontSize: 14,
                color: ColorConstants().mainColor,
                fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 15,
          ),
        ],
        Container(
          padding: EdgeInsets.all(20 ),
          margin: EdgeInsets.only(bottom: 15, top: widget.index == 0 ? 15 : 0),
          decoration: BoxDecoration(
            color: ColorConstants().grey1MBKE.withOpacity(0.06),
          ),
          child: Column(
            children: [
              _rowText(
                  text1: "Stock code",
                  text2: widget.rightInformationModel.stockCode),
              _rowText(
                  text1: "Execute rate",
                  text2: widget.rightInformationModel.executeRate),
              _rowText(
                  text1: "Offering price",
                  text2: widget.rightInformationModel.offeringPrice
                      .convertDoubleNumber()),
              _rowText(
                  text1: "Ex-right date",
                  text2: convertDateDateTime(
                      widget.rightInformationModel.rightDate)),
              _rowText(
                  text1: "Deadline",
                  text2: convertDateDateTime(
                      widget.rightInformationModel.deadline)),
              _rowText(
                  text1: "Holding vol",
                  text2: widget.rightInformationModel.holdingVol
                      .convertDoubleNumber()),
              _rowText(
                  text1: "Registerable vol",
                  text2: widget.rightInformationModel.registerableVol
                      .convertDoubleNumber()),
              Container(
                margin: EdgeInsets.only(left: 35, right: 35, top: 15),
                width: double.infinity,
                height: 35,
                decoration: BoxDecoration(
                  color: Color(0xFFFECF00),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Center(
                  child: Text(
                    'Exercise',
                    textAlign: TextAlign.center,
                    style: GlobalStyles.normalStyle.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: ColorConstants().black1MBKE),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rowText({required String text1, required String text2}) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 0, 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text1,
            style: GlobalStyles.normalStyle.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: ColorConstants().grey1MBKE),
          ),
          Text(
            text2,
            style: GlobalStyles.normalStyle.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: ColorConstants().white1MBKE),
          )
        ],
      ),
    );
  }
}
