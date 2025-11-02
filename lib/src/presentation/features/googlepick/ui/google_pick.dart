import 'package:app_settings/app_settings.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/presentation/features/addressform/ui/addaddress_modal.dart';
import 'package:dailymoo/src/presentation/features/googlepick/controller/googlepick.dart';
// import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:provider/provider.dart';

enum LABEL { HOME, WORK, OTHERS }

class GooglePick extends StatefulWidget {
  final double lat;
  final double lng;

  const GooglePick({Key? key, required this.lat, required this.lng})
      : super(key: key);
  @override
  _GooglePickState createState() => _GooglePickState();
}

class _GooglePickState extends State<GooglePick> {
  Map<String, dynamic> cityMap = {};
  List dropdownList = [];
  List<String> cities = [];
  var currLocation;

  PermissionStatus? _permissionGranted;
  List<String> cityName = [];
  List<String> chosenAreas = [];
  List<String> chosenSubAreas = [];
  String cityHint = "Select City";
  String areaHint = "Select Area";
  String subareaHint = "Select SubArea";
  Map<String, List<String>> areaNames = {};
  Map<String, List<String>> subareaNames = {};

  final formKey = GlobalKey<FormState>();
  TextEditingController addressTextEditingController =
      new TextEditingController();
  TextEditingController landmarkTextEditingController =
      new TextEditingController();

  String label = "Home";
  List<String> labelList = ["Home", "Work", "Other"];

  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("MapView");
    Future.delayed(Duration.zero, () {
      context.read<GooglePickController>().initValue();
      context.read<GooglePickController>().getLocation(
            context: context,
            showEnableAdvice: showLocationEnablingAdvice,
            showPermissionAdvice: showLocationPermissionAdvice,
            lat: widget.lat,
            lng: widget.lng,
          );
    });
  }

  Future<void> showLocationPermissionAdvice(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Turn On the Location Service in DailyMoo ",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
          ),
        ),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Image.asset(
                "assets/icons/ioslocation.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "1. Select Location",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
                textAlign: TextAlign.left,
              ),
            ),
            ListTile(
              leading: Image.asset(
                "assets/icons/iostick.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "2. Tap Always or While Using ",
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                ),
                onPressed: openLocationSettings,
                child: Text(
                  "GO  TO SETTINGS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  var controller = context.read<GooglePickController>();
                  if (widget.lat != 0 || widget.lng != 0) {
                    // controller.setInit(LatLng(widget.lat, widget.lng));
                  } else {
                    // controller
                    //     .setInit(LatLng(20.351141085002883, 85.8254376937588));
                  }
                  Navigator.pop(context);
                },
                child: Text(
                  "No, THANKS",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> showLocationEnablingAdvice(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Turn On the Location Service for your iPhone",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
          ),
        ),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Image.asset(
                "assets/icons/iossetting.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "1. Open the Settings App",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
                textAlign: TextAlign.left,
              ),
            ),
            ListTile(
              leading: Image.asset(
                "assets/icons/iosprivacy.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "2. Select Privacy",
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),
            ),
            ListTile(
              leading: Image.asset(
                "assets/icons/ioslocation.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "3. Select Location Services",
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),
            ),
            ListTile(
              leading: Image.asset(
                "assets/icons/iosturnoffon.png",
                height: 40,
                width: 40,
              ),
              title: Text(
                "4. Turn on Location Services",
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: openLocationSettings,
            child: Text(
              "Ok",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 20,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              var controller = context.read<GooglePickController>();
              // CleverTapPlugin.recordEvent(
              //     "Location Permission Denied", {"reason": "Denied by user"});
              if (widget.lat != 0 || widget.lng != 0) {
                // controller.setInit(LatLng(widget.lat, widget.lng));
              } else {
                // controller
                //     .setInit(LatLng(20.351141085002883, 85.8254376937588));
              }
              Navigator.pop(context);
            },
            child: Text(
              "No, THANKS",
              style: TextStyle(
                color: AppColor.darkText,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  openLocationSettings() async {
    await AppSettings.openAppSettings(type: AppSettingsType.location);
    Navigator.pop(context);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<GooglePickController>(
          builder: (context, controller, child) {
            return Scaffold(
              body: Text('hi'),
            );
          },
        ),
      ),
    );
  }

  Widget _select( result) {
    int len = result.addressComponents!.length;
    //result.addressComponents!.forEach((element) {});
    String sub = (len >= 6)
        ? result.addressComponents![len - 6].longName.trim()
        : (len >= 5)
            ? result.addressComponents![len - 5].longName.trim()
            : (len >= 4)
                ? result.addressComponents![len - 4].longName.trim()
                : (len >= 3)
                    ? result.addressComponents![len - 3].longName.trim()
                    : (len >= 2)
                        ? result.addressComponents![len - 2].longName.trim()
                        : result.addressComponents![len - 1].longName.trim();
    String area = (len >= 5)
        ? result.addressComponents![len - 5].longName.trim()
        : (len >= 4)
            ? result.addressComponents![len - 4].longName.trim()
            : (len >= 3)
                ? result.addressComponents![len - 3].longName.trim()
                : (len >= 2)
                    ? result.addressComponents![len - 2].longName.trim()
                    : result.addressComponents![len - 1].longName.trim();
    return Padding(
      padding: EdgeInsets.all(
        10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 10,
            ),
            child: Text(
              "Confirm delivery location",
              style: TextStyle(
                  fontSize: 18,
                  color: AppColor.darkText,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            color: Colors.grey.shade400,
            height: 1,
            width: double.infinity,
          ),
          Text(
            "Your location",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.location_on,
                color: AppColor.primaryColor,
                size: 30,
              ),
              Text(
                "$sub, $area",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          Container(
            color: Colors.grey.shade400,
            height: 1,
            width: double.infinity,
          ),
          Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    context: context,
                    builder: (BuildContext _context) {
                      int len = result.addressComponents!.length;
                      return AddressFormScreen(
                        len: len,
                        // result: result,
                        area: area,
                        sub: sub,
                      );
                    },
                  ).then((value) {
                    if (value != null) {
                      Navigator.pop(context, "Added");
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60),
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      color: AppColor.primaryColor,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Enter complete address",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
