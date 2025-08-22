import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class BuildSelectDate extends StatelessWidget {
  DateTime date;
  Function function;
  BuildSelectDate({required this.date, required this.function});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 107,
      padding: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 0.25,
            color: ColorConstants().grey16MBKE,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.From_date.tr(),
            style: GlobalStyles2.normalStyle.copyWith(
                color: ColorConstants().grey15MBKE,
                fontSize: textSize,
                fontWeight: FontWeight.w300),
          ),
          GestureDetector(
            onTap: () {
              function();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd/MM/yyyy').format(date),
                  style: GlobalStyles.normalStyle.copyWith(
                    color: ColorConstants().blue1MBKE,
                    fontSize: textSize,
                  ),
                ),
                SvgPicture.asset(
                  'assets/images/svg/calender_icon.svg',
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
