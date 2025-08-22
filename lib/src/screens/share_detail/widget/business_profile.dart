import 'dart:math';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/donut_chart.dart';

class BusinessProfile extends StatefulWidget {
  const BusinessProfile({super.key});

  @override
  State<BusinessProfile> createState() => _BusinessProfileState();
}

class _BusinessProfileState extends State<BusinessProfile> {
  getDonutChart() {
    dataSource = [];

    num ran1 = double.parse((Random().nextDouble() * 100).toStringAsFixed(2));
    num ran2 =
        double.parse((Random().nextDouble() * (100 - ran1)).toStringAsFixed(2));
    num ran3 = double.parse(
        (Random().nextDouble() * (100 - ran1 - ran2)).toStringAsFixed(2));
    num ran4 = double.parse((Random().nextDouble() * (100 - ran1 - ran2 - ran3))
        .toStringAsFixed(2));
    num ran5 = double.parse(
        (Random().nextDouble() * (100 - ran1 - ran2 - ran3 - ran4))
            .toStringAsFixed(2));
    num ran6 = 100 - ran1 - ran2 - ran3 - ran4 - ran5;

    dataSource.add(
      ChartSampleData(
          x: 'Cổ đông thường',
          yIndex: ran1,
          pointColor: ColorConstants().purple1),
    );
    dataSource.add(
      ChartSampleData(
          x: "Lê Thanh Duy",
          yIndex: ran2,
          pointColor: ColorConstants().blue1MBKE),
    );
    dataSource.add(
      ChartSampleData(
          x: 'Nguyễn Thanh Duy',
          yIndex: ran3,
          pointColor: ColorConstants().yellow5MBKE),
    );
    dataSource.add(
      ChartSampleData(
          x: 'CTCP Sáng Việt',
          yIndex: ran4,
          pointColor: ColorConstants().orancesMBKE),
    );
    dataSource.add(
      ChartSampleData(
          x: 'Ban lãnh đạo',
          yIndex: ran5,
          pointColor: ColorConstants().green2MBKE),
    );
    dataSource.add(
      ChartSampleData(
          x: 'Cổ đông lớn khác',
          yIndex: ran6,
          pointColor: ColorConstants().red1MBKE),
    );
  }

  getDonutChart2() {
    dataSource2 = [];

    num ran1 = double.parse((Random().nextDouble() * 100).toStringAsFixed(2));

    dataSource2.add(
      ChartSampleData(
          x: 'Trong nước',
          yIndex: ran1,
          pointColor: ColorConstants().blue1MBKE),
    );
    dataSource2.add(
      ChartSampleData(
          x: "Nước ngoài",
          yIndex: 100 - ran1,
          pointColor: ColorConstants().grey8MBKE),
    );
  }

  List<ChartSampleData> dataSource = [];
  List<ChartSampleData> dataSource2 = [];
  @override
  void initState() {
    // TODO: implement initState
    getDonutChart();
    getDonutChart2();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                "Ngân hàng",
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: normalSize,
                    color: ColorConstants.darkScaffoldBackgroundColor),
              ),
            ),
            Text(
              "Huy động ngắn hạn, trung hạn, dài hạn. Tiếp nhận vốn đầu tư và phát triển của các tổ chức tín dụng khác. Cho vay ngắn  hạn, trungg hạn, dài hạn. Chất chiết khẩu thương phiếu, trái phiến và giấy tờ có gì. Góp vốn và liên doan. Kinh doanh ngoại tễ, vàng bạc. Thực hiện các nghiệp vụ thanh toán quốc tế, huy độn vốn đầu tư nước ngoai...",
              style: GlobalStyles.normalStyle.copyWith(
                  fontWeight: FontWeight.w300,
                  fontSize: normalSize,
                  color: ColorConstants.darkScaffoldBackgroundColor),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20, top: 10),
              child: DonutChartNote(
                dataSource: dataSource,
                isChart2: false,
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[0].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[0].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[0].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[0].pointColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[1].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[1].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[1].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[1].pointColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[2].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[2].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[2].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[2].pointColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[3].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[3].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[3].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[3].pointColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[4].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[4].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[4].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[4].pointColor),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: dataSource[5].pointColor,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      dataSource[5].x,
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: ColorConstants.darkScaffoldBackgroundColor),
                    ),
                    Text(
                      " (" + dataSource[5].yIndex!.convertDoubleNumber() + ")",
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: smallSize,
                          color: dataSource[5].pointColor),
                    ),
                  ],
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "Cơ cấu trong và ngoài nước",
              style: GlobalStyles.normalStyle.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: normalSize,
                  color: ColorConstants.darkScaffoldBackgroundColor),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20, top: 10),
              child: DonutChartNote(
                dataSource: dataSource2,
                isChart2: true,
              ),
            ),
            // DonutChartTear(),
          ],
        ),
      ),
    );
  }
}
