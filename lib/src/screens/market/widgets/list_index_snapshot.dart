import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_bloc.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_state.dart';
import 'package:shared/modules/snapshot_index/model/snapshot_index_model.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

class SnapshotIndexList extends StatefulWidget {
  const SnapshotIndexList({super.key, required this.snapshotIndexBloc});

  final SnapshotIndexBloc snapshotIndexBloc;

  @override
  State<SnapshotIndexList> createState() => _SnapshotIndexListState();
}

class _SnapshotIndexListState extends State<SnapshotIndexList> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A1A1A),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            SizedBox(
              width: 9,
            ),
            AutoSizeText(LocaleKeys.market.tr(),
                maxFontSize: 20,
                minFontSize: 18,
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.bold, color: Colors.white)),
            Expanded(
              child: SizedBox(),
            ),
            Icon(
              Icons.arrow_right_outlined,
              color: Colors.white,
              size: 24,
            ),
            SizedBox(
              width: 9,
            ),
          ]),
          const SizedBox(height: 3),
          SizedBox(
              height: GetSize().getHeight(context) / 5,
              child: BlocBuilder<SnapshotIndexBloc, SnapshotIndexState>(
                bloc: widget.snapshotIndexBloc,
                builder: (context, state) {
                  if (state.isError == true) {
                    return Container(
                      height: 200,
                      width: 100,
                      color: Colors.red,
                    );
                  }
                  if (state.isLoading == true) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  SnapshotIndexModel data =
                      state.snapshotIndex ?? SnapshotIndexModel();
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: data.indexes?.length ?? 0,
                    itemBuilder: (context, index) {
                      return MarketCard(data: data, index: index);
                    },
                  );
                },
              )),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class MarketCard extends StatelessWidget {
  final SnapshotIndexModel data;
  final int index;

  Color colorPrimaryIndex = Colors.orange;
  Color colorAxisCrossAt = Colors.orange;

  MarketCard({super.key, required this.data, required this.index});
  final List<Color> colors = [Colors.red, Colors.orange, Colors.green];

  @override
  Widget build(BuildContext context) {
    var dataViewModel = dataSnapshotIndexHandler(data, index);
    var width = GetSize().getWidth(context) / 3.8;
    var heightChart = GetSize().getHeight(context) / 25;
    return Container(
      width: width,
      margin: const EdgeInsets.only(right: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 3),
            child: AutoSizeText(dataViewModel['title'],
                maxFontSize: 13,
                minFontSize: 11,
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                    color: ColorConstants().white1MBKE)),
          ),
          AutoSizeText(dataViewModel['currentIndex'],
              maxFontSize: 20,
              minFontSize: 14,
              style: GlobalStyles.normalStyle.copyWith(
                fontWeight: FontWeight.bold,
                color: colorPrimaryIndex,
              )),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  dataViewModel['isIndexMinus']
                      ? Icons.arrow_drop_down
                      : Icons.arrow_drop_up,
                  color: colorPrimaryIndex,
                  size: 14),
              AutoSizeText(dataViewModel['indexChange'],
                  maxFontSize: 12,
                  minFontSize: 10,
                  style: GlobalStyles.normalStyle.copyWith(
                      fontWeight: FontWeight.normal, color: colorPrimaryIndex)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: colorPrimaryIndex,
              borderRadius: BorderRadius.circular(6),
            ),
            child: AutoSizeText(dataViewModel['percentChange'],
                maxFontSize: 12,
                minFontSize: 10,
                style: GlobalStyles.normalStyle.copyWith(
                    fontWeight: FontWeight.w300, color: Colors.white)),
          ),
          SizedBox(
            height: 5,
          ),
          SizedBox(
              width: width - 5,
              height: heightChart,
              child: SfSparkLineChart(
                axisCrossesAt: dataViewModel['axisChartCrossAt'],
                axisLineWidth: 1,
                axisLineColor: Colors.white54,
                axisLineDashArray: [
                  2,
                ],
                color: dataViewModel['colorAxisCrossAt'],
                marker: SparkChartMarker(
                    displayMode: SparkChartMarkerDisplayMode.none),
                labelDisplayMode: SparkChartLabelDisplayMode.none,
                data: dataViewModel['itemChart'],
              )),
          const SizedBox(height: 9),
        ],
      ),
    );
  }

  // Sort data chart by index || do not repair this list
  //  [ "VNINDEX",   "VN30", "HNXUpcomIndex", "HNXIndex", "HNX30",],
  List<int> dataChartHandler(int indexName, SnapshotIndexModel data) {
    List<int> defaultDataChart = <int>[
      10850,
      10850,
      10850,
    ];
    List<int> tempDataChart = [];
    if (indexName == 0) {
      tempDataChart = data.charts?.vNINDEX?.o ?? defaultDataChart;
    } else if (indexName == 1) {
      tempDataChart = data.charts?.vN30?.o ?? defaultDataChart;
    } else if (indexName == 2) {
      tempDataChart = data.charts?.hNXUpcomIndex?.o ?? defaultDataChart;
    } else if (indexName == 3) {
      tempDataChart = data.charts?.hNXIndex?.o ?? defaultDataChart;
    } else if (indexName == 4) {
      tempDataChart = data.charts?.hNX30?.o ?? defaultDataChart;
    }
    return tempDataChart.isEmpty ? defaultDataChart : tempDataChart;
  }

  // handler data view model
  dataSnapshotIndexHandler(SnapshotIndexModel data, int index) {
    String title = ""; // tên mã cổ phiếu
    String currentIndex = ""; // điểm cổ phiếu hiện tại
    String indexChange = ""; // giá trị thay đổi
    String percentChange = ""; // phần trăm thay đổi
    title = data.indexes?[index].s ?? '';
    currentIndex =
        ItemStockViewModel.formatCurrencyHandler(data.indexes?[index].p ?? 0);
    indexChange =
        ItemStockViewModel.formatCurrencyHandler(data.indexes?[index].l ?? 0);
    percentChange = "+${data.indexes?[index].e ?? 0}%";
    if (data.indexes![index].e! < 0.0) {
      colorPrimaryIndex = colors[0];
      percentChange = "${data.indexes?[index].e ?? 0}%";
      colorAxisCrossAt = colors[0];
    } else if (data.indexes![index].e! > 0.0) {
      colorPrimaryIndex = colors[2];
      colorAxisCrossAt = colors[2];
    } else {
      colorPrimaryIndex = colors[1];
      colorAxisCrossAt = const Color(
          0xFF1A1A1A); // will be replace by background night/dark mode
    }

    List<int> itemChart = dataChartHandler(index, data);
    double defaultAxisCrossAt = 10750; // default axiss cross chart
    double chartAxisCross =
        (double.tryParse("${data.indexes?[index].r}") ?? defaultAxisCrossAt);
    chartAxisCross = chartAxisCross == 0.0 || itemChart.length < 4
        ? defaultAxisCrossAt
        : chartAxisCross;

    return {
      "title": title,
      "currentIndex": currentIndex,
      "indexChange": indexChange,
      "percentChange": percentChange,
      "isIndexMinus": data.indexes![index].e! < 0.0,
      "colorAxisCrossAt": colorAxisCrossAt,
      "itemChart": itemChart,
      "axisChartCrossAt": chartAxisCross
    };
  }
}
