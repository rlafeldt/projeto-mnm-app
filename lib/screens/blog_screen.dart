import 'package:flutter/material.dart';

import 'package:projeto_mnm/services/constants.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:webview_flutter/webview_flutter.dart';

class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<BlogsScreen> {
  final blogUrl = Uri.parse('https://www.maosnamassa.org/blog');

  _launchURL(Uri url) async {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: Stack(
        children: <Widget>[
          WebViewWidget(
            controller: WebViewController()
              ..setJavaScriptMode(JavaScriptMode.disabled)
              // ..setBackgroundColor(const Color(0x00000000))
              ..setNavigationDelegate(
                NavigationDelegate(
                  onProgress: (int progress) {
                    double val = progress / 100;
                    CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onPrimary,
                      value: val,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).colorScheme.onPrimary),
                    );
                  },
                  // onPageStarted: (String url) {
                  //   if (mounted) {
                  //     setState(() {
                  //       _isLoading = true;
                  //     });
                  //   }
                  // },
                  // onPageFinished: (String url) {
                  //   if (mounted) {
                  //     setState(() {
                  //       _isLoading = false;
                  //     });
                  //   }
                  // },
                  onWebResourceError: (WebResourceError error) {
                    // print(error);
                  },
                ),
              )
              ..loadRequest(blogUrl),
          ),
          // WebViewerWidget(url: URLRequest(url: url)),
          // _isLoading
          //     ? Center(
          //         child: CircularProgressIndicator(
          //           color: Theme.of(context).colorScheme.onPrimary,
          //         ),
          //       )
          //     : const Stack(),
        ],
      ),
    );
  }
}
