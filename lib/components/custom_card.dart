import 'package:flutter/material.dart';

// Reusable card; clickable when onPress is set.
class CustomCard extends StatelessWidget {
  const CustomCard({Key? key, required this.color, this.cardChild, this.onPress}) : super(key: key);

  final Color color;
  final Widget? cardChild;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(10.0);

    final content = Container(
      margin: const EdgeInsets.all(12.0), // reduced margin for mobile
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
      ),
      child: cardChild,
    );

    if (onPress != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onPress,
          mouseCursor: SystemMouseCursors.click,
          child: content,
        ),
      );
    }

    return content;
  }
}
