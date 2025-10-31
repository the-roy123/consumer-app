import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_events.dart';
import 'package:dailymoo/src/core/appeventhandler.dart';
import 'package:dailymoo/src/core/services/shared_preferences_service.dart';
import 'package:dailymoo/src/infrastructure/models/addresscheck_mode.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/src/infrastructure/repositories/profile.dart';
import 'package:dailymoo/core/di/injection.dart';
import 'package:dailymoo/src/presentation/features/help/ui/help_support.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dailymoo/src/presentation/shared/web_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart' as intl;
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:velocity_x/velocity_x.dart';

class RegisterScreen extends StatefulWidget {
  final String path;
  final args;
  final String? refname;
  final String? refcode;

  const RegisterScreen({
    Key? key,
    required this.path,
    required this.args,
    required this.refname,
    required this.refcode,
  }) : super(key: key);
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String refname = "";
  String refcode = "";
  String referral = "";
  String name = "";
  String email = "";
  DateTime dob = DateTime(0);
  DateTime selectedDate = DateTime(0);
  final formKey = GlobalKey<FormState>();
  TextEditingController referalController = new TextEditingController();
  TextEditingController dobController = new TextEditingController();

  TextEditingController nameController = new TextEditingController();
  TextEditingController emailController = new TextEditingController();
  intl.DateFormat dateFormat = new intl.DateFormat('dd-MM-yy');
  intl.DateFormat sendFormat = new intl.DateFormat('yyyy-MM-dd');
  // RoundedLoadingButtonController _buttonController =
  //     new RoundedLoadingButtonController();
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    //CleverTapPlugin.recordScreenView("Register Screen");
    refcode = widget.refcode == null ? '' : widget.refcode!;
    refname = widget.refname == null ? '' : widget.refname!;
    if (refcode.isNotEmpty && refcode.isNotEmpty) {
      referral = refcode;
      referalController.text = referral;
      new Future.delayed(const Duration(seconds: 1))
          .then((_) => _buildSnackBar());
    }
  }

  _buildSnackBar() {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.fixed,
        backgroundColor: AppColor.primaryColor,
        showCloseIcon: true,
        closeIconColor: Colors.white,
        content: Text(
          "You've been referred by $refname! 🎉 Welcome!",
          style: TextStyle(
              fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        // action: SnackBarAction(
        //   textColor: Colors.deepOrange,
        //   label: "Remove Referral",
        //   onPressed: () {
        //     setState(() {
        //       refcode = "";
        //       referalController.text = "";
        //       referral = "";
        //       refname = "";
        //     });
        //   },
        // ),
        duration: Duration(days: 365),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    return Scaffold(
      key: _scaffoldKey,
      // resizeToAvoidBottomInset: false,
      body: Container(
        // color: Colors.white,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Flexible(
                    child: Image.asset(
                      'assets/intro/register.png',
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // SizedBox(height: 20),
                  // Spacer(),
                  // Text(
                  //   "Register",
                  //   style: TextStyle(
                  //     color: DARK_TEXT,
                  //     fontSize: 20,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                  SizedBox(height: 20),
                  _emailPasswordWidget(context),
                  // SizedBox(
                  //   height: 20,
                  // ),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'By Proceeding, you agree to Milk Mantra\'s ',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Privacy Policy',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => CustomWebView(
                                    url: "https://terms.dailymoo.in/privacy",
                                    loading: "privacy",
                                  ),
                                ),
                              );
                            },
                        ),
                        TextSpan(
                          text: ' and ',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: Colors.black54,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        TextSpan(
                          text: ' Terms of Services',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => CustomWebView(
                                    url: "https://terms.dailymoo.in/terms",
                                    loading: "terms",
                                  ),
                                ),
                              );
                            },
                        ),
                      ],
                    ),
                  ),
                  _submitButton(),
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: 'Having any problem?',
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text: ' Contact Customer Care',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                showHelp();
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<Widget?> showHelp() {
    return showModalBottomSheet(
      isScrollControlled: true,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.only(
      //     topLeft: Radius.circular(
      //       10,
      //     ),
      //     topRight: Radius.circular(
      //       10,
      //     ),
      //   ),
      // ),
      context: context,
      builder: (BuildContext _context) {
        return _helpModal();
      },
    );
  }

  Widget _helpModal() {
    DateTime currentTime = DateTime.now();
    print(currentTime.hour);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: Alignment.center,
            child: Text(
              "Need Help?",
              textDirection: TextDirection.ltr,
              style: TextStyle(
                color: AppColor.darkText,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          currentTime.hour > 9 && currentTime.hour < 19
              ? ElevatedButton(
                  onPressed: () {
                    _launchUrl();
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
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        "Call Us",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox(),
          SizedBox(
            height: 20,
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HelpSupportScreen(
                    username: "",
                    email: "",
                    cno: "",
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 60),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: AppColor.primaryColor,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.chat,
                  color: AppColor.darkText,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  currentTime.hour > 9 && currentTime.hour < 19
                      ? "Chat"
                      : "Report",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          TextButton(
            onPressed: () {
              _launchEmail();
            },
            style: TextButton.styleFrom(
              minimumSize: Size(double.infinity, 60),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: AppColor.primaryColor,
                  width: 1,
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.email,
                  color: AppColor.darkText,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "Write to us",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _launchEmail() async {
    Uri _emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support.dailymoo@milkmantra.com',
      // queryParameters: {'subject': 'Example Subject & Symbols are allowed!'},
    );
    if (await canLaunch(_emailLaunchUri.toString())) {
      await launch(_emailLaunchUri.toString());
    } else {
      throw 'Could not launch $_emailLaunchUri';
    }
  }
AddressConfigModel? _addressConfig;
  _launchUrl() async {
       final addressResult = await ProfileImplementation().checkAddress();
    final SharedPreferencesService _preferencesService =
        getIt<SharedPreferencesService>();
        String? _ccnumber;
          addressResult.fold(
      (error) async {
        _ccnumber = await _preferencesService.getString(
          SpConstants.CC_NUMBER,
          defaultValue: "+917894409550"
        );
      },
      (config) {
        _addressConfig = config;
        _ccnumber = config.response?.customerNumber =
            "+91${config.response?.customerNumber}";
            print('new no ${_ccnumber}');
      }
    );
    // String? _ccnumber = await _preferencesService
    //     .getString(SpConstants.CC_NUMBER, defaultValue: "+917894409550");
    String url = "tel:$_ccnumber";
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget _submitButton() {
    return Column(
      children: [
        // (refname.isNotEmpty && refname != null)
        //     ? Text(
        //         "$refname has referred you.",
        //         style: TextStyle(
        //           fontSize: 14,
        //           color: DARK_TEXT,
        //         ),
        //       )
        //     : SizedBox(),
        // (refname.isNotEmpty && refname != null)
        //     ? SizedBox(
        //         height: 15,
        //       )
        //     : SizedBox(),

        // old code
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: 30,
        //     vertical: 10,
        //   ),
        //   child: RoundedLoadingButton(
        //     height: 60,
        //     width: 250,
        //     controller: _buttonController,
        //     onPressed: () async {
        //       if (formKey.currentState!.validate()) {
        //         _buttonController.start();
        //         await AuthImplementation()
        //             .register(
        //           sendFormat.format(
        //               selectedDate.year != 0 ? selectedDate : DateTime.now()),
        //           (refcode != "" && refcode.isNotEmpty)
        //               ? refcode
        //               : referalController.text,
        //           nameController.text,
        //           emailController.text,
        //           _buttonController,
        //           path: widget.path,
        //           args: widget.args,
        //         )
        //             .then((value) {
        //           value.fold((error) => debugPrint(error.message), (r) {
        //             if (r) {
        //               AppEventHandler.sendEvent(
        //                 eventName: AppEvents.REGISTER_SUCCESS,
        //                 eventValue: {
        //                   "refcode": refcode.isEmptyOrNull
        //                       ? refcode
        //                       : referalController.text,
        //                   "name": nameController.text,
        //                   "email": emailController.text,
        //                 },
        //               );
        //               Get.to(
        //                 () => AppNavigator(
        //                   url: widget.path,
        //                   args: widget.args,
        //                 ),
        //               );
        //             }
        //           });
        //         });
        //       } else {
        //         _buttonController.reset();
        //         ScaffoldMessenger.of(context).showSnackBar(
        //           SnackBar(
        //             // behavior: SnackBarBehavior.floating,
        //             backgroundColor: Colors.red,
        //             duration: Duration(seconds: 1),
        //             content: Text(
        //               'Please fill in the required field',
        //               style: TextStyle(color: Colors.white),
        //             ),
        //           ),
        //         );
        //       }
        //     },
        //     child: Text(
        //       "REGISTER",
        //       style: TextStyle(
        //         fontSize: 18,
        //         color: Colors.white,
        //       ),
        //     ),
        //     color: AppColor.primaryColor,
        //   ),
        // ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 10,
          ),
          child: ValueListenableBuilder<bool>(
            valueListenable: _isLoading,
            builder: (context, isLoading, _) {
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  minimumSize: Size(250, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  disabledBackgroundColor: AppColor.primaryColor,
                  disabledForegroundColor: Colors.white,
                ),
                onPressed: isLoading
                    ? null
                    : () async {
                        if (formKey.currentState!.validate()) {
                          _isLoading.value = true;
                          try {
                            await AuthImplementation()
                                .register(
                              sendFormat.format(selectedDate.year != 0
                                  ? selectedDate
                                  : DateTime.now()),
                              (refcode != "" && refcode.isNotEmpty)
                                  ? refcode
                                  : referalController.text,
                              nameController.text,
                              emailController.text,
                              // _buttonController,
                              path: widget.path,
                              args: widget.args,
                            )
                                .then((value) {
                              value.fold(
                                (error) => debugPrint(error.message),
                                (r) {
                                  if (r) {
                                    AppEventHandler.sendEvent(
                                      eventName: AppEvents.REGISTER_SUCCESS,
                                      eventValue: {
                                        "refcode": refcode.isEmptyOrNull
                                            ? refcode
                                            : referalController.text,
                                        "name": nameController.text,
                                        "email": emailController.text,
                                      },
                                    );
                                    Get.to(
                                      () => AppNavigator(
                                        url: widget.path,
                                        args: widget.args,
                                      ),
                                    );
                                  }
                                },
                              );
                            });
                          } finally {
                            _isLoading.value = false;
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.red,
                              duration: Duration(seconds: 1),
                              content: Text(
                                'Please fill in the required field',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        }
                      },
                child: isLoading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        "REGISTER",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _emailPasswordWidget(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 8.0,
              offset: Offset(0, 4),
            )
          ]),
      child: Form(
        key: formKey,
        child: Column(
          children: <Widget>[
            _entryField(
              "Name \*",
              nameController,
              onChanged: (value) {
                this.name = value;
              },
              icons: Icons.person,
              validator: validateName,
            ),
            _border(),
            _entryField(
              "Email \*",
              emailController,
              onChanged: (value) {
                this.email = value;
              },
              icons: Icons.email,
              validator: validateEmail,
            ),
            _border(),
            _entryField(
              "Date of birth",
              dobController,
              onChanged: (value) {
                this.dob = DateTime.tryParse(value)!;
              },
              icons: Icons.calendar_month,
              readOnly: true,
              onTap: () {
                return _selectDate(context);
              },
            ),
            _border(),
            _entryField("Referral Code (if any)", referalController,
                onChanged: (value) {
              this.refcode = value;
            }, icons: Icons.people, readOnly: refcode.isNotEmptyAndNotNull),
            // _border(),
            SizedBox(
              height: 6,
            )
            // _dobReferal()
          ],
        ),
      ),
    );
  }

  Widget _border() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
      ),
      height: 1,
      width: context.screenWidth / 1.2,
      color: Colors.grey.shade300,
    );
  }

  _selectDate(BuildContext context) async {
    final ThemeData theme = Theme.of(context);

    switch (theme.platform) {
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return buildMaterialDatePicker(context);
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return buildCupertinoDatePicker(context);
    }
  }

  /// This builds material date picker in Android
  buildMaterialDatePicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.year == 0 ? DateTime.now() : selectedDate,
      firstDate: DateTime.now().subtract(Duration(days: 365 * 120)),
      lastDate: DateTime.now(),
      fieldLabelText: 'Date of birth',
      fieldHintText: 'Month/Date/Year',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Select Date', // Can be used as title
      cancelText: 'Cancel',
      confirmText: 'Okay',
    );
    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
        dob = selectedDate;
        dobController.text = dateFormat.format(selectedDate);
      });
  }

  /// This builds cupertion date picker in iOS
  buildCupertinoDatePicker(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColor.backgroudColor,
      context: context,
      builder: (BuildContext builder) {
        return ListView(
          shrinkWrap: true,
          children: [
            InkWell(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  "Okay",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            Container(
              height: MediaQuery.of(context).copyWith().size.height / 3,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                onDateTimeChanged: (picked) {
                  if (picked != selectedDate)
                    setState(
                      () {
                        selectedDate = picked;
                        dob = selectedDate;
                        dobController.text = dateFormat.format(selectedDate);
                      },
                    );
                },
                initialDateTime:
                    selectedDate.year == 0 ? DateTime.now() : selectedDate,
                minimumYear:
                    DateTime.now().subtract(Duration(days: 365 * 120)).year,
                maximumYear: DateTime.now().year,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _entryField(
    String title,
    TextEditingController textEditingController, {
    Function(String)? onChanged,
    IconData? icons,
    Function()? onTap,
    String? Function(String?)? validator,
    IconData? sufIcon,
    bool readOnly = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6),
      margin: EdgeInsets.symmetric(
        horizontal: 10,
      ),
      child: TextFormField(
        onTap: onTap,
        onChanged: onChanged,
        validator: validator,
        controller: textEditingController,
        readOnly: readOnly,
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          prefixIcon: Icon(
            icons,
            // color: AppColor.primaryColor,
          ),
          // labelText: title.split(' ').first,
          hintText: title,
          hintStyle: TextStyle(
            fontSize: 15,
            // color: AppColor.primaryColor,
          ),
          border: InputBorder.none,
          // border: OutlineInputBorder(
          //   borderRadius: BorderRadius.all(
          //     Radius.circular(
          //       30,
          //     ),
          //   ),
          //   borderSide: BorderSide(
          //     color: Colors.greenAccent,
          //     width: 5,
          //   ),
          // ),
          suffixIcon: IconButton(
            icon: Icon(sufIcon),
            color: AppColor.primaryColor,
            onPressed: () => _selectDate(context),
          ),
        ),
      ),
    );
  }

  String? validateEmail(String? value) {
    Pattern pattern = r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
    RegExp regex = new RegExp(pattern.toString());
    if (!regex.hasMatch(value!) || value.isEmptyOrNull)
      return 'Enter a valid email';
    else
      return null;
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    } else if (value.length < 3 || value.length > 20) {
      return 'Name must be between 3 and 20 characters';
    } else if (!RegExp(r"^[a-zA-Z ]+$").hasMatch(value)) {
      return 'Name should only contain letters and spaces';
    }
    return null;
  }
}
