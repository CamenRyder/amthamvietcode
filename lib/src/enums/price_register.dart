enum StockAlertsType{ STOCK, MARKET}

String getTextStockAlertsType(StockAlertsType code) {
  switch(code) {
    case StockAlertsType.STOCK:
      return "Cảnh báo chứng khoán";
    case StockAlertsType.MARKET:
      return "Cảnh báo chỉ số";
    default:
      return "-";
  }
}

enum PriceType{ HIGHPRICE, LOWPRICE}

String getTextPriceType(PriceType code) {
  switch(code) {
    case PriceType.HIGHPRICE:
      return "Giá mua cao nhất";
    case PriceType.LOWPRICE:
      return "Giá mua thấp nhất";
    default:
      return "-";
  }
}

enum VolumeType{ BIG, SMALL}

String getTextVolumeType(VolumeType code) {
  switch(code) {
    case VolumeType.BIG:
      return "Lớn hơn từ";
    case VolumeType.SMALL:
      return "Nhỏ nhất từ";
    default:
      return "-";
  }
}

enum MarketIndexType{VN30, HNX, UPCOM, HNX30, VN}

String getTextIndexType(MarketIndexType code) {
  switch(code) {
    case MarketIndexType.VN30:
      return "VN30Index";
    case MarketIndexType.HNX:
      return "HNXIndex";
    case MarketIndexType.UPCOM:
      return "UPCOMIndex";
    case MarketIndexType.HNX30:
      return "HNX30Index";
    case MarketIndexType.VN:
      return "VNIndex";
    default:
      return "-";
  }
}

enum MarketPriceIndexType{ HIGHVOLUME, LOWVOLUME}

String getTextPriceIndexType(MarketPriceIndexType code) {
  switch(code) {
    case MarketPriceIndexType.HIGHVOLUME:
      return "Khối lượng khớp";
    case MarketPriceIndexType.LOWVOLUME:
      return "Khối lượng đã khớp";
    default:
      return "-";
  }
}

enum MarketVolumeIndexType{ BIG, SMALL}

String getTextVolumeIndexType(MarketVolumeIndexType code) {
  switch(code) {
    case MarketVolumeIndexType.BIG:
      return "Lớn hơn";
    case MarketVolumeIndexType.SMALL:
      return "Nhỏ hơn";
    default:
      return "-";
  }
}

String getCodeIndexType(MarketIndexType code) {
  switch(code) {
    case MarketIndexType.VN30:
      return "V";
    case MarketIndexType.HNX:
      return "N";
    case MarketIndexType.UPCOM:
      return "U";
    case MarketIndexType.HNX30:
      return "H";
    case MarketIndexType.VN:
      return "O";
    default:
      return "";
  }
}
