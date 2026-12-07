import 'package:flutter/material.dart';
import 'package:one/extensions/is_mobile_context.dart';
import 'package:one/widgets/sm_btn.dart';

class MorphingBtn extends StatelessWidget {
  const MorphingBtn({
    super.key,
    required this.icon,
    required this.text,
    required this.bgColor,
    required this.onPressed,
  });
  final Widget icon;
  final String text;
  final Color bgColor;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    final _isMobile = context.isMobile;
    if (_isMobile) {
      return SmBtn(
        tooltip: text,
        onPressed: onPressed,
        backgroundColor: bgColor,
        child: icon,
      );
    }
    return Tooltip(
      message: text,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
        ),
        onPressed: onPressed,
        label: Text(text),
        icon: icon,
      ),
    );
  }
}
