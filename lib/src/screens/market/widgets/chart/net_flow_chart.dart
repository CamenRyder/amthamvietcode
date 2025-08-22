import 'dart:math';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/advances_model.dart';
import 'package:msvn/src/screens/market/widgets/chart/spiline_chart.dart';
import 'package:msvn/src/screens/market/widgets/list_button.dart';

class NetFlowChart extends StatefulWidget {
  const NetFlowChart({super.key});

  @override
  State<NetFlowChart> createState() => _NetFlowChartState();
}

class _NetFlowChartState extends State<NetFlowChart> {
  final GlobalKey<TooltipState> tooltipkey = GlobalKey<TooltipState>();
  List<SplineAreaData>? chartData = [];
  @override
  void initState() {
    // TODO: implement initState
    chartData = getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              AutoSizeText(
                LocaleKeys.netFlow.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize),
              ),
              SizedBox(
                width: 10,
              ),
              Tooltip(
                message:
                    "Là chỉ báo đo bằng giá trị lệnh mua chủ động - giá trị lệnh bán chủ động của tất cả các mã cổ phiếu trong VN30, để từ đó xác định được dòng tiền đang mua chủ động hay bán chủ động.",
                textStyle: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().white1MBKE),
                margin: EdgeInsets.only(
                    left: 20, right: GetSize().getWidth(context) / 4),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Color.fromARGB(83, 150, 149, 149),
                      offset: Offset(2, 2),
                    )
                  ],
                  borderRadius: BorderRadius.circular(10),
                  color: ColorConstants().black6MBKE,
                ),
                key: tooltipkey,
                triggerMode: TooltipTriggerMode.manual,
                showDuration: const Duration(seconds: 1),
                child: InkWell(
                  onTap: () {
                    tooltipkey.currentState?.ensureTooltipVisible();
                  },
                  child: Icon(
                    Icons.error_outline,
                    size: 24,
                  ),
                ),
              ),
              Spacer(),
              Text("${LocaleKeys.unit.tr()}: Tỷ đồng",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey1MBKE, fontSize: smallSize)),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: ColorConstants.green1MBKED,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(
                width: 2,
              ),
              Text(
                  "${LocaleKeys.netFlow.tr()} > 0: ${LocaleKeys.positiveSignal.tr()}",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey1MBKE, fontSize: miniSize)),
              Spacer(),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: ColorConstants.red1MBKED,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(
                width: 2,
              ),
              Text(
                  "${LocaleKeys.netFlow.tr()} < 0: ${LocaleKeys.negativeSignal.tr()}",
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey1MBKE, fontSize: miniSize)),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        ListOptionButton(
          onTap: (number) {
            List<SplineAreaData> chartDatas = getData();

            setState(() {
              chartData = chartDatas;
            });
            print("chartData");
          },
          listTitle: ['T', "T-1", "T-2", "T-3", "T-4"],
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: SpilineChart(chartData: chartData),
        ),
      ],
    );
  }
}
