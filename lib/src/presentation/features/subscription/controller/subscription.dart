import 'dart:convert';

import 'package:dailymoo/src/core/humanize.dart' as humanize;
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/infrastructure/repositories/product.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';
import 'package:http/http.dart' as HttpResponse;
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class SubscriptionController extends BaseController {
  final SharedPreferencesService _preferencesService =
      getIt<SharedPreferencesService>();

  List<String> _frequency = [
    "Everyday",
    "Someday",
    "One Day",
    "Alternate Days",
    "On Interval"
  ];
  List<String> get frequency => _frequency;

  String _selectedChoice = "Everyday";
  String get selectedChoice => _selectedChoice;

  String _selectedFreq = "Everyday";
  String get selectedFreq => _selectedFreq;

  List<int> _resetWeekQuantity = List.filled(7, 0);

  List<int> _weekQuantity = List.filled(7, 0);
  List<int> get weekQuantity => _weekQuantity;

  List<bool> _isWeekDaySelected = List.filled(7, false);
  List<bool> get isWeekDaySelected => _isWeekDaySelected;

  List<String> _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
  List<String> get weekDays => _weekDays;

  String _cutoffFormat = "";
  String get cutoffFormat => _cutoffFormat;

  String _cuttoff = "";
  String get cuttoff => _cuttoff;

  DateTime _currDate = new DateTime.now();
  DateTime get currDate => _currDate;

  DateTime _endDate = new DateTime(0);
  DateTime get endDate => _endDate;

  DateTime _startDate = new DateTime.now();
  DateTime get startDate => _startDate;

  DateTime _maxDate = new DateTime.now().add(Duration(days: 90));
  DateTime get maxDate => _maxDate;

  int _chipIndex = 0;

  bool _dateSelected = false;
  bool get dateSelected => _dateSelected;

  Map<String, String> _freqDaysParam = {};

  String _intervalDay = "nth";
  String get intervalDay => _intervalDay;

  int _finalQ = 1;
  int get finalQ => _finalQ;

  int _index = -1;
  int get index => _index;

  bool _showQuantityError = false;
  bool get showQuantityError => _showQuantityError;

  List<Map<String, String>> _finalMap = [];
  List<Map<String, String>> get finalMap => _finalMap;

  Map<String, dynamic> _queryParams = {};
  Map<String, dynamic> get queryParams => _queryParams;

  bool _isBundle = false;
  bool get isBundle => _isBundle;

  String _maxQty = '100';
  String get maxQty => _maxQty;

  setEndDate(DateTime date) {
    _endDate = date;
    notifyListeners();
  }

  Future<Product?> getProductFromId({required String pid}) async {
    try {
      var _response = await ProductImplementation().getLocalProducts();
      late Product? product;
      _response.fold((error) => showToast(error.message), (products) {
        product = products.products?.firstWhere((element) => element.id == pid);
      });
      return product;
    } catch (e) {
      print(e);
      showToast('Something went wrong');
    }
    return null;
  }

  onFrequencySelected(String value) {
    _selectedChoice = value;
    _weekQuantity = _resetWeekQuantity;
    _chipIndex = _frequency.indexOf(value);
    if (_chipIndex == 4) _dateSelected = false;
    _selectedFreq =
        _freqDaysParam[value] == null ? "Everyday" : _freqDaysParam[value]!;
    if (value == "One Day") {
      _endDate = DateTime(0);
    }
    notifyListeners();
  }

  Future<String> getCutoffTimeForRegion(String region) async {
    try {
      HttpResponse.Response response =
          await HttpResponse.get(Uri.parse(ApiService.GET_REGIONS));
      if (response.statusCode == 200) {
        List<dynamic> regionList = json.decode(response.body);
        var regionData = regionList.firstWhere(
          (r) => r['region'] == region,
          orElse: () => {'cutoff': ''},
        );
        return regionData['cutoff'] ?? '';
      }
      return '';
    } catch (e) {
      print('Error getting cutoff time: $e');
      return '';
    }
  }

  setInitialValues(Product product) async {
    initializeDateFormatting();
    Intl.systemLocale = 'en_En';
    _freqDaysParam = {
      "Everyday": "Everyday",
      "Someday": "Customize",
      "One day": "One-Time",
      "Alternate Days": "On-Interval(Every 2nd day)",
      "On Interval": "On-Interval(Every $_intervalDay day)"
    };
    _selectedChoice = "Everyday";
    _selectedFreq = "Everyday";
    _resetWeekQuantity = List.filled(7, 0);
    _weekQuantity = List.filled(7, 0);
    _isWeekDaySelected = List.filled(7, false);
    _weekDays = ["S", "M", "T", "W", "T", "F", "S"];
    _cutoffFormat = "";
    _isBundle = product.isBundle;
    _maxQty = product.maxQty;

    _currDate = new DateTime.now();
    _endDate = new DateTime(0);
    _maxDate = new DateTime.now().add(Duration(days: 90));
    _chipIndex = 0;
    _dateSelected = false;
    _intervalDay = "nth";
    _finalQ = 1;
    _index = -1;
    _showQuantityError = false;
    _finalMap = [];
    _queryParams = {};
    //  _cuttoff = (await _preferencesService.getString(SpConstants.CUTOFF,
    //     defaultValue: "17:00"))!;
    String _region =
        await _preferencesService.getString(SpConstants.ADDRESS) ?? '';
    _cuttoff = await getCutoffTimeForRegion(_region);

    DateFormat format = DateFormat("HH:mm");
    DateFormat cformat = DateFormat("hh:mm a");
    DateTime one = format.parse(format.format(_currDate));
    DateTime two = format.parse(_cuttoff);
    _cutoffFormat = cformat.format(two);
    if (two.difference(one).isNegative) {
      _startDate = _currDate.add(Duration(days: 2));
    } else {
      _startDate = _currDate.add(Duration(days: 1));
    }
    _currDate = _startDate;
    notifyListeners();
  }

  bool checkZeroQuantity() {
    if (arrayContainsOtherThanZero(_weekQuantity) && _chipIndex == 1) {
      return true;
    } else if (_finalQ > 0 && _chipIndex != 1) {
      return true;
    }
    return false;
  }

  bool arrayContainsOtherThanZero(List<int> list) {
    for (int i = 0; i < list.length; i++) {
      if (list[i] != 0) {
        return true;
      }
    }
    return false;
  }

  onRemovePressed() {
    if (_finalQ >= 1) {
      _finalQ--;
      if (_index != -1) {
        _weekQuantity[_index] = _finalQ;
      }
    } else {
      _finalQ = 0;
    }
    if (!checkZeroQuantity()) {
      _showQuantityError = !checkZeroQuantity();
    }
    notifyListeners();
  }

  onAddPressed() {
    //_finalQ++;
    //if (_index != -1) {
    //_weekQuantity[_index] = _finalQ;
    //}
    //var check = checkZeroQuantity();
    //if (check) {
    //_showQuantityError = !check;
    //}
    //notifyListeners();
    if (_isBundle) {
      if (_finalQ < int.parse(_maxQty))
        _finalQ++;
      else
        showToast('You can order upto $_maxQty of this product.');
    } else {
      _finalQ++;
    }
    if (_index != -1) {
      _weekQuantity[_index] = _finalQ;
    }
    var check = checkZeroQuantity();
    if (check) {
      _showQuantityError = !check;
    }
    notifyListeners();
  }

  onKeyButton2Pressed(int index) {
    _index = index;
    _isWeekDaySelected[index] = !_isWeekDaySelected[index];
    if (_isWeekDaySelected[index]) {
      _weekQuantity[index] = 1;
      _finalQ = 1;
    } else {
      weekQuantity[index] = 0;
      _index = -1;
    }

    // if (_weekQuantity.any((e) => e == 1)) {
    //   _index = 1;
    // } else {
    //   _index = -1;
    // }
    notifyListeners();
  }

  // setState(() {
  //                     isWeekDaySelected[index] = !isWeekDaySelected[index];
  //                     if (isWeekDaySelected[index]) {
  //                       weekQuantity[index] = 1;
  //                       _finalQ = 1;
  //                     }
  //                     if (!isWeekDaySelected[index]) {
  //                       weekQuantity[index] = 0;
  //                       index = -1;
  //                     }
  //                     this.index = index;
  //                   });

  onIntervalPressed(String val) {
    if (val != "nth") {
      _intervalDay = humanize.ordinal(int.parse(val[0]));
      _freqDaysParam[_selectedChoice] = "On-Interval(Every $_intervalDay day)";
      _selectedFreq = _freqDaysParam[_selectedChoice]!;
      _dateSelected = true;
    } else {
      _intervalDay = "nth";
    }

    notifyListeners();
  }

  Future<void> beforeDatePicker() async {
    var startDate = DateTime.now();

    DateFormat format = DateFormat("HH:mm");
    DateTime one = format.parse(format.format(startDate));
    DateTime two = format.parse(cuttoff);
    if (two.difference(one).isNegative) {
      startDate = startDate.add(Duration(days: 2));
    } else {
      startDate = startDate.add(Duration(days: 1));
    }
  }

  Future<void> afterDatePicked(DateTime? picked, bool isStart) async {
    try {
      if (picked != null) {
        // picked=DateTime(picked.year,picked.month,picked.day);
        if (isStart) {
          if (_endDate.year != 0) {
            if (picked.isAfter(_endDate)) {
              _startDate = picked;
              _endDate = _startDate.add(Duration(days: 1));
            } else {
              _startDate = picked;
              _endDate = _startDate.add(Duration(days: 1));
            }
          } else {
            _startDate = picked;
          }
        } else {
          if (picked.isBefore(_startDate)) {
            _endDate = picked;
            _startDate = _endDate.subtract(Duration(days: 1));
          } else {
            _endDate = picked;
          }
        }
      }
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }

  Future<bool> onPayPressed(Product product) async {
    //bool _result = false;
    //String? _accessToken = await _preferencesService
    //.getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
    //try {
    //DateFormat queryFormatter = DateFormat('yyyy-MM-dd');
    //if (intervalDay.isNotEmpty) {
    //_dateSelected = true;
    //}
    //if (_intervalDay == "nth" && _selectedChoice == "On Interval") {
    //_result = false;
    //showToast("Please select interval");
    //} else {
    //if ((_selectedFreq.contains("On-Interval"))
    //? !(_selectedFreq.contains("2nd"))
    //? _dateSelected
    //: true
    //: true) {
    //_finalMap = [
    //{"sun": _weekQuantity[0].toString()},
    //{"mon": _weekQuantity[1].toString()},
    //{"tue": _weekQuantity[2].toString()},
    //{"wed": _weekQuantity[3].toString()},
    //{"thu": _weekQuantity[4].toString()},
    //{"fri": _weekQuantity[5].toString()},
    //{"sat": _weekQuantity[6].toString()}
    //];
    //_queryParams = {
    //'access_token': '$_accessToken',
    //'adid': '',
    //'pid': '${product.id}',
    //'quantity': '${(_selectedFreq == "Customize") ? 0 : _finalQ}',
    //'frequency':
    //(_selectedChoice == "One Day") ? "One-Time" : '$_selectedFreq',
    //'days': (selectedFreq == "Customize") ? _finalMap : [],
    //'type': (_selectedChoice == "One Day") ? 'OT' : 'Sub',
    //'startdate': '${queryFormatter.format(_startDate)}',
    //'stopdate':
    //(_endDate.year != 0) ? '${queryFormatter.format(_endDate)}' : ''
    //};
    //if (checkZeroQuantity()) {
    //DateFormat format = DateFormat("HH:mm");
    //DateFormat cformat = DateFormat("hh:mm a");
    //DateTime one = format.parse(format.format(_currDate));
    //DateTime two = format.parse(cuttoff);
    //_cutoffFormat = cformat.format(two);
    //if (two.difference(one).isNegative) {
    //_result = true;
    //} else {
    //_result = false;
    //}
    //} else {
    //showToast("The Quantity should aleast be 1.");
    //_showQuantityError = true;
    //_result = false;
    //}
    //}
    //}
    //notifyListeners();
    //} catch (e) {
    //print(e);
    //}
    //return _result;
    bool _result = false;
    String? _accessToken = await _preferencesService
        .getString(SpConstants.ACCESS_TOKEN, defaultValue: "");
    try {
      DateFormat queryFormatter = DateFormat('yyyy-MM-dd');
      if (product.isBundle) {
        _queryParams = {
          'access_token': '$_accessToken',
          'adid': '',
          'pid': product.id,
          'category_id': product.categoryId,
          'quantity': '$_finalQ',
          'frequency': 'One-Time',
          'days': [],
          'type': 'OT',
          'startdate': '${queryFormatter.format(_startDate)}',
          'stopdate': '',
        };
        if (checkZeroQuantity()) {
          DateFormat format = DateFormat("HH:mm");
          DateFormat cformat = DateFormat("hh:mm a");
          DateTime one = format.parse(format.format(_currDate));
          DateTime two = format.parse(cuttoff);
          _cutoffFormat = cformat.format(two);
          if (two.difference(one).isNegative) {
            _result = true;
          } else {
            _result = false;
          }
        }
      } else {
        if (intervalDay.isNotEmpty) {
          _dateSelected = true;
        }
        if (_intervalDay == "nth" && _selectedChoice == "On Interval") {
          _result = false;
          showToast("Please select interval");
        } else {
          if ((_selectedFreq.contains("On-Interval"))
              ? !(_selectedFreq.contains("2nd"))
                  ? _dateSelected
                  : true
              : true) {
            _finalMap = [
              {"sun": _weekQuantity[0].toString()},
              {"mon": _weekQuantity[1].toString()},
              {"tue": _weekQuantity[2].toString()},
              {"wed": _weekQuantity[3].toString()},
              {"thu": _weekQuantity[4].toString()},
              {"fri": _weekQuantity[5].toString()},
              {"sat": _weekQuantity[6].toString()}
            ];
            _queryParams = {
              'access_token': '$_accessToken',
              'adid': '',
              'pid': '${product.id}',
              'category_id': product.categoryId,
              'quantity': '${(_selectedFreq == "Customize") ? 0 : _finalQ}',
              'frequency': (_selectedChoice == "One Day")
                  ? "One-Time"
                  : '$_selectedFreq',
              'days': (selectedFreq == "Customize") ? _finalMap : [],
              'type': (_selectedChoice == "One Day") ? 'OT' : 'Sub',
              'startdate': '${queryFormatter.format(_startDate)}',
              'stopdate': (_endDate.year != 0)
                  ? '${queryFormatter.format(_endDate)}'
                  : ''
            };
            if (checkZeroQuantity()) {
              DateFormat format = DateFormat("HH:mm");
              DateFormat cformat = DateFormat("hh:mm a");
              DateTime one = format.parse(format.format(_currDate));
              DateTime two = format.parse(cuttoff);
              _cutoffFormat = cformat.format(two);
              if (two.difference(one).isNegative) {
                _result = true;
              } else {
                _result = false;
              }
            } else {
              showToast("Please set the quantity to at least 1.");
              _showQuantityError = true;
              _result = false;
            }
          }
        }
      }
      notifyListeners();
    } catch (e) {
      print(e);
    }
    return _result;
  }
}
