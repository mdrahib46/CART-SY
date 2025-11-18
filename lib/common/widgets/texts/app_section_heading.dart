import 'package:flutter/material.dart';


class AppSectionHeading extends StatelessWidget {
  const AppSectionHeading({
    super.key, required this.title, this.onPressed, this.buttonTitle = 'View all', this.showActionButton = true,
  });

  final String title;
  final String buttonTitle;
  final VoidCallback? onPressed;
  final bool showActionButton;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis,),
        if(showActionButton) TextButton(onPressed: onPressed, child: Text(buttonTitle))
      ],
    );
  }
}