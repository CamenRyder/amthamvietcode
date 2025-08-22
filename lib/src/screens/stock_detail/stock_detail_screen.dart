import 'package:flutter/material.dart'; 
import 'package:shared/modules/priceboard/models/priceboard_models_public.dart';
import 'package:msvn/main.dart'; 

class StockDetail extends StatelessWidget {
  final String itemId;
  const StockDetail({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StockDetailsBloc()..load(itemId),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: StockDetailView(),
      ),
    );
  }
}

class StockDetailView extends StatelessWidget {
  const StockDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<StockDetailsBloc>().state;
    return Scaffold(
      body: _child(state, context),
    );
  }

  Widget _child(StockDetailsState state, BuildContext context) {
    if (state is StockDetailsLoaded ||
        state is StockDetailsLoading && state.item != null) {
      return ElevatedButton(
        onPressed: () {
          PriceboardItemModel item = state is StockDetailsLoaded
              ? state.item
              : (state as StockDetailsLoading).item!;
          context
              .read<StockDetailsBloc>()
              .toggleFavorite(item.stockSymbol ?? "");
        },
        child: const Text('Change name to Hien'),
      );
    }
    if (state is StockDetailsError) {
      return Text(state.message);
    }
    return const Center(child: CircularProgressIndicator());
  }
}

class StockDetailScreenArguments {
  final String id;

  StockDetailScreenArguments(this.id);
}
