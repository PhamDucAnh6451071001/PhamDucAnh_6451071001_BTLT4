import 'package:flutter/material.dart';
import '../models/interest_option.dart';

class InterestCheckbox extends StatelessWidget {
  final InterestOption interest;
  final ValueChanged<bool?> onChanged;

  const InterestCheckbox({
    super.key,
    required this.interest,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: interest.selected,
      onChanged: onChanged,
      title: Text(interest.title),
      subtitle: Text(interest.subtitle),
      secondary: Icon(interest.icon),
      controlAffinity: ListTileControlAffinity.trailing,
    );
  }
}
