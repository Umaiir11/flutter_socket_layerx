import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:websocket/mvvm/socket_controller.dart';

class SocketScreen extends StatelessWidget {
  final SocketController controller = Get.put(SocketController());

  SocketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Socket.IO LayerX Demo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: controller.connectionStatus.value == "Connected"
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "Status: ${controller.connectionStatus.value}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: controller.connectionStatus.value == "Connected"
                      ? Colors.green.shade800
                      : Colors.red.shade800,
                ),
              ),
            )),

            const SizedBox(height: 20),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: controller.connect,
                  child: const Text("Connect"),
                ),
                ElevatedButton(
                  onPressed: controller.disconnect,
                  child: const Text("Disconnect"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Obx(() => ElevatedButton(
              onPressed: controller.isConnected.value ? controller.sendMessage : null,
              child: const Text("Send Test Message"),
            )),

            const SizedBox(height: 20),

            // Messages
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    dense: true,
                    title: Text(controller.messages[index]),
                  );
                },
              )),
            ),

            if (controller.messages.isNotEmpty)
              ElevatedButton(
                onPressed: () => controller.messages.clear(),
                child: const Text("Clear Messages"),
              ),
          ],
        ),
      ),
    );
  }
}