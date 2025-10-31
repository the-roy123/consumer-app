import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/humanize.dart' as humanize;
import 'package:dailymoo/src/core/services/api_service.dart';
import 'package:dailymoo/src/infrastructure/models/modify_subscription.dart';
import 'package:dailymoo/src/infrastructure/models/product/localproduct.dart';
import 'package:dailymoo/src/presentation/features/newcheckout/ui/new_checkout.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dough/dough.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ModifySubScreen extends StatefulWidget {
  final String pid;
  final String sid;
  final ModifySubscription subscription;
  final bool isModifying;
  final double screenRatio;
  final Product product;

  const ModifySubScreen({
    Key? key,
    required this.pid,
    required this.sid,
    required this.subscription,
    required this.isModifying,
    this.screenRatio = 0.0,
    required this.product,
  }) : super(key: key);
  @override
  _ModifySubScreenState createState() => _ModifySubScreenState();
}

class _ModifySubScreenState extends State<ModifySubScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController textEditingController = new TextEditingController();

  DateTime _startDate = DateTime(0);
  DateTime _currDate = DateTime.now();
  DateTime? _maxDate;
  DateTime _endDate = DateTime(0);
  List<DateTime> selectedDates = [];
  int _finalQ = 0;
  bool isEveryday = true;
  bool showQuantityError = false;
  String viewMode = "";
  int index = -1;
  int chipIndex = 0;
  List<bool> isWeekDaySelected = [
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
  List<int> weekQuantity = [0, 0, 0, 0, 0, 0, 0];
  List<String> weekDays = ["S", "M", "T", "W", "T", "F", "S"];

  List<Map<String, String>> finalMap = [];

  String _selectedChoice = "";
  List<String> _frequency = [
    "Everyday",
    "Someday",
    //"One day",
    "Alternate Days",
    "On Interval"
  ];
  String intervalDay = "";
  Map<String, String> _freqDaysParam = {};

  Map<String, String> _getPrefilledFreq = {};

  String selectedFreq = "";
  var screenRatio;

  DateFormat queryFormatter = DateFormat('yyyy-MM-dd');
  DateFormat formatter = DateFormat('EEE d MMM ');

  late SharedPreferences prefs;
  String at = "";
  String tat = "";
  //AddressModel _address;
  Map<String, dynamic> queryParams = {};
  String pack = "";
  late ModifySubscription _modifySubscription;
  int maxAmount = 0;
  List<int> sorted = [];
  int prefilledDay = 0;
  bool dateSelected = false;
  String adid = "";
  DateFormat yearMM = DateFormat('MMM yyyy');
  DateFormat day = DateFormat('EEEE');
  String cuttoff = "";

  @override
  void initState() {
    // Map<String, dynamic> props = {
    //   "name": widget.product.name,
    //   "pid": widget.product.id,
    //   "package": widget.product.package,
    // };
    // CleverTapPlugin.recordEvent("Product Viewed", props);
    _finalQ = 1;
    pack = widget.product.package!;
    initializeDateFormatting();
    Intl.systemLocale = 'en_En';
    getAccessToken();
    _modifySubscription = widget.subscription;
    _endDate = (_modifySubscription.stopdate == "")
        ? DateTime(0)
        : DateTime.parse(_modifySubscription.stopdate!);
    _getPrefilledFreq = {
      "Everyday": "Everyday",
      "Customize": "Someday",
      "One-Time": "One Day",
      "On-Interval(Every 2nd day)": "Alternate Days",
    };
    if (_modifySubscription.frequency!.contains("On-Interval") &&
        !_modifySubscription.frequency!.contains("2nd")) {
      _selectedChoice = "On Interval";
      chipIndex = _frequency.indexOf(_selectedChoice);
      //prefilledDay = int.parse(_modifySubscription.frequency);
      intervalDay =
          _modifySubscription.frequency!.replaceAll(new RegExp(r'[^0-9]'), '');
      intervalDay = humanize.ordinal(int.parse(intervalDay));
      //intervalDay = _modifySubscription.frequency.substring(18, 21);
    } else {
      _selectedChoice = _getPrefilledFreq[_modifySubscription.frequency]!;
    }
    selectedFreq = _selectedChoice;
    chipIndex = _frequency.indexOf(_selectedChoice);

    if (_selectedChoice == "Someday") {
      weekQuantity = [
        int.parse(_modifySubscription.sun!),
        int.parse(_modifySubscription.mon!),
        int.parse(_modifySubscription.tue!),
        int.parse(_modifySubscription.wed!),
        int.parse(_modifySubscription.thu!),
        int.parse(_modifySubscription.fri!),
        int.parse(_modifySubscription.sat!)
      ];

      // sorted = weekQuantity;
      // sorted.sort();
      // maxAmount = weekQuantity.reduce(max);
      finalMap = [
        {"sun": _modifySubscription.sun!},
        {"mon": _modifySubscription.mon!},
        {"tue": _modifySubscription.tue!},
        {"wed": _modifySubscription.wed!},
        {"thu": _modifySubscription.thu!},
        {"fri": _modifySubscription.fri!},
        {"sat": _modifySubscription.sat!}
      ];
      isWeekDaySelected = [
        (weekQuantity[0] > 0) ? true : false,
        (weekQuantity[1] > 0) ? true : false,
        (weekQuantity[2] > 0) ? true : false,
        (weekQuantity[3] > 0) ? true : false,
        (weekQuantity[4] > 0) ? true : false,
        (weekQuantity[5] > 0) ? true : false,
        (weekQuantity[6] > 0) ? true : false
      ];
    } else {
      _finalQ = int.parse(_modifySubscription.quantity!);
    }
    _currDate = DateTime.now();
    _maxDate = _currDate.add(Duration(days: 90));
    _startDate = _currDate;
    _freqDaysParam = {
      "Everyday": "Everyday",
      "Someday": "Customize",
      "One day": "One-Time",
      "Alternate Days": "On-Interval(Every 2nd day)",
      "On Interval": "On-Interval(Every $intervalDay day)"
    };
    adid = _modifySubscription.adid!;
    super.initState();
  }

  getAccessToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    at = prefs.getString('at') ?? '';
    cuttoff = prefs.getString("cutoff") ?? "17:00";
    DateFormat format = DateFormat("HH:mm");
    DateTime one = format.parse(format.format(_currDate));
    DateTime two = format.parse(cuttoff);
    if (two.difference(one).isNegative) {
      _startDate = _currDate.add(Duration(days: 2));
    } else {
      _startDate = _currDate.add(Duration(days: 1));
    }
    setState(() {});
  }

  _selectDate(BuildContext context, bool isStart) async {
    final ThemeData theme = Theme.of(context);
    switch (theme.platform) {
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
        return buildMaterialDatePicker(context, isStart);
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return buildCupertinoDatePicker(context, isStart);
    }
  }

  /// This builds material date picker in Android
  buildMaterialDatePicker(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart
          ? _startDate.year == 0
              ? DateTime.now().add(Duration(days: 1))
              : _startDate
          : _endDate.year == 0
              ? DateTime.now().add(Duration(days: 1))
              : _endDate,
      firstDate: _startDate,
      lastDate: _maxDate!,
      fieldLabelText: 'Subscription date',
      fieldHintText: 'Month/Date/Year',
      errorFormatText: 'Enter valid date',
      errorInvalidText: 'Enter date in valid range',
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      helpText: 'Select Date', // Can be used as title
      cancelText: 'Cancel',
      confirmText: 'Okay',
    );
    if (picked != null && picked != _startDate) {
      setState(() {
        (isStart) ? _startDate = picked : _endDate = picked;
      });
    }
  }

  buildCupertinoDatePicker(BuildContext context, bool isStart) {
    showModalBottomSheet(
      //isScrollControlled: true,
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
                        _endDate = DateTime(0);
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
            AspectRatio(
              aspectRatio: 1,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                onDateTimeChanged: (picked) {
                  if (picked != _startDate) {
                    setState(() {
                      (isStart) ? _startDate = picked : _endDate = picked;
                      //print(_startDate);
                    });
                  }
                },
                initialDateTime: _startDate,
                maximumYear: _startDate.year.toInt() + 1,
                minimumDate: _startDate,
              ),
            ),
          ],
        );
      },
    );
  }

  pushToCheckout() {
    String f;
    if ((selectedFreq.contains("On-Interval"))
        ? !(selectedFreq.contains("2nd"))
            ? dateSelected
            : true
        : true) {
      f = (selectedFreq == "Someday" || selectedFreq == "Customize")
          ? "Customize"
          : (selectedFreq.contains("On-Interval") ||
                  selectedFreq.contains("Alternate"))
              ? (selectedFreq.contains("2nd") ||
                      selectedFreq.contains("Alternate"))
                  ? "On-Interval(Every 2nd day)"
                  : "On-Interval(Every $intervalDay day)"
              : (intervalDay.isNotEmpty)
                  ? "On-Interval(Every $intervalDay day)"
                  : selectedFreq;
      setState(() {
        finalMap = [
          {"sun": weekQuantity[0].toString()},
          {"mon": weekQuantity[1].toString()},
          {"tue": weekQuantity[2].toString()},
          {"wed": weekQuantity[3].toString()},
          {"thu": weekQuantity[4].toString()},
          {"fri": weekQuantity[5].toString()},
          {"sat": weekQuantity[6].toString()}
        ];
        queryParams = {
          'access_token': '$at',
          'adid': '',
          'category': widget.product.category,
          'category_id': widget.product.categoryId,
          'sid': '${widget.sid}',
          'pid': '${widget.pid}',
          'quantity':
              '${(selectedFreq == "Someday" || selectedFreq == "Customize") ? 0 : _finalQ}',
          'frequency': '$f',
          'days': (selectedFreq == "Someday" || selectedFreq == "Customize")
              ? finalMap
              : [],
          'type': 'Sub',
          //'startdate': '${queryFormatter.format(_startDate)}',
          'stopdate':
              (_endDate.year != 0) ? '${queryFormatter.format(_endDate)}' : ''
        };
      });

      print(queryParams);

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => NewCheckoutScreen(
            subMap: queryParams,
            startFrom: formatter.format(_currDate),
            weekQuantity: weekQuantity,
            screenRatio: screenRatio,
            finalMap: finalMap,
            isModifying: true,
            adid: adid,
            endOn: (_endDate.year != 0) ? formatter.format(_endDate) : "",
            product: widget.product,
            cutoff: cuttoff,
          ),
        ),
      );
    }
  }

  String validateQt(String value) {
    if (value.length == 0 || value == '0') {
      return 'Enter day';
    } else
      return "";
  }

  late double width;

  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    //print(_modifySubscription?.schedule);
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/background_image.png"),
              fit: BoxFit.fill,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: _body(),
          ),
        ),
      ),
    );
  }

  Widget _body() {
    return Stack(
      children: [
        ListView(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _titleText(),
            _productTitle(widget.product),
            _choseFrequency(),
            _showWeek(),
            showQuantityError
                ? SizedBox(
                    height: 30,
                    child: Center(
                      child: Text(
                        "Please set the quantity to at least 1.",
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                          //fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  )
                : SizedBox(
                    height: 20,
                  ),
            _subscriptionPicker(context),
            SizedBox(
              height: 200,
            ),
            // LayoutBuilder(
            //   builder: (BuildContext context, BoxConstraints constraints) {
            //     //print("screenRatio");
            //     screenRatio = constraints.maxWidth / constraints.maxHeight;
            //     if (screenRatio < 0.58) {
            //       return _largePayButton();
            //     } else {
            //       return _smallPayButton();
            //     }
            //   },
            // )
          ],
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: totalCard(),
        ),
      ],
    );
  }

  Widget totalCard() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColor.primaryColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, -15),
                blurRadius: 20,
                color: Colors.grey.withOpacity(0.15),
              )
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text.rich(
                    TextSpan(
                      text: "Modification reflects from",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                      children: [
                        TextSpan(
                          text: "\n${formatter.format(_currDate)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    child: _largePayButton(),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Platform.isIOS ? SizedBox(height: 24) : SizedBox(),
      ],
    );
  }

  Widget _titleText() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 0,
        horizontal: 10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // IconButton(
          //   icon: Icon(
          //     Icons.arrow_back_ios,
          //     color: AppColor.darkText,
          //   ),
          //   onPressed: () => Navigator.pop(context),
          // ),
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Text(
          //       "modify",
          //       style: TextStyle(
          //         color: AppColor.darkText,
          //         fontSize: 18,
          //       ),
          //     ),
          //     Text(
          //       "Subscription",
          //       style: TextStyle(
          //         color: AppColor.darkText,
          //         fontWeight: FontWeight.bold,
          //         fontSize: 21,
          //       ),
          //     ),
          //   ],
          // ),
          PageHeader(
            header: 'Subscription',
            shouldPop: true,
            subHeader: 'modify',
          )
        ],
      ),
    );
  }

  Widget _productTitle(Product product) {
    return Container(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Flexible(
              flex: 2,
              child: CachedNetworkImage(
                imageUrl: "${ApiService.ASSETS_API}${product.icon}",
                placeholder: (context, url) =>
                    Image.asset("assets/icons/placeholder.png"),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(width: 10),
            Flexible(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    "${widget.product.name}",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AutoSizeText(
                          "${product.package} pack",
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                        ),
                      ),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.currency_rupee,
                              size: 18,
                              color: Colors.black54,
                            ),
                            Expanded(
                              child: AutoSizeText(
                                "${product.price}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black54,
                                  fontSize: 18,
                                ),
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _subscriptionPicker(BuildContext context) {
    _currDate = _startDate;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "End On (Optional)",
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 10,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      _selectDate(context, false);
                    },
                    child: Container(
                      width: width / 3,
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.all(
                          Radius.circular(5.0),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            AutoSizeText(
                              (_endDate.year != 0)
                                  ? "${_endDate.day} "
                                  : "Select Date",
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                // fontSize: 24,
                                fontSize: (_endDate.year != 0) ? 24 : 14,
                              ),
                              // maxFontSize: 30,
                              minFontSize: 12,
                            ),
                            AutoSizeText.rich(
                              TextSpan(
                                text: (_endDate.year != 0)
                                    ? "${yearMM.format(_endDate)}\n"
                                    : "",
                                children: [
                                  TextSpan(
                                    text: (_endDate.year != 0)
                                        ? "${day.format(_endDate)}"
                                        : " ",
                                    style: TextStyle(
                                      color: AppColor.darkText,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: AppColor.darkText,
                                fontSize: 12,
                              ),
                              minFontSize: 12,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          (_endDate.year == 0)
              ? SizedBox()
              : Container(
                  margin: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height *
                          0.03), // Adjust the top margin as needed
                  child: IconButton(
                    icon: Icon(
                      Icons.delete,
                      color: AppColor.primaryColor,
                      size: 30,
                    ),
                    onPressed: () => setState(() {
                      _endDate = DateTime(0);
                    }),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _choseFrequency() {
    List<Widget> choices = [];
    _frequency.forEach((item) {
      choices.add(Container(
        padding: EdgeInsets.all(2),
        child: ChoiceChip(
          padding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          avatar: null,
          showCheckmark: false,
          backgroundColor: Color.fromARGB(255, 216, 216, 216),
          side: BorderSide.none,
          label: Text(
            item,
            style: TextStyle(
              color:
                  (_selectedChoice == item) ? Colors.white : AppColor.darkText,
              fontSize: 14,
            ),
          ),
          selected: _selectedChoice == item,
          selectedColor: AppColor.primaryColor,
          onSelected: (selected) {
            //print(item);
            setState(() {
              _selectedChoice = item;
              chipIndex = _frequency.indexOf(item);
              selectedFreq = _freqDaysParam[item]!;
            });
            // print(_selectedChoice);
            // selectedFreq = _freqDaysParam[item];
          },
        ),
      ));
    });
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10,
          ),
          AutoSizeText(
            "Select Delivery Days",
            style: TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            textAlign: TextAlign.left,
          ),
          SizedBox(
            height: 10,
          ),
          Center(
            child: Wrap(
              spacing: 10,
              children: choices,
            ),
          ),
        ],
      ),
    );
  }

  Widget _showWeek() {
    if (_selectedChoice == _frequency[0] || _selectedChoice == _frequency[2]) {
      setState(() {
        intervalDay = "";
      });
      return _quantityPicker(context);
    } else if (_selectedChoice == _frequency[1]) {
      return _smallPicker();
    } else {
      return _onInterval();
    }
  }

  Widget _onInterval() {
    return Container(
      child: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Every",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 16,
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Form(
                key: formKey,
                child: SizedBox(
                  height: 60,
                  width: 100,
                  child: Center(
                    child: DropdownButton<String>(
                      elevation: 0,
                      value: intervalDay.isNotEmpty ? intervalDay : null,
                      hint: Text(
                        "nth",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      items: <String>['2nd', '3rd', '4th', '5th', '6th', '7th']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          key: UniqueKey(),
                          child: Text(
                            value,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          intervalDay = humanize.ordinal(int.parse(val![0]));
                          _freqDaysParam[_selectedChoice] =
                              "On-Interval(Every $intervalDay day)";
                          selectedFreq = _freqDaysParam[_selectedChoice]!;
                          print(selectedFreq);
                          dateSelected = true;
                        });
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Text(
                "day",
                style: TextStyle(
                  color: AppColor.darkText,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          // (textEditingController.text != null)
          //     ? Text(
          //         "Enter interval date",
          //         style: TextStyle(
          //           color: Colors.orange,
          //           fontSize: 16,
          //         ),
          //       )
          //    : Center(),
          !dateSelected
              ? Text(
                  "Select the Interval",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 16,
                  ),
                )
              : Center(),
          _quantityPicker(context),
        ],
      ),
    );
  }

  Widget _quantityPicker(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          child: Text(
            "Select quantity",
            style: TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _addsubButton(
              icon: Icons.remove,
              onPressed: () {
                setState(
                  () {
                    if (_finalQ >= 1) {
                      _finalQ--;
                      if (index != -1) {
                        weekQuantity[index] = _finalQ;
                      }
                    } else {
                      _finalQ = 0;
                    }
                    if (!checkZeroQuantity()) {
                      showQuantityError = !checkZeroQuantity();
                    }
                  },
                );
              },
            ),
            SizedBox(
              height: 30,
              width: 30,
              child: Center(
                child: Text(
                  "${_finalQ.toInt()}",
                  style: TextStyle(
                    color: AppColor.darkText,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            _addsubButton(
              icon: Icons.add,
              onPressed: () {
                setState(() {
                  _finalQ++;
                  if (index != -1) {
                    weekQuantity[index] = _finalQ;
                  }

                  if (checkZeroQuantity()) {
                    showQuantityError = !checkZeroQuantity();
                  }
                });
              },
            )
          ],
        ),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }

  Widget _addsubButton({IconData? icon, void Function()? onPressed, Key? key}) {
    return MaterialButton(
      key: key,
      color: AppColor.primaryColor,
      onPressed: onPressed,
      elevation: 5,
      child: Icon(
        icon,
        size: 24,
        color: Colors.white,
      ),
      padding: EdgeInsets.all(6),
      shape: CircleBorder(),
    );
  }

  Widget _smallPicker() {
    return AnimatedContainer(
      padding: EdgeInsets.symmetric(horizontal: 10),
      duration: Duration(milliseconds: 200),
      child: ListView(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: AutoSizeText(
              "Select days you want your products to be delivered",
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 2,
              textAlign: TextAlign.left,
            ),
          ),
          GridView.count(
            crossAxisCount: weekDays.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              weekDays.length,
              (index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 4,
                ),
                child: MaterialButton(
                  onPressed: () {
                    setState(() {
                      isWeekDaySelected[index] = !isWeekDaySelected[index];
                      if (isWeekDaySelected[index]) {
                        weekQuantity[index] = 1;
                        _finalQ = 1;
                      }
                      if (!isWeekDaySelected[index]) {
                        weekQuantity[index] = 0;
                        index = -1;
                      }
                      this.index = index;
                    });
                  },
                  color: (weekQuantity[index] < 1)
                      ? Colors.white
                      : (isWeekDaySelected[index] && this.index == index)
                          ? AppColor.primaryColor
                          : AppColor.secondaryColor,
                  child: Text(
                    weekDays[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: (weekQuantity[index] < 1)
                          ? AppColor.primaryColor
                          : (isWeekDaySelected[index] && this.index == index)
                              ? Colors.white
                              : AppColor.darkText,
                      fontSize: 18,
                    ),
                  ),
                  minWidth: isWeekDaySelected[index] ? 50 : 30,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: weekQuantity.length,
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
              weekDays.length,
              (index) => Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Center(
                  child: Text(
                    (isWeekDaySelected[index])
                        ? weekQuantity[index].toString()
                        : "0",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
          (index != -1) ? _quantityPicker(context) : SizedBox(),
        ],
      ),
    );
  }

  Widget _largePayButton() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: PressableDough(
          child: ElevatedButton(
        onPressed: () {
          if (checkZeroQuantity()) {
            setState(() {
              showQuantityError = false;
            });
            pushToCheckout();
          } else {
            Fluttertoast.showToast(
              msg: "Please set the quantity to at least 1.",
              toastLength: Toast.LENGTH_LONG,
            );
            setState(() {
              showQuantityError = true;
            });
          }
        },
        style: ElevatedButton.styleFrom(
          foregroundColor: AppColor.darkText,
          backgroundColor: Colors.white,
          minimumSize:
              Size(MediaQuery.of(context).size.width / 4, 40), // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: AutoSizeText(
          "MODIFY",
          style: TextStyle(
            fontSize: 14,
          ),
          maxLines: 1,
        ),
      )),
    );
  }

  bool checkZeroQuantity() {
    print("isSomeDay $chipIndex");
    if (arrayContainsOtherThanZero(weekQuantity) && chipIndex == 1) {
      return true;
    } else if (_finalQ > 0 && chipIndex != 1) {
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
}
