import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CustomWebView extends StatefulWidget {
  final String url;
  final String loading; // substring to check in finished URL

  const CustomWebView({Key? key, required this.url, required this.loading})
      : super(key: key);

  @override
  _CustomWebViewState createState() => _CustomWebViewState();
}

class _CustomWebViewState extends State<CustomWebView> {
  late final WebViewController _controller;
  bool _loading = true;
  double _progress = 0.0; // 0.0 - 1.0

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // progress is 0..100
            setState(() {
              _progress = progress / 100.0;
            });
          },
          onPageStarted: (String url) {
            setState(() {
              _loading = true;
            });
          },
          onPageFinished: (String url) {
            // You used to check `response.contains(widget.loading)` on old API.
            // Here `url` is the finished URL. If you need HTML content check,
            // you can evaluate JS to get document.location.href or innerHTML.
            if (url.contains(widget.loading)) {
              setState(() {
                _loading = false;
              });
            } else {
              // If you want to hide loader on any page finish:
              setState(() {
                _loading = false;
              });
            }
          },
          onWebResourceError: (WebResourceError error) {
            // handle errors if needed
            debugPrint('WebView error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<bool> _onWillPop() async {
    // If webview can go back, go back instead of popping the route
    if (await _controller.canGoBack()) {
      _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_outlined),
            onPressed: () async {
              if (await _controller.canGoBack()) {
                _controller.goBack();
              } else {
                Navigator.pop(context);
              }
            },
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: SafeArea(
          child: Stack(
            children: [
              SizedBox(
                height: mq.height,
                width: mq.width,
                child: WebViewWidget(controller: _controller),
              ),

              // Linear progress bar at top (optional)
              if (_progress > 0 && _progress < 1)
                LinearProgressIndicator(value: _progress),

              // Centered loading indicator
              if (_loading)
                const Center(
                  child: CircularProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
