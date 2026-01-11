import 'package:flutter/material.dart';
import 'package:bmi/constants.dart';

// Bottom action button
class BottomButton extends StatelessWidget {
  const BottomButton({Key? key, required this.buttonTitle, required this.onTap}) : super(key: key);

  final String buttonTitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        mouseCursor: SystemMouseCursors.click,
        child: Container(
          margin: const EdgeInsets.only(top: 10.0),
          // width: double.infinity,
          height: bottomContainerHeight,
          color: const Color.fromARGB(255, 21, 235, 235),
          child: Center(
            child: Text(
              buttonTitle,
              style: buttonTextStyle,
            ),
          ),
        ),
      ),
    );
  }
}
