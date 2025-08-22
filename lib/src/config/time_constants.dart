DateTime convertTime(String dateTime) {
  String year = dateTime[0] + dateTime[1] + dateTime[2] + dateTime[3];
  String month = dateTime[4] + dateTime[5];
  String date = dateTime[6] + dateTime[7];
  String hours = dateTime[9] + dateTime[10];
  String minute = dateTime[11] + dateTime[12];
  String second = dateTime[13] + dateTime[14];
  return DateTime(int.parse(year), int.parse(month), int.parse(date),
      int.parse(hours), int.parse(minute), int.parse(second));
}

String convertTimeString(String dateTime) {
  try {
    print("convertTimeString: " + dateTime);
    if (dateTime == "") {
      return "-";
    }
    String year = dateTime[0] + dateTime[1] + dateTime[2] + dateTime[3];
    String month = dateTime[4] + dateTime[5];
    String day = dateTime[6] + dateTime[7];
    String hours = dateTime[9] + dateTime[10];
    String minute = dateTime[11] + dateTime[12];
    String second = dateTime[13] + dateTime[14];
    return "$day/$month/$year $hours:$minute:$second";
  } catch (e) {
    return "-";
  }
}

String convertDateString(String dateTime) {
  try {
    print("convertTimeString: " + dateTime);
    if (dateTime == "") {
      return "-";
    }
    String year = dateTime[0] + dateTime[1] + dateTime[2] + dateTime[3];
    String month = dateTime[4] + dateTime[5];
    String day = dateTime[6] + dateTime[7];
    // String hours = dateTime[9] + dateTime[10];
    // String minute = dateTime[11] + dateTime[12];
    // String second = dateTime[13] + dateTime[14];
    return "$day.$month.$year";
  } catch (e) {
    return "-";
  }
}
