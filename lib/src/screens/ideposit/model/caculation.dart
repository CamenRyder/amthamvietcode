class Calculations {
  int? totalNetValue;
  double? rate;
  int? termDate;
  bool? autoRenew;
  bool? addToBuyingPower;
  String toDate;

  Calculations({
    this.rate = 0,
    this.totalNetValue = 0,
    this.addToBuyingPower = false,
    this.autoRenew = false,
    this.termDate = 0,
    this.toDate = "",
  });
}
