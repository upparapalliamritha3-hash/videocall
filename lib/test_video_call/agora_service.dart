import 'package:agora_rtc_engine/agora_rtc_engine.dart';

class AgoraService {
  late final RtcEngine engine;

  Future<void> initialize({
    required String appId,
    required Function(int uid) onUserJoined,
    required Function(int uid) onUserOffline,
  }) async {
    engine = createAgoraRtcEngine();
    await engine.initialize(RtcEngineContext(appId: appId));

    await engine.enableVideo();

    engine.registerEventHandler(
      RtcEngineEventHandler(
        onUserJoined: (connection, remoteUid, elapsed) {
          onUserJoined(remoteUid);
        },
        onUserOffline: (connection, remoteUid, reason) {
          onUserOffline(remoteUid);
        },
      ),
    );
  }

  Future<void> joinChannel({
    required String token,
    required String channelName,
  }) async {
    await engine.startPreview();

    await engine.joinChannel(
      token: token,
      channelId: channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  Future<void> leaveChannel() async {
    await engine.leaveChannel();
    await engine.stopPreview();
  }

  Future<void> switchCamera() async {
    await engine.switchCamera();
  }

  Future<void> toggleMute(bool muted) async {
    await engine.muteLocalAudioStream(muted);
  }

  Future<void> dispose() async {
    await engine.release();
  }
}