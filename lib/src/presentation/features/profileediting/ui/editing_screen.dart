import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/infrastructure/models/customer_profile.dart';
import 'package:dailymoo/src/presentation/features/profileediting/controller/profileedit.dart';
import 'package:dailymoo/src/presentation/shared/globalnav/ui/globalnav.dart';

import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// import 'package:rounded_loading_button/rounded_loading_button.dart';
import 'package:velocity_x/velocity_x.dart';

class EditingScreen extends StatefulWidget {
  final Profile customerProfile;

  const EditingScreen({Key? key, required this.customerProfile})
      : super(key: key);

  @override
  _EditingScreenState createState() => _EditingScreenState();
}

class _EditingScreenState extends State<EditingScreen> {
  String name = "";
  String email = "";
  String pic = "";
  DateTime dob = new DateTime(0);
  // File _image;
  DateTime selectedDate = DateTime.now();
  bool isImage = false;
  DateFormat dateFormat = new DateFormat('dd MMM yyyy');
  DateFormat sendFormat = new DateFormat('yyyy-MM-dd');
  // RoundedLoadingButtonController _buttonController =
  //     new RoundedLoadingButtonController();
  TextEditingController nameController = new TextEditingController();
  TextEditingController emailController = new TextEditingController();
  TextEditingController dobController = new TextEditingController();
  // CustomerProfile _profile;
  final formKey = GlobalKey<FormState>();

  bool turnonEditing = false;

  @override
  void initState() {
    super.initState();
    selectedDate = DateTime.parse((widget.customerProfile.dob!.length == 10)
        ? (widget.customerProfile.dob)!
        : DateTime.now().toString());
    dob = selectedDate;
    isImage = false;
    nameController.text = widget.customerProfile.name ?? "";
    emailController.text = widget.customerProfile.email ?? "";
    DateTime dateTime;
    if (widget.customerProfile.dob != null) {
      dateTime = selectedDate;
      dobController.text = dateFormat.format(dateTime);
    }
  }

