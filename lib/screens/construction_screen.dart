// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:projeto_mnm/services/constants.dart';

class ConstructionsScreen extends StatefulWidget {
  const ConstructionsScreen({super.key});

  @override
  State<ConstructionsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<ConstructionsScreen> {
  final url = 'https://www.maosnamassa.org/sid-e-luciane';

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
