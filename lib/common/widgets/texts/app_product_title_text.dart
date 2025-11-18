import 'package:flutter/material.dart';

class AppProductTitleText extends StatelessWidget {
  const AppProductTitleText({
    super.key,
    required this.productTitle,
     this.smallSize = false,
     this.maxLine = 2,
    this.textAlign = TextAlign.start,
  });

  final String productTitle;
  final bool smallSize;
  final int maxLine;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      productTitle,
      style: smallSize
          ? Theme.of(context).textTheme.labelLarge
          : Theme.of(context).textTheme.titleSmall,
      maxLines: maxLine,
    );
  }
}
