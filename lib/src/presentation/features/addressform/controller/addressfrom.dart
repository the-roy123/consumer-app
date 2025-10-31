// import 'package:dailymoo/src/core/app_constants.dart';
// import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
// import 'package:dailymoo/src/presentation/shared/base.dart';
// import 'package:google_maps_place_picker/google_maps_place_picker.dart';

//

// class AddressFormController extends BaseController {
//   String _label = "Home";
//   String get label => _label;

//   LABEL _enlabel = LABEL.HOME;
//   LABEL get enlabel => _enlabel;

//   List<String> _labelList = ["Home", "Work", "Other"];
//   List<String> get labelList => _labelList;

//   int _len = 0;
//   int get len => _len;

//   PickResult? _pickResult;
//   PickResult? get pickResult => _pickResult;

//   updatePickResult(PickResult value) {
//     _pickResult = value;
//     notifyListeners();
//   }

//   updateLen(int value) {
//     _len = value;
//     notifyListeners();
//   }

//   changeValue(int value) {
//     _label = _labelList[value];
//     notifyListeners();
//   }

//   updateEnLabel(LABEL value) {
//     _enlabel = value;
//     notifyListeners();
//   }

//   Future<bool> saveAddress({
//     required String address,
//     required String landmark,
//     required String label,
//     required String latitude,
//     required String longitude,
//     required String google,
//     required String pincode,
//     required String deliverCno,
//     required String deliverTo,
//     required String region,
//     required String area,
//     required String subarea,
//     required int len,
//   }) async {
//     bool _result = false;
//     try {
//       setAppState(AppState.Busy);
//       showLoading();
//       var _response = await ProfileImplementation().saveAddress(
//         address: address,
//         landmark: landmark,
//         label: label,
//         latitude: latitude,
//         longitude: longitude,
//         google: google,
//         pincode: pincode,
//         deliverCno: deliverCno,
//         deliverTo: deliverTo,
//         region: region,
//         area: area,
//         subarea: subarea,
//         len: len,
//       );
//       _response.fold(
//         (error) => showToast(error.message),
//         (res) {
//           showToast(res.message);
//           _result = res.status;
//         },
//       );
//       setAppState(AppState.Idle);
//       closeLoading();
//     } catch (e, stacktrace) {
//       sendBugReport(error: e, stackTree: stacktrace);
//       setAppState(AppState.Idle);
//       closeLoading();
//     }
//     return _result;
//   }
// }
