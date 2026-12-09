import 'package:flutter/material.dart';
import '../widgets/blood_group.dart';
import 'blood_widgets.dart';
class searchModel extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return SearchField(
      hint: 'Search Blood',
      onSubmitted: (v) {
        if (v.trim().isNotEmpty) {
              openGroup(context, v.trim());
        }
      },
    );
  }

}