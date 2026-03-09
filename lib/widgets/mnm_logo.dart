import 'package:flutter/material.dart';

class MnmLogo extends StatelessWidget {
  const MnmLogo({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 110),
        Row(
          children: [
            const Spacer(),
            Expanded(
              flex: 8,
              child: Image.asset(
                  '/Users/raphaellafeldt/VScodeprojects/projeto_mnm/lib/assets/images/mnm_logo.png'),
            ),
            const Spacer(),
          ],
        ),
        const SizedBox(height: 70),
      ],
    );
  }
}
