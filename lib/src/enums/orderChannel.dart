import 'package:msvn/main.dart';
String getOrderChannel(String sourceID) {
    switch (sourceID) {
      case "T":
        return LocaleKeys.ChanelType_T.tr();
      case "B":
        return LocaleKeys.ChanelType_B.tr();
      case "H":
        return LocaleKeys.ChanelType_H.tr();

      case "I":
        return LocaleKeys.ChanelType_I.tr();
      case "K":
        return LocaleKeys.ChanelType_K.tr();
      case "M":
        return LocaleKeys.ChanelType_M.tr();
      case "N":
        return LocaleKeys.ChanelType_N.tr();
      case "P":
        return LocaleKeys.ChanelType_P.tr();
      case "S":
        return LocaleKeys.ChanelType_S.tr();
      case "W":
       return LocaleKeys.ChanelType_W.tr();
      default: return LocaleKeys.ChanelType_T.tr();
    }
  }
