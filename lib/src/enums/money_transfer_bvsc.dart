enum MoneyTransferType{BANKING, IDENTITY, ACCOUNTNO, NOTHING}

String getTextMoneyTransferType(MoneyTransferType code) {
  switch(code) {
    case MoneyTransferType.BANKING:
      return "BVB - 19001234567890";
    case MoneyTransferType.IDENTITY:
      return "CCCD - 012433122";
    case MoneyTransferType.ACCOUNTNO:
      return "Tiểu khoản 001118999";
    default:
      return "";
  }
}

MoneyTransferType getMoneyTransferID(String code) {
  switch(code) {
    case "B":
      return MoneyTransferType.BANKING;
    case "I":
      return MoneyTransferType.IDENTITY;
    case "A":
      return MoneyTransferType.ACCOUNTNO;
    default:
      return MoneyTransferType.NOTHING;
  }
}
 

