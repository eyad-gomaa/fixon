import 'dart:async';
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PusherHelper {
  PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
  ApiService apiService;
  PusherHelper({required this.apiService});
  late StreamController<PusherEvent> _roomEventsController;
  Stream<PusherEvent> get roomEventsStream => _roomEventsController.stream;

  Stream<PusherEvent> listenToEvent(String eventName) {
    return _roomEventsController.stream.where(
      (event) => event.eventName == eventName,
    );
  }

  static final apiKey = dotenv.env['PUSHER_APP_KEY']!;
  static final apiCluster = dotenv.env['PUSHER_APP_CLUSTER'] ?? 'eu';
  Future<void> initPusher() async {
    try {
      _roomEventsController = StreamController<PusherEvent>.broadcast();
      await pusher.init(
        maxReconnectionAttempts: 200,
        apiKey: apiKey,
        cluster: apiCluster,
        onConnectionStateChange: onConnectionStateChange,
        onError: onError,
        onSubscriptionSucceeded: onSubscriptionSucceeded,
        onEvent: onEvent,
        onSubscriptionError: onSubscriptionError,
        onMemberAdded: onMemberAdded,
        onMemberRemoved: onMemberRemoved,
        onAuthorizer: onAuthorizer,
      );
      await pusher.connect();
      print("Pusher initialized");
    } catch (e) {
      print("PUSHER ERROR: $e");
    }
  }

  Future<void> subscribeToChannel(String channelName) async {
    await pusher.subscribe(channelName: channelName);
  }

  void onEvent(PusherEvent event) {
    print("Event received: ${event.eventName}");
    print("Event data: ${event.data}");
    try {
      _roomEventsController.add(event);
    } catch (e) {
      print("error adding event to stream $e");
    }
  }

  void onError(String message, int? code, dynamic e) {}

  void onSubscriptionError(String channelName, dynamic error) {
    print("Subscription error on channel: $channelName, Error: $error");
  }

  void onMemberRemoved(String channelName, PusherMember member) {
    print("Member removed from channel $channelName: ${member.userId}");
    _roomEventsController.add(
      PusherEvent(
        eventName: 'member_removed',
        data: member.userInfo,
        channelName: channelName,
      ),
    );
  }

  void onMemberAdded(String channelName, PusherMember member) {
    try {
      _roomEventsController.add(
        PusherEvent(
          eventName: 'member_added',
          data: member.userInfo,
          channelName: channelName,
        ),
      );
      print("Member added to channel $channelName: ${member.userInfo}");
    } on Exception catch (e) {
      print("error parsing user model in add member $e");
    }
  }

  void onConnectionStateChange(String currentState, String? previousState) {
    print("Connection state changed: $currentState");
    if (previousState != null) {}
  }

  void onSubscriptionSucceeded(String channelName, dynamic data) {
    print("Subscription succeeded for channel: $channelName, Data: $data");
    try {} catch (e) {
      print("errrrr: $e");
    }
  }

  Future<dynamic> onAuthorizer(
    String channelName,
    String socketId,
    dynamic options,
  ) async {
    try {
      print("channelName $channelName,,,,, socketId $socketId");
      var result = await apiService.request(
        endPoint: "https://m.mehnaa.com/broadcasting/auth",
        method: RequestMethod.post,
        data: {"socket_id": socketId, "channel_name": channelName},
      );
      print("result body $result");
      return result;
    } on Exception catch (e) {
      print("result body ${e.toString()}");
    }
  }

  Stream<dynamic> listenForEvent(String eventName) async* {
    await for (var event in roomEventsStream) {
      if (event.eventName == eventName) {
        var data = jsonDecode(event.data);
        print("daaaata $data");
        yield data;
      }
    }
  }

  Future<void> dispose() async {
    await pusher.disconnect();
  }

  int? getCurrentUserCount(String channelName) {
    try {
      return pusher.getChannel(channelName)?.members.length;
    } catch (e) {
      print("error getting current user $e");
    }
  }
}
