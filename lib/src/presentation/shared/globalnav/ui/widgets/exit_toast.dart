import 'package:fluttertoast/fluttertoast.dart';

DateTime currentBackPressTime = DateTime(DateTime.now().year);
const String exit_warning = "Press back again to close the app";

Future<bool> onWillPop() {
  DateTime now = DateTime.now();
  if (now.difference(currentBackPressTime) > Duration(seconds: 2)) {
    currentBackPressTime = now;
    Fluttertoast.showToast(
      msg: exit_warning,
    );
    return Future.value(false);
  }
  return Future.value(true);
}
