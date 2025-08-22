class StockChangeState {
  bool indexValue;
  bool change;
  bool percent;
  bool ceiling;
  bool upVolume;
  bool unchangeVolume;
  bool downVolume;
  bool floor;
  bool totalShare;
  bool totalValue;
  bool ptShare;
  bool ptValue;
  bool tradeDate;
  bool priorIndex;
  bool totalTrade;
  bool foreignBuy;
  bool foreignSell;
  bool openIndex;
  bool highValue;
  bool lowValue;
  bool sequence;
  StockChangeState({
    this.indexValue = false,
    this.change = false,
    this.percent = false,
    this.ceiling = false,
    this.upVolume = false,
    this.unchangeVolume = false,
    this.downVolume = false,
    this.floor = false,
    this.totalShare = false,
    this.totalValue = false,
    this.ptShare = false,
    this.ptValue = false,
    this.tradeDate = false,
    this.priorIndex = false,
    this.totalTrade = false,
    this.foreignBuy = false,
    this.foreignSell = false,
    this.openIndex = false,
    this.highValue = false,
    this.lowValue = false,
    this.sequence = false,
  });
}
