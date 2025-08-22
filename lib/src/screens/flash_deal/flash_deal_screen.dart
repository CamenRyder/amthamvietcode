import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/flash_deal/widget/datagird.dart';
import 'package:msvn/src/widgets/constants.dart';

class FlashDealScreen extends StatefulWidget {
  const FlashDealScreen({super.key});

  @override
  State<FlashDealScreen> createState() => _FlashDealScreenState();
}

class _FlashDealScreenState extends State<FlashDealScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            size: appBarSize,
            color: ColorConstants().yellowRelease,
          ),
        ),
        elevation: 0,
        title: Text(
          LocaleKeys.recommendations.tr(),
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants().white1MBKE),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: ListView(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 0.0),
              child: Column(children: [
                SizedBox(
                  height: 10,
                ),
                AutoSizeText(
                  LocaleKeys.RECOMMENDED_POINTS.tr(),
                  maxFontSize: 18,
                  minFontSize: 16,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().green1MBKE,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  child: AutoSizeText(
                    LocaleKeys.click_on_details.tr(),
                    textAlign: TextAlign.center,
                    style: GlobalStyles.normalStyle.copyWith(
                      fontSize: normalSize,
                      color: ColorConstants().yellow2MBKE,
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  constraints: BoxConstraints(
                      // maxHeight: GetSize().getHeight(context) / 2,
                      maxHeight: 240),
                  child: TopSecurities(),
                ),
                SizedBox(
                  height: 15,
                ),
                SizedBox(
                  width: double.infinity,
                  child: AutoSizeText(
                    LocaleKeys.RECOMMENDED_OBSERVATIONS.tr(),
                    textAlign: TextAlign.center,
                    style: GlobalStyles.boldStyle.copyWith(
                      fontSize: normalSize,
                      color: ColorConstants().green1MBKE,
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 240,
                  child: TopSecurities(),
                ),
                SizedBox(
                  height: 30,
                ),
                AutoSizeText(
                  LocaleKeys.recommendations_MSVN.tr(),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.clip,
                  style: GlobalStyles.normalStyle.copyWith(
                    fontSize: normalSize,
                    color: ColorConstants().yellow2MBKE,
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
              ]),
            ),
            // Center(
            //   child: Container(
            //     height: 50,
            //     width: double.infinity,
            //     margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
            //     child: InkWell(
            //       onTap: () {
            //         FlashDealDialogUtils.banerDialog(
            //           context,
            //         );
            //       },
            //       child: Center(
            //         child: AutoSizeText(
            //           LocaleKeys.buy_on_recommendation.tr(),
            //           style: GlobalStyles.boldStyle.copyWith(
            //               color: ColorConstants().black1MBKE,
            //               fontSize: 16,
            //               fontWeight: FontWeight.w700),
            //         ),
            //       ),
            //     ),
            //     decoration: BoxDecoration(
            //       color: ColorConstants().yellow2MBKE,
            //       borderRadius: BorderRadius.circular(10),
            //       shape: BoxShape.rectangle,
            //     ),
            //   ),
            // )
          ],
        ),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: Padding(
      //   padding: const EdgeInsets.only(left: 20.0, right: 20),
      //   child: AutoSizeText(
      //     LocaleKeys.recommendations_MSVN.tr(),
      //     textAlign: TextAlign.center,
      //     overflow: TextOverflow.clip,
      //     style: GlobalStyles.normalStyle.copyWith(
      //       fontSize: normalSize,
      //       color: ColorConstants().yellow2MBKE,
      //     ),
      //   ),
      // ),
    );
  }
}
