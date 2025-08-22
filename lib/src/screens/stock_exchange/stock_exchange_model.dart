class StockExchange {
  final String name;
  final String denominations;
  final String reductionPrice;
  final String reductionRate;
  final num openPrice;
  final num highPrice;
  final num lowPrice;
  final num val;
  final num ptVal;
  final num fBuy;
  final num vol;
  final num ptVol;
  final num fSell;
  final num advance;
  final num nochange;
  final num decline;
  final num ce;
  final num fl;

  StockExchange({
    required this.name,
    required this.denominations,
    required this.reductionPrice,
    required this.reductionRate,
    required this.openPrice,
    required this.fBuy,
    required this.fSell,
    required this.highPrice,
    required this.lowPrice,
    required this.ptVal,
    required this.ptVol,
    required this.val,
    required this.vol,
    required this.advance,
    required this.nochange,
    required this.decline,required this.ce,required this.fl
  });
}
