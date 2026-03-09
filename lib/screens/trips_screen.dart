// import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:projeto_mnm/services/constants.dart';

class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  // var url = 'https://signup.com/go/fYOFpJA';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("trips")
            .doc("link")
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Text("Loading...",
                        style: Theme.of(context).textTheme.bodyMedium),
                  ),
                  CircularProgressIndicator(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ],
              ),
            );
          }
          if (snapshot.data!.data() == null) {
            return const Center(child: Text("No link found"));
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text('Something went wrong, try again.'),
            );
          }
          final link = snapshot.data!.data();
          var url = link!["link"];
          // url = WebUri.uri(Uri.parse(url));

          return Stack(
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
          );
        },
      ),
    );
  }
}
