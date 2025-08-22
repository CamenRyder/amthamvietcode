import 'package:easy_localization/easy_localization.dart';
import 'package:msvn/src/enums/webTrandingStatus.dart';
import 'package:msvn/translations/locate_keys.g.dart';

getTextMarketStatus(String? code, String? market) {
  var status = getMarketStatus(code!);
  switch (status) {
    case MARKET_STATUS.PRE_OPEN:
    case MARKET_STATUS.ATO_AUCTION:
      return LocaleKeys.ATO_MarketSession.tr();
    case MARKET_STATUS.OPEN:
      return LocaleKeys.Cont_MarketSession.tr();
    case MARKET_STATUS.PRE_CLOSE:
    case MARKET_STATUS.ATC_AUCTION:
      return LocaleKeys.ATC_MarketSession.tr();
    case MARKET_STATUS.CLOSE:
      if (market == "N" || market == "H") {
        return LocaleKeys.PLO_MarketSession.tr();
      }

      return LocaleKeys.putThrough_MarketSession.tr(); // Sàn không có PLO
    case MARKET_STATUS.CLOSE_PT:
    case MARKET_STATUS.READY:
    case MARKET_STATUS.TRADE_BY_TRADE:
      return LocaleKeys.marketCloseStatus.tr();
    case MARKET_STATUS.WAITING:
      return "WAITING";
    case MARKET_STATUS.NIGHT:
      return "NIGHT";
    case MARKET_STATUS.BREAKING:
      return LocaleKeys.breakingTime.tr();
    default:  
      return LocaleKeys.marketCloseStatus.tr();
  }
}
        // if code == null {
        //     return "";
        // }
        
      


      