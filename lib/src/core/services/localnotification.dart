import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/repositories/auth.dart';
import 'package:dailymoo/src/presentation/shared/appnavigator.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> requestPermission() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> setNotifications() async {
    // Android settings
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    // iOS & macOS settings (Darwin)
    final DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
          notificationCategories: [
            DarwinNotificationCategory(
              'default_category',
              actions: [DarwinNotificationAction.plain('open_action', 'Open')],
            ),
          ],
        );

    final InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
          macOS: initializationSettingsDarwin,
        );

    // Initialize plugin
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        final payload = response.payload;
        if (payload != null) {
          await onSelectNotification(payload);
        }
      },
      onDidReceiveBackgroundNotificationResponse:
          notificationTapBackgroundHandler,
    );
  }

  /// Background notification tap handler
  @pragma('vm:entry-point')
  static Future<void> notificationTapBackgroundHandler(
    NotificationResponse response,
  ) async {
    final payload = response.payload;
    if (payload != null && payload.isNotEmpty) {
      await LocalNotificationService().onSelectNotification(payload);
    }
  }

  Future<String> _downloadAndSaveFile(String url, String fileName) async {
    String value = "";
    Either<ApiError, String> response = await AuthImplementation()
        .downLoadandsave(url: url, fileName: fileName);

    response.fold((error) => print(error.message), (path) => value = path);
    return value;
  }

  Future<void> onSelectNotification(String payload) async {
    await flutterLocalNotificationsPlugin.cancel(0);
    AppNavigator(url: payload);
  }

  /// iOS Push Notification (with & without image)
  Future<void> sendiOSNotification(Map<String, dynamic> message) async {
    // if (message.containsKey("fcm_options") && message["fcm_options"]["image"] != null) {
    //   final String bigPicturePath =
    //       await _downloadAndSaveFile(message["fcm_options"]["image"], 'bigPicture.jpg');

    //   final DarwinNotificationDetails iosNotificationDetails =
    //       DarwinNotificationDetails(
    //     attachments: <DarwinNotificationAttachment>[
    //       DarwinNotificationAttachment(bigPicturePath),
    //     ],
    //   );

    //   await flutterLocalNotificationsPlugin.show(
    //     0,
    //     message["aps"]["alert"]["title"] ?? "Notification",
    //     message["aps"]["alert"]["body"] ?? "",
    //     NotificationDetails(iOS: iosNotificationDetails),
    //     payload: message["path"],
    //   );
    // } else {
    //   await flutterLocalNotificationsPlugin.show(
    //     0,
    //     message["aps"]["alert"]["title"] ?? "Notification",
    //     message["aps"]["alert"]["body"] ?? "",
    //     const NotificationDetails(iOS: DarwinNotificationDetails()),
    //     payload: message["path"],
    //   );
    // }
  }

  /// Android Push Notification (with & without image)
  Future<void> sendAndroidNotification(Map<String, dynamic> message) async {
    final dynamic data = message['data'];

    final String largeIconPath = await _downloadAndSaveFile(
      'https://assets.dailymoo.in/logo/dm-logo-50px.png',
      'largeIcon',
    );

    if (data.containsKey("image")) {
      final String bigPicturePath = await _downloadAndSaveFile(
        data["image"],
        'bigPicture',
      );

      final BigPictureStyleInformation bigPictureStyleInformation =
          BigPictureStyleInformation(
            FilePathAndroidBitmap(bigPicturePath),
            hideExpandedLargeIcon: false,
          );

      final AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'dailymoo_channel',
            'Dailymoo Notifications',
            largeIcon: FilePathAndroidBitmap(largeIconPath),
            styleInformation: bigPictureStyleInformation,
            importance: Importance.max,
            priority: Priority.high,
          );

      await flutterLocalNotificationsPlugin.show(
        0,
        data['title'],
        data['body'],
        NotificationDetails(android: androidDetails),
        payload: data['path'],
      );
    } else {
      final AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
            'dailymoo_channel',
            'Dailymoo Notifications',
            largeIcon: FilePathAndroidBitmap(largeIconPath),
            styleInformation: BigTextStyleInformation(data['body']),
            importance: Importance.max,
            priority: Priority.high,
          );

      await flutterLocalNotificationsPlugin.show(
        0,
        data['title'],
        data['body'],
        NotificationDetails(android: androidDetails),
        payload: data['path'],
      );
    }
  }
}
