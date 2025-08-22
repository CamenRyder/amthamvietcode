class SelectedListItem {
  String name;
  String nameAbbreviations;
  String imageLogo;
  String bankCode;
  bool? isSelected;
  SelectedListItem(
      {required this.name,
      required this.nameAbbreviations,
      required this.imageLogo,
      required this.bankCode,
      this.isSelected});
}
