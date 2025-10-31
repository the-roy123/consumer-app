import 'package:auto_size_text/auto_size_text.dart';
import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/presentation/features/settings/ui/settings_screen.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

class PrivacyTerm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      margin: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          10,
        ),
      ),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SettingScreen(),
            ),
          );
        },
        leading: SvgPicture.asset(
          "assets/svg/menu/legal.svg",
          height: 30,
          width: 30,
        ),
        title: Text(
          "Legal",
          style: TextStyle(
            color: AppColor.darkText,
            fontSize: 14,
          ),
        ),
        trailing: Icon(Icons.keyboard_arrow_right),
        subtitle: AutoSizeText(
          "Privacy policy, T&C",
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
