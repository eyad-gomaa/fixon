import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:fixon/core/networking/api_service.dart';
import 'package:fixon/core/utiles/logger.dart';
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

  static final apiKey = dotenv.env['pusher_key']!;
  static const apiCluster = "eu";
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
      Logger.pusher("Pusher initialized");
    } catch (e) {
      Logger.error("PUSHER ERROR", "Pusher", e);
    }
  }

  Future<void> subscribeToChannel(String channelName) async {
    await pusher.subscribe(channelName: "presence-clan.$channelName");
  }

  void onEvent(PusherEvent event) {
    Logger.pusher("Event received: ${event.eventName}");
    Logger.pusher("Event data: ${event.data}");
    try {
      _roomEventsController.add(event);
    } catch (e) {
      Logger.error("error adding event to stream", "Pusher", e);
    }
  }

  void onError(String message, int? code, dynamic e) {}

  void onSubscriptionError(String channelName, dynamic error) {
    Logger.error(
      "Subscription error on channel: $channelName",
      "Pusher",
      error,
    );
  }

  void onMemberRemoved(String channelName, PusherMember member) {
    Logger.pusher("Member removed from channel $channelName: ${member.userId}");
  }

  void onMemberAdded(String channelName, PusherMember member) {
    try {
      Logger.pusher("Member added to channel $channelName: ${member.userInfo}");
    } on Exception catch (e) {
      Logger.error("error parsing user model in add member", "Pusher", e);
    }
  }

  void onConnectionStateChange(String currentState, String? previousState) {
    Logger.pusher("Connection state changed: $currentState");
    if (previousState != null) {}
  }

  void onSubscriptionSucceeded(String channelName, dynamic data) {
    Logger.pusher(
      "Subscription succeeded for channel: $channelName, Data: $data",
    );
    try {} catch (e) {
      Logger.error("Subscription success error", "Pusher", e);
    }
  }

  Future<dynamic> onAuthorizer(
    String channelName,
    String socketId,
    dynamic options,
  ) async {
    try {
      Logger.pusher("channelName $channelName, socketId $socketId");
      var result = await apiService.post(
        endPoint: "/broadcasting/auth",
        baseUrl: "https://kingdomofsteps.com",
        data: FormData.fromMap({
          "socket_id": socketId,
          "channel_name": channelName,
        }),
      );
      Logger.pusher("result body $result");
      return result;
    } on Exception catch (e) {
      Logger.error("result body error", "Pusher", e);
    }
  }

  Stream<dynamic> listenForEvent(String eventName) async* {
    await for (var event in roomEventsStream) {
      if (event.eventName == eventName) {
        var data = jsonDecode(event.data);
        Logger.pusher("Event data: $data");
        yield data;
      }
    }
  }

  Future<void> dispose() async {
    await pusher.disconnect();
  }
}
