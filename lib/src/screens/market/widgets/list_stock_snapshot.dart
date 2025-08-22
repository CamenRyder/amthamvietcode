import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:shared/modules/snapshot_stock/bloc/snapshot_stock_bloc.dart';
import 'package:shared/modules/snapshot_stock/bloc/snapshot_stock_state.dart';
import 'package:shared/socket_stockboard/model/stockboard_model.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

class ListStockSnapshot extends StatelessWidget {
  const ListStockSnapshot({super.key, required this.bloc});

  final SnapshotStockBloc bloc;

  @override
  Widget build(BuildContext context) {
    var width = GetSize().getWidth(context);
    var height = GetSize().getHeight(context);
    var heightStockSnapshotComponent = height * 0.2 * 0.55;
    var backgroundColor = const Color(0xFF1A1A1A);
    return Container(
        width: width,
        color: backgroundColor,
        child: BlocBuilder<SnapshotStockBloc, SnapshotStockState>(
          bloc: bloc,
          builder: (context, state) {
            if (state.snapshotStock != null) {
              List<Stocks> stocks = state.snapshotStock!.stocks ?? [];
              List<ItemStockViewModel> itemViewModels =
                  ItemStockViewModel.toListFormDataModel(
                      stocks: stocks,
                      mappingNameStock: state.dataNameOfStockMapping ?? {});
              return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return ItemStockSnapshotWidget(
                      heightComponent: heightStockSnapshotComponent,
                      width: width,
                      model: itemViewModels[index],
                    );
                  });
            }
            return Container();
          },
        ));
  }
}

class ItemStockSnapshotWidget extends StatefulWidget {
  const ItemStockSnapshotWidget(
      {Key? key,
      required this.heightComponent,
      required this.width,
      required this.model})
      : super(key: key);

  final double heightComponent;
  final double width;
  final ItemStockViewModel model;

  @override
  State<ItemStockSnapshotWidget> createState() =>
      _ItemStockSnapshotWidgetState();
}

class _ItemStockSnapshotWidgetState extends State<ItemStockSnapshotWidget> {
  Color _highlightColor = Colors.transparent;

  @override
  void didUpdateWidget(covariant ItemStockSnapshotWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.model.currentStockValue != oldWidget.model.currentStockValue) {
      // So sánh giá mới và cũ
      if (widget.model.currentStockValue > oldWidget.model.currentStockValue) {
        _highlightColor = Colors.green.withOpacity(0.7);
      } else if (widget.model.currentStockValue <
          oldWidget.model.currentStockValue) {
        _highlightColor = Colors.red.withOpacity(0.7);
      }

      // Trigger animation rồi reset lại
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) {
          setState(() => _highlightColor = Colors.transparent);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var colorPrimary = widget.model.getColor();
    return AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        decoration: BoxDecoration(
          color: _highlightColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Container(
                padding: EdgeInsets.symmetric(vertical: 7, horizontal: 12),
                height: widget.heightComponent,
                width: widget.width,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        // color: Colors.amber,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(120),
                              child: SvgPicture.network(
                                'https://trading.nvs.vn/stock_logos/${widget.model.codeStockName}.svg',
                                width: 40,
                                height: 40,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                  'assets/images/png/image_empty.png',
                                  width: 40,
                                  height: 40,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AutoSizeText(widget.model.codeStockName,
                                    maxFontSize: 15,
                                    minFontSize: 9,
                                    style: GlobalStyles.normalStyle.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600)),
                                SizedBox(
                                  width: widget.width / 3,
                                  child: AutoSizeText(
                                      //   LocaleKeys.yourNetWorth.tr() + " ",
                                      widget.model.nameStockName,
                                      maxFontSize: 10,
                                      minFontSize: 7,
                                      style: GlobalStyles.normalStyle.copyWith(
                                          color: Colors.grey,
                                          overflow: TextOverflow.ellipsis,
                                          fontWeight: FontWeight.w600)),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                          child: Row(
                        children: [
                          Expanded(
                              flex: 2,
                              child: Container(
                                margin: const EdgeInsets.only(right: 5),
                                padding: EdgeInsets.symmetric(
                                    vertical: 9, horizontal: 3),
                                child: SfSparkLineChart(
                                  axisCrossesAt:
                                      widget.model.axisChartCrossAt.toDouble(),
                                  axisLineWidth: 1,
                                  axisLineColor: Colors.grey,
                                  axisLineDashArray: [
                                    2,
                                  ],
                                  color: colorPrimary,
                                  marker: SparkChartMarker(
                                      displayMode:
                                          SparkChartMarkerDisplayMode.none),
                                  labelDisplayMode:
                                      SparkChartLabelDisplayMode.none,
                                  data: widget.model.chartStockData,
                                ),
                              )),
                          Expanded(
                              flex: 3,
                              child: Container(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    // Giá trị trên cùng
                                    AutoSizeText(
                                      '${ItemStockViewModel.formatCurrencyHandler(widget.model.currentStockValue)}',
                                      maxFontSize: 16,
                                      minFontSize: 12,
                                      style: GlobalStyles.normalStyle.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 3),
                                        decoration: BoxDecoration(
                                          color: colorPrimary,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            AutoSizeText(
                                              '${widget.model.percentStockValueChange}%',
                                              maxFontSize: 14,
                                              minFontSize: 10,
                                              style: GlobalStyles.normalStyle
                                                  .copyWith(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w600),
                                            ),
                                          ],
                                        )),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width: 7,
                                        ),
                                        AutoSizeText(
                                          "${ItemStockViewModel.formatCurrencyHandler(widget.model.changeStockValue)}",
                                          maxFontSize: 12,
                                          minFontSize: 8,
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                        Spacer(),
                                        AutoSizeText(
                                          ItemStockViewModel.formatNumber(
                                              widget.model.totalChangeValue),
                                          maxFontSize: 12,
                                          minFontSize: 8,
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      )),
                    ),
                  ],
                )),
            Container(
              height: 0.5,
              width: widget.width,
              color: Colors.grey,
              margin: EdgeInsets.symmetric(horizontal: 15),
            ),
          ],
        ));
  }
}
