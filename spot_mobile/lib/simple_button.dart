import 'package:flutter/material.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class SimpleButton extends StatefulWidget {
  const SimpleButton({super.key});

  @override
  State<SimpleButton> createState() => _SimpleButtonState();
}

class _SimpleButtonState extends State<SimpleButton> {
  final String broker = '192.168.1.45'; 
  final String clientIdentifier = 'flutter_mobile_client';
  MqttServerClient? client;

  @override
  void initState() {
    super.initState();
    _setupMqtt();
  }

Future<void> _setupMqtt() async {
  // Use a temporary variable to avoid 'late' initialization crashes
  final newClient = MqttServerClient(broker, clientIdentifier);
  
  // ADD THIS LINE:
  newClient.logging(on: true); // Enable logs to see EXACTLY where it hangs
  newClient.setProtocolV311(); // Force 3.1.1
  
  newClient.keepAlivePeriod = 20;
  newClient.connectTimeoutPeriod = 5000;
  
  try {
      print("Attempting to connect to $broker...");
      await newClient.connect();

      if (newClient.connectionStatus?.state == MqttConnectionState.connected) {
        setState(() {
          client = newClient;
        });
        print("Connected!");
      }
    } catch (e) {
      print("Connection failed, but UI stays alive: $e");
    }
  }
  
  // 1. This is your "Sticky Note" (The State)
  bool _isSwitchedOn = false;

  void _toggleState() {
    // 1. Guard Clause: If client is null, don't even try to send
    if (client == null) {
      print("Cannot send: MQTT Client is not initialized.");
      return; 
    }

    setState(() {
      _isSwitchedOn = !_isSwitchedOn;
    });

    final String payload = _isSwitchedOn ? "ON" : "OFF";
    final builder = MqttClientPayloadBuilder();
    builder.addString(payload);

    // 2. Use the '!' operator ONLY after you've checked it's not null
    // OR use the safe call operator: client?.publishMessage(...)
    client!.publishMessage('house/ssr/relay1', MqttQos.atMostOnce, builder.payload!);
    
    print("Successfully sent: $payload");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Show loader while connecting, then show your custom button
        child: (client == null) 
            ? const CircularProgressIndicator() 
            : SwitchButton(
                isOn: _isSwitchedOn, 
                onTap: _toggleState, // Passing the function name
              ),
      ),
    );
  }
}

class SwitchButton extends StatelessWidget {
  final bool isOn;
  final VoidCallback onTap; // This is the "Wire" back to the logic

  const SwitchButton({
    super.key, 
    required this.isOn, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 80,
      child: ElevatedButton(
        onPressed: onTap, // Call the function passed from parent
        style: ElevatedButton.styleFrom(
          backgroundColor: isOn ? Colors.green : Colors.red,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(
          isOn ? 'ON' : 'OFF', 
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}