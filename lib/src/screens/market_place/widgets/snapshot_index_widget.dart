import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market_place/widgets/market_card_widget.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_bloc.dart';
import 'package:shared/modules/snapshot_index/bloc/snapshot_index_state.dart';
import 'package:shared/modules/snapshot_index/model/snapshot_index_model.dart';

// ignore: must_be_immutable
class SnapshotIndexWidget extends StatelessWidget {
  SnapshotIndexWidget({super.key});
  SnapshotIndexBloc snapshotIndexBloc =
      MarketTabBlocController().snapshotIndexBloc;
  @override
  Widget build(BuildContext context) {
    final heighScreen = GetSize().getHeight(context);

    return Container(
      color: const Color(0xFF1A1A1A),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _headerWidget(),
          const SizedBox(height: 12),
          SizedBox(
              height: heighScreen / 5.5,
              child: BlocBuilder<SnapshotIndexBloc, SnapshotIndexState>(
                bloc: this.snapshotIndexBloc,
                builder: (context, state) {
                  if (state.isError == true) {
                    return Container( // chỉnh sau demo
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
                      return MarketCardWidget(data: data, index: index);
                    },
                  );
                },
              )),
        ],
      ),
    );
  }

  _headerWidget() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      SizedBox(
        width: 9,
      ),
      AutoSizeText(LocaleKeys.market.tr(),
          maxFontSize: 20,
          minFontSize: 18,
          style: GlobalStyles.normalStyle
              .copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
      Expanded(
        child: SizedBox(),
      ),
      Icon(
        Icons.arrow_forward_ios_outlined,
        color: Colors.white,
        size: 18,
      ),
      SizedBox(
        width: 9,
      ),
    ]);
  }
}
