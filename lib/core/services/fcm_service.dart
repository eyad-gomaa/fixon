import 'dart:convert';
import 'dart:io'; // Required for platform checks
import 'package:flutter/material.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:fixon/core/local_storage_manager/shared_prefrences_helper.dart';
import 'package:fixon/core/navigation/app_router.dart';
import 'package:fixon/core/navigation/router_path.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fixon/core/utiles/app_logger.dart';

class LocalNotification {
  // Initialize local notification plugin and Firebase messaging
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Callback function to handle notification taps
  Function(Map<String, dynamic>)? onNotificationTap;

  Future<void> initialize() async {
    // Request notification permission
    try {
      await _requestNotificationPermission();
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

      // Initialize flutterLocalNotificationsPlugin with notification tap handler
      await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
      );
      await _saveFcmToken();

      // Handle notification taps when app is opened from terminated state
      _handleInitialNotification();

      // Handle notification taps when app is in background
      _handleBackgroundNotificationTap();

      // Register background message handler
      FirebaseMessaging.onBackgroundMessage(
        _firebaseMessagingBackgroundHandler,
      );

      // Check if notifications are enabled before setting up

      // Listen to foreground messages (always listen, but check state before displaying)
      FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
        if (!isNotificationsEnabled()) {
          return; // Don't show notification if disabled
        }
        print(
          "Foreground notification received! Notification data: ${message.data}",
        );
        // Convert message.data to JSON string for payload
        final payload = message.data.isNotEmpty
            ? jsonEncode(message.data)
            : null;
        // Only show the notification manually (i.e., avoid automatic FCM behavior)
        await _displayNotification(
          flutterLocalNotificationsPlugin,
          message.messageId ?? DateTime.now().millisecondsSinceEpoch.toString(),
          message.notification?.title ?? 'Mehna',
          message.notification?.body ?? 'You have a new notification',
          payload: payload,
        );
      });
    } on Exception {
      // TODO
    }
  }

  // Background handler for notifications
  static Future<void> _firebaseMessagingBackgroundHandler(
    RemoteMessage message,
  ) async {
    await Firebase.initializeApp();
    print("Handling background notification: ${message.messageId}");

    // Check if notifications are enabled before displaying
    final isEnabled = LocalNotification().isNotificationsEnabled();
    if (!isEnabled) {
      print('Notifications disabled, skipping background notification');
      return;
    }

    // Ensure you're using the same instance of flutterLocalNotificationsPlugin
    await LocalNotification()._displayNotification(
      FlutterLocalNotificationsPlugin(),
      message.messageId ?? '',
      message.notification?.title ?? 'Notification',
      message.notification?.body ?? 'Body',
    );
  }

  // Request permission for notifications
  Future<void> _requestNotificationPermission() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print('User granted permission: ${settings.authorizationStatus}');
      } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
        print('User denied permission');
      }

      // iOS-specific request
      if (Platform.isIOS) {
        FirebaseMessaging.instance.requestPermission();
      }

      // Only subscribe to topic if notifications are enabled
      if (isNotificationsEnabled()) {
        messaging.subscribeToTopic("all");
      }

      // Set options to show notifications in the foreground
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    } on Exception catch (e) {
      AppLogger.logError('Error requesting notification permission', e);
    }
  }

  // Handle notification tap
  void _onNotificationTap(NotificationResponse response) {
    AppLogger.logInfo('Notification tapped: ${response.payload}');
    // Try to parse payload as JSON or use it directly
    Map<String, dynamic> data = {};
    if (response.payload != null && response.payload!.isNotEmpty) {
      try {
        // Try to parse payload as JSON
        final decoded = jsonDecode(response.payload!);
        if (decoded is Map<String, dynamic>) {
          data = decoded;
        } else {
          data = {'payload': response.payload};
        }
      } catch (e) {
        // If not JSON, use payload as simple identifier
        data = {'payload': response.payload};
      }
    }
    AppLogger.logInfo('Notification tapped: $data');
    _handleNotificationNavigation(data);
  }

  /// Set callback for notification tap handling
  /// This allows custom handling of notification taps
  void setOnNotificationTap(Function(Map<String, dynamic>) callback) {
    onNotificationTap = callback;
  }

  // Handle initial notification (when app is opened from terminated state)
  Future<void> _handleInitialNotification() async {
    final RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();
    if (initialMessage != null) {
      AppLogger.logInfo('App opened from terminated state via notification');
      _handleNotificationNavigation(initialMessage.data);
    }
  }

  // Handle notification tap when app is in background
  void _handleBackgroundNotificationTap() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      AppLogger.logInfo('App opened from background via notification');
      _handleNotificationNavigation(message.data);
    });
  }

  // Handle navigation based on notification data
  void _handleNotificationNavigation(Map<String, dynamic> data) {
    if (onNotificationTap != null) {
      onNotificationTap!(data);
      return;
    }

    // Default navigation handling
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) {
      AppLogger.logError('Navigation context is null', null);
      return;
    }

    try {
      // Extract navigation data from notification
      final route = data['type'] as String?;
      final id = data['type_id'] ?? data['chat_id'];

      if (route != null) {
        switch (route) {
          case 'service_details':
          case 'service':
            if (id != null) {
              final serviceId = id is int ? id : int.tryParse(id.toString());
              if (serviceId != null) {
                // Navigator.of(context).pushNamed(
                //   RouterPath.serviceDetailsView,
                //   arguments: serviceId,
                // );
              }
            }
            break;
          case 'post_approved':
          case 'post':
            if (id != null) {
              final postId = id is int ? id : int.tryParse(id.toString());
              if (postId != null) {
                // Navigate to post details if route exists
                
              }
            }
            break;
          case 'chat':
          case 'message':
            if (id != null) {
              final chatId = id is int ? id : int.tryParse(id.toString());
              if (chatId != null) {
                // Navigate to chat if route exists
                
              }
            }
            break;
          case 'notifications':
            Navigator.of(context).pushNamed(RouterPath.notificationsView);
            break;
          default:
            AppLogger.logInfo('Unknown notification route: $route');
        }
      }
    } catch (e) {
      AppLogger.logError('Error handling notification navigation', e);
    }
  }

  // Display notification
  Future<void> _displayNotification(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
    String id,
    String title,
    String body, {
    String? payload,
  }) async {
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
      DateTime.now().millisecondsSinceEpoch.remainder(
        100000,
      ), // Unique notification ID
      title,
      body,
      platformDetails,
      payload: payload, // Pass payload for tap handling
    );
  }

  Future<void> _saveFcmToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    String? fcmToken; // Get FCM token
    try {
      if (Platform.isIOS) {
        fcmToken = await messaging.getToken();
      } else {
        fcmToken = await messaging.getToken();
      }
    } catch (e) {
      fcmToken = '';
    }
    await getIt<SharedPrefsHelper>().setString("fcmToken", fcmToken!);
    print('FCM Token: $fcmToken');
  }

  /// Enable notifications - subscribe to topics and save token
  Future<void> enableNotifications() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      // Request permission
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        // Subscribe to topic
        await messaging.subscribeToTopic("all");
        // Save enabled state
        await getIt<SharedPrefsHelper>().setBool(
          "notificationsEnabled",
          true,
        );

        AppLogger.logInfo('Notifications enabled');
      } else {
        AppLogger.logError('Notification permission denied');
      }
    } catch (e) {
      AppLogger.logError('Error enabling notifications: $e');
    }
  }

  /// Disable notifications - unsubscribe from topics and delete token
  Future<void> disableNotifications() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;

      // Unsubscribe from topic
      await messaging.unsubscribeFromTopic("all");

      // Save disabled state
      await getIt<SharedPrefsHelper>().setBool(
        "notificationsEnabled",
        false,
      );

      AppLogger.logInfo('Notifications disabled');
    } catch (e) {
      AppLogger.logError('Error disabling notifications: $e');
    }
  }

  /// Check if notifications are enabled
  bool isNotificationsEnabled() {
    return getIt<SharedPrefsHelper>().getBool("notificationsEnabled") ??
        true;
  }
}
