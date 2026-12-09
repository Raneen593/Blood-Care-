import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../colors.dart';

class ActiveAs extends StatelessWidget {
  const ActiveAs(
      {this.onTap ,
    super.key ,
    required this.type ,
    required this.about ,
    required this.iccon,
  });
  final  String type , about;
  final FaIcon iccon ;
  final VoidCallback? onTap ;

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100, width: 1.2),
        ),
        child: Row(
          children: [
            iccon ,
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  type,
                  style: const TextStyle(

                    fontSize: 16,
                  ),
                ),
                Text(
                  about,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
            ),
      );
  }
}