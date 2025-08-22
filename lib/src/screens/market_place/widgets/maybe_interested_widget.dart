import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/item_stock_model.dart';
import 'package:msvn/src/screens/market/widgets/list_stock_snapshot.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_controller.dart';
import 'package:shared/socket_stockboard/bloc/socket_stockboard_public.dart';
import 'package:shared/socket_stockboard/model/stockboard_model.dart';

class MaybeInterestedWidget extends StatefulWidget {
  @override
  State<MaybeInterestedWidget> createState() => _MaybeInterestedWidgetState();
}

class _MaybeInterestedWidgetState extends State<MaybeInterestedWidget> {
  late SocketStockboardBloc socketStockboardBloc;

  @override
  void initState() {
    super.initState();
    socketStockboardBloc = SocketStockboardController().socketStockboardBloc;
  }

  @override
  Widget build(BuildContext context) {
    var width = GetSize().getWidth(context);
    var height = GetSize().getHeight(context);
    var heightStockSnapshotComponent = height * 0.2 * 0.5;
    var backgroundColor = const Color(0xFF1A1A1A);
    return Container(
      margin: EdgeInsets.only(top: 24),
      height: 470,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 16,
              ),
              Text(
               LocaleKeys.your_investment_portfolio.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Expanded(
              child: Container(
                  width: width,
                  color: backgroundColor,
                  child:
                      BlocBuilder<SocketStockboardBloc, SocketStockboardState>(
                    bloc: socketStockboardBloc,
                    builder: (context, state) {
                      if (state.stockBoardData != null) {
                        List<Stocks> stocks =
                            state.stockBoardData!.stocks ?? [];
                        List<ItemStockViewModel> model =
                            ItemStockViewModel.toListFormDataModel(
                                stocks: stocks,
                                mappingNameStock:
                                    state.listMappingStockName ?? {});
                        return ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return ItemStockSnapshotWidget(
                                // dùng chung widget ở bên ngoài market tab.
                                heightComponent: heightStockSnapshotComponent,
                                width: width,
                                model: model[index],
                              );
                            });
                      }
                      return Container();
                    },
                  )))
        ],
      ),
    );
  }
}
