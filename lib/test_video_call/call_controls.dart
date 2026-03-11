import 'package:flutter/material.dart';

class CallControls extends StatelessWidget {
  final VoidCallback onEndCall;
  final VoidCallback onSwitchCamera;
  final VoidCallback onToggleMute;
  final bool isMuted;

  const CallControls({
    super.key,
    required this.onEndCall,
    required this.onSwitchCamera,
    required this.onToggleMute,
    required this.isMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.blue,
            onPressed: onSwitchCamera,
            child: const Icon(Icons.cameraswitch),
          ),
          FloatingActionButton(
            backgroundColor: Colors.red,
            onPressed: onEndCall,
            child: const Icon(Icons.call_end),
          ),
          FloatingActionButton(
            backgroundColor: Colors.grey,
            onPressed: onToggleMute,
            child: Icon(isMuted ? Icons.mic_off : Icons.mic),
          ),
        ],
      ),
    );
  }
}