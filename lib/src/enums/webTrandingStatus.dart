import 'package:easy_localization/easy_localization.dart';
import 'package:msvn/translations/locate_keys.g.dart';

enum MARKET_STATUS {
  PRE_OPEN // The ATO session (P)
  ,
  ATO_AUCTION // 5 phút cuối phiên ATO, cấm hủy sửa
  ,
  OPEN // The continous session (O)
  ,
  CLOSE // The put-through session (C)
  ,
  UNVAILABLE,
  CLOSE_PT // The closed session (K)
  ,
  INIT_APP,
  READY // The ready session (S)
  ,
  WAITING // Session uses when GW can not connect core (linkOPS) (W)
  ,
  NIGHT // The night order session (N)
  ,
  BREAKING // The breaking-time session (B)
  ,
  PRE_CLOSE // Phiên ATC, hủy/sửa
  // 5 phút cuối phiên ATC, cám hủy/sửa
  ,
  ATC_AUCTION // trang thai khong cho phep sua/huy lenh
  //NOT_EDIT_CANCEL = "L", // trang thai khong cho phep sua/huy lenh -- MBKE
  ,
  AFTERCLOSE // Nhan lenh giao dich sau gio
  ,
  TRADE_BY_TRADE //Nhận lệnh giao dịch Trade By Trade
  ,
  BEGIN_GET_NEW_DAY_INFO // Bắt đầu nhận thông tin ngày mới
  ,
  BEGIN_GET_MATCHED_DATA //G: Bắt đầu nhận thông tin match data
  ,
  NONE
}

MARKET_STATUS getMarketStatus(String webTradingStatus) {
  switch (webTradingStatus) {
    case "P":
      return MARKET_STATUS.PRE_OPEN;
    case "Q":
      return MARKET_STATUS.ATO_AUCTION;
    case "O":
      return MARKET_STATUS.OPEN;
    case "C":
      return MARKET_STATUS.CLOSE;
    case " ":
      return MARKET_STATUS.UNVAILABLE;
    case "K":
      return MARKET_STATUS.CLOSE_PT;
    case "I":
      return MARKET_STATUS.INIT_APP;
    case "S":
      return MARKET_STATUS.READY;
    case "W":
      return MARKET_STATUS.WAITING;
    case "N":
      return MARKET_STATUS.NIGHT;
    case "B":
      return MARKET_STATUS.BREAKING;
    case "A":
      return MARKET_STATUS.PRE_CLOSE;
    case "L":
      return MARKET_STATUS.ATC_AUCTION;
    case "E":
      return MARKET_STATUS.AFTERCLOSE;
    case "T":
      return MARKET_STATUS.TRADE_BY_TRADE;
    case "J":
      return MARKET_STATUS.BEGIN_GET_NEW_DAY_INFO;
    case "G":
      return MARKET_STATUS.BEGIN_GET_MATCHED_DATA;

    default:
      return MARKET_STATUS.NONE;
  }
}

String getWebTradingStatus(String webTradingStatus) {
  switch (webTradingStatus) {
    case "P":
      return LocaleKeys.tradingStatus_Open.tr();
    case "Q":
      return LocaleKeys.tradingStatus_Open.tr();
    case "O":
      return LocaleKeys.tradingStatus_Open.tr();
    case "C":
      return LocaleKeys.tradingStatus_PutThrough.tr();
    case " ":
      return LocaleKeys.tradingStatus_Open.tr();
    case "K":
      return LocaleKeys.tradingStatus_PutThrough.tr();
    case "I":
      return LocaleKeys.tradingStatus_Open.tr();
    case "S":
      return LocaleKeys.tradingStatus_Ready.tr();
    case "W":
      return LocaleKeys.tradingStatus_Open.tr();
    case "N":
      return LocaleKeys.tradingStatus_Night.tr();
    case "B":
      return LocaleKeys.tradingStatus_BreakingTime_Enable.tr();
    case "A":
      return LocaleKeys.tradingStatus_Open.tr();
    case "L":
      return LocaleKeys.tradingStatus_Open.tr();
    case "E":
      return LocaleKeys.tradingStatus_Open.tr();
    case "T":
      return LocaleKeys.tradingStatus_Open.tr();
    case "J":
      return LocaleKeys.tradingStatus_Open.tr();
    case "G":
      return LocaleKeys.tradingStatus_Open.tr();

    default:
      return "";
  }
}
