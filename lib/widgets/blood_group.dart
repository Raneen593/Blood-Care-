import 'package:flutter/material.dart';
import '../search_screen/blood_search_screen.dart';
import '../search_widget/blood_widgets.dart';
class bloodGroup extends StatelessWidget {
  bloodGroup({super.key});
  final groups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ScreenTitle('Blood Group'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: groups.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            mainAxisExtent: 35,
          ),
          itemBuilder: (_, i) => BloodGroupButton(
            group: groups[i],
            onTap: () => openGroup(context, groups[i]),
          ),
        ),
      ],
    );
  }
}

void openGroup(BuildContext context, String group) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => BloodSearchScreen(group: group)),
  );
}
