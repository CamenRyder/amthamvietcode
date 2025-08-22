bool isNumberic(String str) {
  try {
    num.parse(str);
    return true;
  } catch (e) {
    return false;
  }
}
