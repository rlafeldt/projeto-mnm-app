import 'package:flutter/material.dart';

class MyBox extends StatelessWidget {
  const MyBox({
    Key? key,
    required this.text,
    required this.route,
    required this.icon,
    required this.height,
    required this.width,
  }) : super(key: key);

  final String text;
  final void Function() route;
  final IconData icon;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: route,
      onDoubleTap: route,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
            height: height,
            width: width,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.grey[200],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 50,
                  color: Colors.grey,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
