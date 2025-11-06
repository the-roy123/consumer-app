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

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            if (mounted) {
              setState(() => _loading = false);
            }
          },
        ),
      )
      ..setBackgroundColor(Colors.transparent);

    // Load initial URL after fetching shared prefs
    _loadHelpUrl();
  }

  Future<void> _loadHelpUrl() async {
    final helpController = context.read<HelpController>();
    await helpController.getSharedPref();
    final ccurl = helpController.ccurl ?? "";

    if (ccurl.isNotEmpty) {
      final url = "$ccurl?cno=${widget.cno}&email=${widget.email}";
      _controller.loadRequest(Uri.parse(url));
    }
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
            WebViewWidget(controller: _controller),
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
            icon: Icon(Icons.arrow_back_ios, color: AppColor.darkText),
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
