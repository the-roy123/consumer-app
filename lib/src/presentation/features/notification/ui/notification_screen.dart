import 'package:dailymoo/src/presentation/shared/page_header.dart';
import 'package:dailymoo/src/presentation/shared/routeaware.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:dailymoo/src/core/app_color.dart';
import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/notifications.dart';
import 'package:dailymoo/src/presentation/features/notification/controller/notification.dart';
import 'package:dailymoo/src/presentation/shared/loader.dart';

import 'widgets/nonotification.dart';

class NotificationScreen extends StatefulWidget {
  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with RouteAwareAnalytics {
  DateFormat formatter = DateFormat('hh:mm a, d-MM-yy');

  Widget _notiTile(Notificationss notifications) {
    String type = notifications.message!;
    int sec = DateTime.now().difference(notifications.datetime!).inSeconds;
    int min = (sec / 60).round();
    int hours = (min / 60).round();
    int days = (hours / 24).round();
    IconData icon;
    if (type.contains("scratch")) {
      icon = Icons.card_giftcard;
    } else if (type.contains("low balance")) {
      icon = Icons.cancel_outlined;
    } else if (type.contains("won")) {
      icon = Icons.money_outlined;
    } else {
      icon = Icons.notification_important_outlined;
    }
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          tileColor: Colors.white,
          leading: Icon(
            icon,
            color: AppColor.primaryColor,
          ),
          title: Text(
            notifications.message!,
            style: TextStyle(
              color: AppColor.darkText,
              fontSize: 14,
            ),
          ),
          subtitle: Text(
            (days > 0)
                ? (days == 1)
                    ? "$days day ago"
                    : "$days days ago"
                : (hours > 0)
                    ? (hours == 1)
                        ? "$hours hour ago"
                        : "$hours hours ago"
                    : (min > 0)
                        ? (min == 1)
                            ? "$min min ago"
                            : "$min mins ago"
                        : (sec == 1)
                            ? "$sec second ago"
                            : "$sec seconds ago",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  @override
  AnalyticsRoute get route => AnalyticsRoute.notification;

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      context.read<NotificationControlletr>().initValue();
      context.read<NotificationControlletr>().getNotification();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //ScreenUtil.init(context, width: 480, height: 1040, allowFontScaling: true);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: Consumer<NotificationControlletr>(
            builder: (context, controller, child) {
              return controller.appState == AppState.Busy
                  ? Loader()
                  : controller.notifications.notifications!.isEmpty
                      ? NoNotification()
                      : ListView(
                          children: [
                            PageHeader(
                              shouldPop: true,
                              header: 'Notifications',
                            ),
                            ListView.builder(
                              itemCount: controller
                                  .notifications.notifications!.length,
                              shrinkWrap: true,
                              primary: true,
                              physics: BouncingScrollPhysics(),
                              itemBuilder: (context, index) => _notiTile(
                                  controller
                                      .notifications.notifications![index]!),
                            )
                          ],
                        );
            },
          ),
        ),
      ),
    );
  }
}