  @override
  void dispose() {
    if (mounted) {
      nameController.dispose();
      emailController.dispose();
      dobController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // if (width > 600) {
    //   ScreenUtil.init(context, allowFontScaling: true);
    // } else {
    //   ScreenUtil.init(context,
    //       width: 480, height: 1040, allowFontScaling: true);
    // }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _upperRow(context),
                ClipRRect(
                  borderRadius: BorderRadius.all(
                    Radius.circular(
                      100,
                    ),
                  ),
                  child: Container(
                    height: context.screenWidth / 3,
                    width: context.screenWidth / 3,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        end: Alignment.bottomRight,
                        begin: Alignment.topLeft,
                        // stops: [0.1, 0.5, 0.7, 0.9],
                        colors: [
                          AppColor.primaryColor,
                          AppColor.testColor,
                        ],
                      ),
                    ),
                    child: SvgPicture.asset(
                      "assets/svg/others/user.svg",
                      height: context.screenWidth / 8,
                      width: context.screenWidth / 8,
                    ),
                  ),
                ),
                _emailPasswordWidget(context),
                20.heightBox,
                _submitButton(),
                20.heightBox,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _entryField(
    String title,
    TextEditingController textEditingController, {
    Function(String)? onChanged,
    IconData? icons,
    Function? onTap,
    String? Function(String?)? validator,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 30,
      ),
      child: TextFormField(
        onTap: () => onTap,
        onChanged: onChanged,
        validator: validator,
        controller: textEditingController,
        decoration: InputDecoration(
          prefixIcon: Icon(icons),
          labelText: title,
          labelStyle: TextStyle(
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  checkValidator() {
    if (widget.customerProfile.name == nameController.text &&
        widget.customerProfile.email == emailController.text &&
        (widget.customerProfile.dob ?? " ") == dobController.text) {
      return false;
    } else {
      if (formKey.currentState!.validate()) {
        return true;
      } else {
        return false;
      }
    }
  }

  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  // Widget _submitButton() {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 60),
  //     child:
  //     RoundedLoadingButton(
  //       height: 60,
  //       controller: _buttonController,
  //       onPressed: () {
  //         if (checkValidator()) {
  //           sendEditResponse();
  //         } else {
  //           setState(() {
  //             _buttonController.reset();
  //           });
  //         }
  //       },
  //       child: Center(
  //         child: Text(
  //           "Update profile",
  //           style: TextStyle(fontSize: 20, color: Colors.white),
  //         ),
  //       ),
  //       color: AppColor.primaryColor,
  //     ),
  //   );
  // }
  Widget _submitButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 60),
      child: ValueListenableBuilder<bool>(
        valueListenable: _isLoading,
        builder: (context, isLoading, _) {
          return SizedBox(
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                disabledBackgroundColor: AppColor.primaryColor,
                disabledForegroundColor: Colors.white,
              ),
              onPressed: isLoading
                  ? null
                  : () {
                      if (checkValidator()) {
                        _isLoading.value = true;
                        sendEditResponse().then((_) {
                          _isLoading.value = false;
                        });
                      } else {
                        setState(() {
                          _isLoading.value = false;
                        });
                      }
                    },
              child: Center(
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
                        "Update profile",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _upperRow(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        // vertical: 20,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // IconButton(
              //   icon: Icon(
              //     Icons.arrow_back_ios,
              //     color: AppColor.darkText,
              //   ),
              //   onPressed: () => Navigator.pop(context),
              // ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageHeader(
                    shouldPop: true,
                    subHeader: 'edit',
                    header: 'Profile',
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dobReferal() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Padding(
        padding: EdgeInsets.only(
            // right: 15,
            ),
        child: TextField(
          showCursor: false,
          readOnly: true,
          controller: dobController,
          onTap: () => _selectDate(context),
          decoration: InputDecoration(
              labelText: "Date of birth",
              // suffixIcon: Icon(
              //   Icons.calendar_month,
              //   color: AppColor.primaryColor,
              // ),
              prefixIcon: Icon(
                Icons.calendar_month,
                // color: AppColor.primaryColor,
              )),
        ),
      ),
    );
  }

  Widget _emailPasswordWidget(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          _entryField(
            "Name",
            nameController,
            onChanged: (value) {
              this.name = value;
            },
            icons: Icons.person,
            validator: validateName,
          ),
          _entryField(
            "Email",
            emailController,
            onChanged: (value) {
              this.email = value;
            },
            icons: Icons.email,
            validator: validateEmail,
          ),
          _dobReferal(),
        ],
      ),
    );
  }

  String? validateEmail(String? value) {
    RegExp regex = RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
    if (value == null || value.isEmpty || !regex.hasMatch(value)) {
      return 'Enter a valid email';
    } else {
      return null;
    }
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

  sendEditResponse() async {
    var result = await ProfileEditController().editProfile(
      name: nameController.text,
      email: emailController.text,
      dob: sendFormat.format(selectedDate),
    );
    if (result) {
      // _buttonController.reset();
      Get.offAll(() => GlobalNavBar(index: 3));
    } else {
      setState(() {
        // _buttonController.error();
      });
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          // _buttonController.reset();
        });
      });
    }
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
    // setState(() {
    //   if (_profile.profile.dob == null)
    //     dobController.text = dateFormat.format(_profile.profile?.dob);
    // });
    final DateTime now = DateTime.now();
    final DateTime lastAllowedDate = DateTime(now.year - 3, now.month, now.day);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now().subtract(Duration(days: 365 * 120)),
      lastDate: lastAllowedDate,
      fieldLabelText: 'Date of Birth',
      fieldHintText: 'Month/Date/Year',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Choose Date', // Can be used as title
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
            Container(
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        selectedDate =
                            DateTime.parse(widget.customerProfile.dob!);
                        DateTime dateTime =
                            DateTime.parse(widget.customerProfile.dob!);
                        dobController.text = dateFormat.format(dateTime);
                      });
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: EdgeInsets.all(
                        20,
                      ),
                      child: Text(
                        "Reset",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: EdgeInsets.all(
                        20,
                      ),
                      child: Text(
                        "Okay",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: MediaQuery.of(context).copyWith().size.height / 3,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                onDateTimeChanged: (picked) {
                  if (picked != selectedDate)
                    setState(() {
                      selectedDate = picked;
                      dob = selectedDate;
                      dobController.text = dateFormat.format(selectedDate);
                    });
                },
                initialDateTime: selectedDate,
                maximumDate: DateTime.now(),
                minimumYear: 1950,
                maximumYear: DateTime.now().year,
              ),
            ),
          ],
        );
      },
    );
  }
}
