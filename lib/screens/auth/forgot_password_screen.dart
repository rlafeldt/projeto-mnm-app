import 'package:flutter/material.dart';
import 'package:projeto_mnm/services/responsive.dart';
import 'package:projeto_mnm/widgets/mnm_logo.dart';

import '../../widgets/auth/forgot_password_form.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 150, 215, 199),
);

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: const SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: Responsive(
            mobile: MobileForgotPasswordScreen(),
            desktop: Row(
              children: [
                Expanded(
                  child: MnmLogo(),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 450,
                        child: ForgotPasswordForm(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MobileForgotPasswordScreen extends StatelessWidget {
  const MobileForgotPasswordScreen({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const SizedBox(
          height: 60,
        ),
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back_ios_new),
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 200),
        Row(
          children: [
            const Spacer(),
            Flexible(
              flex: 8,
              child: Text(
                'Receive an email to reset your password.',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: kColorScheme.onSecondaryContainer,
                    fontSize: 20),
              ),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 40),
        const Row(
          children: [
            Spacer(),
            Flexible(
              flex: 8,
              child: ForgotPasswordForm(),
            ),
            Spacer(),
          ],
        ),
      ],
    );
  }
}
