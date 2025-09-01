import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:websocket/mvvm/socket_controller.dart';

class SocketScreen extends StatelessWidget {
  final SocketController controller = Get.put(SocketController());
  final TextEditingController messageController = TextEditingController();
  final TextEditingController chatTitleController = TextEditingController();

  SocketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Socket.IO Bible Chat Demo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Connection Status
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

            // Connection Buttons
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

            // Chat Boxes
            Obx(() => Container(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: controller.chatBoxes.length + 1,
                itemBuilder: (context, index) {
                  if (index == controller.chatBoxes.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: ElevatedButton(
                        onPressed: () {
                          chatTitleController.clear();
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Create New Chat"),
                              content: TextField(
                                controller: chatTitleController,
                                decoration: const InputDecoration(
                                  labelText: "Chat Title",
                                  hintText: "Enter chat title",
                                ),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    controller.createChat(
                                        chatTitleController.text.isEmpty
                                            ? "Bible Chat"
                                            : chatTitleController.text);
                                    Navigator.pop(context);
                                  },
                                  child: const Text("Create"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text("New Chat"),
                      ),
                    );
                  }
                  final chatBox = controller.chatBoxes[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: GestureDetector(
                      onTap: () => controller.joinChat(chatBox.id),
                      child: Chip(
                        label: Text(chatBox.title),
                        backgroundColor:
                        controller.currentChatBoxId.value == chatBox.id
                            ? Colors.blue.shade100
                            : null,
                        deleteIcon: const Icon(Icons.delete, size: 18),
                        onDeleted: () => controller.deleteChat(chatBox.id),
                      ),
                    ),
                  );
                },
              ),
            )),

            const SizedBox(height: 20),

            // Message Input
            Obx(() => TextField(
              controller: messageController,
              enabled: controller.isConnected.value &&
                  controller.currentChatBoxId.value.isNotEmpty,
              decoration: InputDecoration(
                labelText: "Message",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: controller.isConnected.value &&
                      controller.currentChatBoxId.value.isNotEmpty
                      ? () {
                    controller.sendMessage(messageController.text);
                    messageController.clear();
                  }
                      : null,
                ),
              ),
            )),

            const SizedBox(height: 20),

            // AI Thinking Indicator
            Obx(() => controller.isAIThinking.value
                ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                controller.thinkingMessage.value,
                style: TextStyle(
                    color: Colors.blue.shade800, fontStyle: FontStyle.italic),
              ),
            )
                : const SizedBox.shrink()),

            // Messages
            Expanded(
              child: Obx(() => ListView.builder(
                itemCount: controller.messages.length,
                itemBuilder: (context, index) {
                  final message = controller.messages[index];
                  return ListTile(
                    dense: true,
                    title: Text(
                      "${message.messageType == 'user' ? 'You' : 'AI'}: ${message.message ?? ''}",
                      style: TextStyle(
                        fontWeight: message.isRead == false &&
                            message.messageType == 'ai'
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    // subtitle: Text(
                    //   message.sentAt != null
                    //       ? DateTime.fromMillisecondsSinceEpoch(message.sentAt!)
                    //       .toString()
                    //       : "",
                    // ),
                  );
                },
              )),
            ),

            // Clear Messages Button
            Obx(() => controller.messages.isNotEmpty
                ? ElevatedButton(
              onPressed: () => controller.messages.clear(),
              child: const Text("Clear Messages"),
            )
                : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}