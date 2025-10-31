import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/help/controller/help.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HelpSupportScreen extends StatefulWidget {
  final String username;
  final String email;
  final String cno;

  const HelpSupportScreen({
    Key? key,
    required this.username,
    required this.email,
    required this.cno,
  }) : super(key: key);

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  late final WebViewController _controller;
  bool _loading = true;
  String initialUrl = "";

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () async {
      final helpController = context.read<HelpController>();
      await helpController.getSharedPref();
      final ccurl = helpController.ccurl ?? "";
      setState(() {
        initialUrl = "$ccurl?cno=${widget.cno}&email=${widget.email}";
      });
    });

    // ✅ NEW API (since webview_flutter 4.x)
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            if (url.contains("dailymoo.in")) {
              setState(() {
                _loading = false;
              });
            }
          },
        ),
      )
      ..setBackgroundColor(Colors.transparent);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 60,
        title: _titleText(),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Consumer<HelpController>(
              builder: (context, controller, child) {
                // when controller.ccurl changes, reload
                if (controller.ccurl != null && controller.ccurl!.isNotEmpty) {
                  _controller.loadRequest(Uri.parse(
                      "${controller.ccurl}?cno=${widget.cno}&email=${widget.email}"));
                } else if (initialUrl.isNotEmpty) {
                  _controller.loadRequest(Uri.parse(initialUrl));
                }

                return WebViewWidget(controller: _controller);
              },
            ),
            if (_loading) Loader(),
          ],
        ),
      ),
    );
  }

  Widget _titleText() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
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
            "Help",
            style: TextStyle(
              color: AppColor.darkText,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }
}
