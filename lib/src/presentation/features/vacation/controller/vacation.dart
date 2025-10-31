import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/repositories/vacation.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class VacationController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  DateTime _startDate = DateTime(0);
  DateTime get startDate => _startDate;

  DateTime _currDate = DateTime.now();
  DateTime get currDate => _currDate;

  DateTime _endDate = DateTime(0);
  DateTime get endDate => _endDate;

  DateTime _vacationfrom = DateTime(0);
  DateTime get vacationfrom => _vacationfrom;

  DateTime _vacationto = DateTime(0);
  DateTime get vacationto => _vacationto;

  String _cuttoff = "";
  String get cuttoff => _cuttoff;

  int _dayJump = 1;
  int get dayJump => _dayJump;

  initValue() {
    _startDate = DateTime(0);

    _currDate = DateTime.now();

    _endDate = DateTime(0);

    _vacationfrom = DateTime(0);

    _vacationto = DateTime(0);

    _cuttoff = "";
    _dayJump = 1;

    notifyListeners();
  }

  setStartDate(DateTime date) {
    _startDate = date;
    notifyListeners();
  }

  setEndDate(DateTime date) {
    _endDate = date;
    notifyListeners();
  }

  setVacationDates(String? vFrom, String? vTo) {
    if (vFrom == null) {
      _vacationfrom = DateTime(0);
    } else if (vFrom.isEmpty) {
      _vacationfrom = DateTime(0);
    } else {
      _vacationfrom = DateTime.tryParse(vFrom)!;
    }

    if (vTo == null) {
      _vacationto = DateTime(0);
    } else if (vTo.isEmpty) {
      _vacationto = DateTime(0);
    } else {
      _vacationto = DateTime.tryParse(vTo)!;
    }
    notifyListeners();
  }

  Future<void> checkVacation() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      if (_startDate.year == 0 && _endDate.year == 0) {
        _startDate = _vacationfrom;
        _endDate = _vacationto;
        if (_startDate.year == 0 && _endDate.year == 0) {
          print('updated dayJump ${_dayJump}');
          // DateFormat format = DateFormat("HH:mm");
          // _cuttoff = '19:50';
          // DateTime one = format.parse(format.format(_currDate));
          // DateTime two = format.parse(cuttoff);
          // if (two.difference(one).isNegative) {
          //   _startDate = _currDate.add(Duration(days: 2));
          // } else {
          //   _startDate = _currDate.add(Duration(days: 1));
          // }
          _startDate = _currDate.add(Duration(days: _dayJump));
          print('NewStartDate $_startDate');
          _endDate = _startDate.add(Duration(days: 1));
          print('NewStartDate $_endDate');
        }
      }
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }

  Future<bool> deleteVacation() async {
    bool _result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      var response = await VacationImplementation().deleteVacation();
      response.fold(
        (error) => showToast(error.message),
        (status) => _result = status,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

  Future<bool> addVacation(
      {required String startDate, required String endDate}) async {
    bool _result = false;
    try {
      setAppState(AppState.Busy);
      showLoading();
      var response = await VacationImplementation()
          .addVacation(startDate: startDate, endDate: endDate);
      response.fold(
        (error) => showToast(error.message),
        (status) => _result = status,
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
    return _result;
  }

  Future<void> checkVacationDate() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      print('error starting');
      var response = await VacationImplementation().setVacationDate();
      print('response $response');
      response.fold(
        (error) => showToast(error.message),
        (data) {
          _dayJump = data['response']['day_jump'];
        },
      );
      checkVacation();
      notifyListeners();
      setAppState(AppState.Idle);
      closeLoading();
      print('updated dayJump ${_dayJump}');
    } catch (e, stacktrace) {
      print('api error');
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
