import 'package:dailymoo/src/presentation/shared/base.dart';

class GlobalNavController extends BaseController {
  int _selectedIndex = 0;
  int get selectedIndex => _selectedIndex;

  int _ind = 0;
  int get ind => _ind;

  updateInd(int value) {
    _ind = value;
    notifyListeners();
  }

  onTabSelected(int value) {
    _selectedIndex = value;
    notifyListeners();
  }
}
