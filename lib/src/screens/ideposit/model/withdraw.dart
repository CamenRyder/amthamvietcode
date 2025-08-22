class Withdraw {
  int interestValue;
  int totalVat;
  int totalNetValue;
  double interestRate;
  int termInDays;
  Withdraw({
    this.interestRate = 0,
    this.interestValue = 0,
    this.termInDays = 0,
    this.totalNetValue = 0,
    this.totalVat = 0,
  });
}
