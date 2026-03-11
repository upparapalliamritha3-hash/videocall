import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';

import 'agora_service.dart';
import 'call_controls.dart';

class VideoCallPage extends StatefulWidget {
  const VideoCallPage({super.key});

  @override
  State<VideoCallPage> createState() => _VideoCallPageState();
}

class _VideoCallPageState extends State<VideoCallPage> {
  final AgoraService _agoraService = AgoraService();

  int? _remoteUid;
  bool _isInitialized = false;
  bool _isMuted = false;

  final String appId = "3ac5af9d63254548bdb628f10b0b53f6";
  final String token = "007eJxTYBDl23voDOdbz6+Rd9VNOQQ8mjRnNce3pDX9t3qfLfNFrUOBwTgx2TQxzTLFzNjI1MTUxCIpJcnMyCLN0CDJIMnUOM2M23xpZkMgI0O9+mkGRigE8VkZ0vNT8pMZGADxph3v";
  final String channelName = "test_channel";

  @override
  void initState() {
    super.initState();
    _startCall();
  }

  Future<void> _startCall() async {
    await _requestPermissions();

    await _agoraService.initialize(
      appId: appId,
      onUserJoined: (uid) {
        setState(() => _remoteUid = uid);
      },
      onUserOffline: (uid) {
        setState(() => _remoteUid = null);
      },
    );

    await _agoraService.joinChannel(
      token: token,
      channelName: channelName,
    );
    setState(() => _isInitialized = true);
  }

  Future<void> _requestPermissions() async {
    await Permission.camera.request();
    await Permission.microphone.request();
  }

  @override
  void dispose() {
    _agoraService.leaveChannel();
    _agoraService.dispose();
    super.dispose();
  }

@override
Widget build(BuildContext context) {
  if (!_isInitialized) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  return Scaffold(
    body: Stack(
      children: [
        _buildRemoteVideo(),
        _buildLocalPreview(),
        CallControls(
          isMuted: _isMuted,
          onEndCall: () => Navigator.pop(context),
          onSwitchCamera: _agoraService.switchCamera,
          onToggleMute: () {
            setState(() => _isMuted = !_isMuted);
            _agoraService.toggleMute(_isMuted);
          },
        ),
      ],
    ),
  );
}

  Widget _buildRemoteVideo() {
    if (_remoteUid != null) {
      return AgoraVideoView(
        controller: VideoViewController.remote(
          rtcEngine: _agoraService.engine,
          canvas: VideoCanvas(uid: _remoteUid),
          connection: RtcConnection(channelId: channelName),
        ),
      );
    } else {
      return const Center(
        child: Text("Waiting for remote user..."),
      );
    }
  }

  Widget _buildLocalPreview() {
    return Positioned(
      top: 40,
      right: 20,
      width: 120,
      height: 160,
      child: AgoraVideoView(
        controller: VideoViewController(
          rtcEngine: _agoraService.engine,
          canvas: const VideoCanvas(uid: 0),
        ),
      ),
    );
  }
}