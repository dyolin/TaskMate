import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
    static final NotificationService _instance = NotificationService._internal();
    factory NotificationService() => _instance;
    NotificationService._internal();

    final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    
    FirebaseMessaging? _firebaseMessaging;

    Future<void> initialize() async {
        await _initializeLocalNotifications();
        await _initializeFirebaseMessaging();
    }

    Future<void> _initializeLocalNotifications() async {
        const AndroidInitializationSettings initializationSettingsAndroid =
            AndroidInitializationSettings('@mipmap/ic_launcher');

        const InitializationSettings initializationSettings =
            InitializationSettings(
                android: initializationSettingsAndroid,
            );

        await _flutterLocalNotificationsPlugin.initialize(
            initializationSettings,
            onDidReceiveNotificationResponse: _onNotificationTapped,
        );

        // Request notification permissions for Android 13+
        await _flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
            ?.requestNotificationsPermission();
    }

    Future<void> _initializeFirebaseMessaging() async {
        try {
            _firebaseMessaging = FirebaseMessaging.instance;

            // Request permission
            NotificationSettings settings = await _firebaseMessaging!.requestPermission(
                alert: true,
                badge: true,
                sound: true,
            );

            if (settings.authorizationStatus == AuthorizationStatus.authorized) {
                print('User granted permission');
                
                // Get FCM token
                String? token = await _firebaseMessaging!.getToken();
                
                if (kDebugMode) {
                    print('FCM Token: $token');
                }

                // Handle foreground messages
                FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

                // Handle background messages
                FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);

                // Handle notification opened from terminated state
                FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationOpenedApp);

                // Handle notification when app is opened from terminated state
                RemoteMessage? initialMessage = await _firebaseMessaging!.getInitialMessage();
                
                if (initialMessage != null) {
                    _handleNotificationOpenedApp(initialMessage);
                }
            } else {
                print('User declined or has not accepted permission');
            }
        } catch (e) {
            print('Error initializing Firebase Messaging: $e');
        }
    }

    void _handleForegroundMessage(RemoteMessage message) {
        print('Got a message whilst in the foreground!');
        print('Message data: ${message.data}');

        if (message.notification != null) {
            showLocalNotification(
                title: message.notification!.title ?? 'New Message',
                body: message.notification!.body ?? 'You have a new message',
            );
        }
    }

    void _handleNotificationOpenedApp(RemoteMessage message) {
        print('A new onMessageOpenedApp event was published!');
        print('Message data: ${message.data}');
        // Handle navigation or other actions when notification is tapped
    }

    void _onNotificationTapped(NotificationResponse notificationResponse) {
        print('Notification tapped: ${notificationResponse.payload}');
        // Handle local notification tap
    }

    Future<void> showLocalNotification({
        required String title,
        required String body,
        String? payload,
    }) async {
        const AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
            'todo_channel',
            'Todos Notifications',
            channelDescription: 'Notifications for todos app',
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
        );

        const NotificationDetails platformChannelSpecifics = NotificationDetails(
            android: androidPlatformChannelSpecifics,
        );

        await _flutterLocalNotificationsPlugin.show(
            DateTime.now().millisecondsSinceEpoch.remainder(100000),
            title,
            body,
            platformChannelSpecifics,
            payload: payload,
        );
    }

    Future<void> showNoteAddedNotification() async {
        await showLocalNotification(
            title: 'Catatan Baru',
            body: 'Catatan baru telah berhasil ditambahkan!',
            payload: 'note_added',
        );
    }
}

// Top-level function for handling background messages
@pragma('vm:entry-point')
Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    print('Handling a background message: ${message.messageId}');
    print('Message data: ${message.data}');
    
    // Handle background message
    // Note: You can't show UI in background handler
}
