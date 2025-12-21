import 'dart:io'; // Required for platform checks
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/core/utiles/logger.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotification {
  // Initialize local notification plugin and Firebase messaging
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Initialize Firebase
    // await Firebase.initializeApp();
    // Request notification permission
    await _requestNotificationPermission();
    // Save FCM token in secure storage
    await _saveFcmToken();
    // Initialize notification settings for Android and iOS
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestSoundPermission: true,
          requestBadgePermission: true,
          requestAlertPermission: true,
        );

    final InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    // Initialize flutterLocalNotificationsPlugin
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Register background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      Logger.firebase(
        "Foreground notification received! Notification data: ${message.data}",
      );
      // Only show the notification manually (i.e., avoid automatic FCM behavior)
      await _displayNotification(
        flutterLocalNotificationsPlugin,
        message.notification?.title ?? 'Notification',
        message.notification?.body ?? 'Body',
      );
    });
  }

  // Background handler for notifications
  static Future<void> _firebaseMessagingBackgroundHandler(
    RemoteMessage message,
  ) async {
    await Firebase.initializeApp();
    Logger.firebase("Handling background notification: ${message.messageId}");

    // Ensure you're using the same instance of flutterLocalNotificationsPlugin
    await LocalNotification()._displayNotification(
      FlutterLocalNotificationsPlugin(),
      message.notification?.title ?? 'Notification',
      message.notification?.body ?? 'Body',
    );
  }

  // Request permission for notifications
  Future<void> _requestNotificationPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      Logger.firebase(
        'User granted permission: ${settings.authorizationStatus}',
      );
    } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
      Logger.firebase('User denied permission');
    }

    // iOS-specific request
    if (Platform.isIOS) {
      FirebaseMessaging.instance.requestPermission();
    }

    // Subscribe to a topic if necessary
    messaging.subscribeToTopic("all");

    // Set options to show notifications in the foreground
    await messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // Display notification
  Future<void> _displayNotification(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
    String title,
    String body,
  ) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'app_notifications_channel', // Channel ID for Android notifications
          'app_notifications_channel', // Channel name for Android notifications
          icon: '@mipmap/ic_launcher',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(), // iOS settings
    );

    await flutterLocalNotificationsPlugin.show(
      0, // Notification ID
      title,
      body,
      platformDetails,
    );
  }

  Future<void> _saveFcmToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? fcmToken; // Get FCM token
    if (Platform.isIOS) {
      fcmToken = await messaging.getToken();
    } else {
      fcmToken = await messaging.getToken();
    }
    await getIt<SharedPrefsHelper>().setString("fcmToken", fcmToken!);
    Logger.firebase('FCM Token: $fcmToken');
  }
}
