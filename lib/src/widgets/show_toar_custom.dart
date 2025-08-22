import 'package:fluttertoast/fluttertoast.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/main.dart';
class ShowToarCustom {
  void showError(String error) async {
    await Fluttertoast.showToast(
        msg: error,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: ColorConstants().red1MBKE,
        textColor: ColorConstants().white1MBKE,
        fontSize: 16.0);
  }

  void showDone(String mess) async {
    await Fluttertoast.showToast(
        msg: mess,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: ColorConstants().green2MBKE,
        textColor: ColorConstants().white1MBKE,
        fontSize: 16.0);
  }
}
