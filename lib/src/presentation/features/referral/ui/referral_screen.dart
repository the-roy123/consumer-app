import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/core/styles.dart';
import 'package:dailymoo/src/presentation/features/auth/ui/auth_router.dart';
import 'package:dailymoo/src/presentation/features/referral/controller/referral.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:dailymoo/src/presentation/shared/web_view.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ReferralScreen extends StatefulWidget {
  final String referral;
  final bool isRegistered;
  final String reftext;
  final String refsend;
  final String refterm;
  final String username;
  final String reflinktitle;
  final String reflinkicon;
  final String reflinkdesc;
  final String redirecturl;
  final String reficon;

  const ReferralScreen({
    Key? key,
    required this.referral,
    required this.isRegistered,
    required this.reftext,
    required this.refsend,
    required this.refterm,
    required this.username,
    required this.reflinktitle,
    required this.reflinkicon,
    required this.reflinkdesc,
    required this.redirecturl,
    required this.reficon,
  }) : super(key: key);

  @override
  _ReferralScreenState createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen>
    with RouteAwareAnalytics {
  String url = "";

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      var controller = context.read<ReferralController>();
      controller.initValue();
      if (widget.referral.isNotEmpty) {
        controller.getRefLink().then((value) {
          if (controller.profile == null) {
            Get.to(() => AuthRouter(path: '/referral', args: ""));
          }
        });
      } else {
        controller.getRefLink();
      }
    });
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.referral;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Consumer<ReferralController>(
            builder: (context, controller, child) {
              return controller.appState == AppState.Busy
                  ? Loader()
                  : Padding(
                      padding: EdgeInsets.only(
                        left: 20,
                        right: 20,
                      ),
                      child:
                          NotificationListener<OverscrollIndicatorNotification>(
                        // ignore: missing_return
                        onNotification: (overscroll) {
                          overscroll.disallowIndicator();
                          return true;
                        },
                        child: Stack(
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const PageHeader(
                                  header: 'Referral',
                                  shouldPop: true,
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: _referralImage(controller),
                                  ),
                                ),
                                Expanded(
                                  flex: 5,
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: _shareCode(context, controller),
                                  ),
                                ),
                              ],
                            ),
                            Positioned(
                              bottom: 15,
                              left: 0,
                              right: 0,
                              child: _smallShareButton(controller),
                            )
                          ],
                        ),
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }

  Widget _titleText(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: AppColor.darkText,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        Text(
          "Referral",
          style: AppTextStyle.bigHeader,
        ),
      ],
    );
  }

  Widget _referralImage(ReferralController controller) {
    return Align(
      alignment: Alignment.center,
      child: FlipCard(
        front: Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: CachedNetworkImage(
                  height: 200,
                  width: 200,
                  imageUrl: (controller.reficon.isEmpty)
                      ? AppConstants.DEFAULT_IMAGE
                      : "${controller.reficon}",
                  placeholder: (context, url) =>
                      Image.asset('assets/intro/referral.png'),
                  errorWidget: (context, url, error) => Icon(Icons.error),
                ),
              ),
              Text(
                "My QR code",
                style: TextStyle(
                  // fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
        back: Align(
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              QrImageView(
                data: controller.dynamicUrl == null
                    ? ""
                    : controller.dynamicUrl.toString(),
                embeddedImage: AssetImage(
                  'assets/app_icon.png',
                ),
                foregroundColor: AppColor.darkText,
                version: QrVersions.auto,
                size: 200,
                embeddedImageStyle: QrEmbeddedImageStyle(
                  size: Size(30, 30),
                ),
                errorStateBuilder: (cxt, err) {
                  return Container(
                    child: Center(
                      child: Text(
                        "Uh oh! Something went wrong...",
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                },
              ),
              Spacer(
                flex: 1,
              ),
              Text(
                "Hide QR code",
                style: TextStyle(
                  // fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shareCode(BuildContext context, ReferralController controller) {
    return Column(
      children: [
        AutoSizeText(
          "${controller.reftext} \*",
          style: TextStyle(
            color: Colors.black54,
            fontSize: 14,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
        SizedBox(
          height: 20,
        ),
        DottedBorder(
          child: (controller.isRegistered)
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "${controller.referral}",
                      style: TextStyle(
                        color: Colors.brown,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                        fontSize: 22,
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.copy,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        Clipboard.setData(
                          new ClipboardData(text: "${controller.referral}"),
                        );
                        Fluttertoast.showToast(msg: "Copied to clipboard");
                      },
                    ),
                  ],
                )
              : Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 5,
                  ),
                  child: Text(
                    "Register to refer",
                    style: TextStyle(
                      color: Colors.brown,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                      fontSize: 22,
                    ),
                  ),
                ),
        ),
        SizedBox(
          height: 20,
        ),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: ' *',
            style: TextStyle(
              color: AppColor.primaryColor,
              fontSize: 18,
            ),
            children: <TextSpan>[
              TextSpan(
                text: 'Terms and Conditions',
                style: TextStyle(
                  // fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  fontSize: 16,
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => CustomWebView(
                          url: "${controller.refterm}",
                          loading: ".in",
                        ),
                      ),
                    );
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _smallShareButton(ReferralController controller) {
    String s = controller.refsend.replaceAll("\\n", "\n");
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 40,
        vertical: 10,
      ),
      child: ElevatedButton(
        onPressed: () async {
          await controller.showShareSheet(
            androidMessageTitle: widget.reflinktitle,
            androidSharingTitle: widget.reflinktitle,
            messageText: s + ":",
          );
        },
        style: ElevatedButton.styleFrom(
          minimumSize: Size(360, 60),
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          "Invite & Earn",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}
