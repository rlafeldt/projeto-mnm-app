// import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:projeto_mnm/services/constants.dart';

class ExcelScreen extends StatefulWidget {
  const ExcelScreen({super.key});

  @override
  State<ExcelScreen> createState() => _ExcelScreenState();
}

class _ExcelScreenState extends State<ExcelScreen> {
  final url =
      'https://docs.google.com/spreadsheets/d/18qCT4q2uCRHgKrBXevKf43-6EKYOO0GnECZnaSO-jis/edit#gid=1358740343';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: Stack(
        children: <Widget>[
          WebViewWidget(
            controller: WebViewController()
              ..setJavaScriptMode(JavaScriptMode.unrestricted)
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
                  //   setState(() {
                  //     _isLoading = true;
                  //   });
                  // },
                  // onPageFinished: (String url) {
                  //   setState(() {
                  //     _isLoading = false;
                  //   });
                  // },
                  onWebResourceError: (WebResourceError error) {
                    // print(error);
                  },
                ),
              )
              ..loadRequest(Uri.parse(url)),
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
