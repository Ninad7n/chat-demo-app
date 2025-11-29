import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:maanicare_chat/providers/chat_provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChatProvider chatProvider = ChatProvider();
  @override
  void initState() {
    super.initState();
    chatProvider.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("John ", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              chatProvider.clearChat();
            },
            icon: Icon(Icons.replay_outlined, color: Colors.white38),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 12,
        ),
        child: Container(
          decoration: BoxDecoration(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              spacing: 12,
              children: [
                Icon(Icons.add, color: Colors.white38, size: 30),
                Expanded(
                  child: TextField(
                    style: TextStyle(fontSize: 14, color: Colors.white),
                    controller: chatProvider.chatController,
                    maxLines: 8,
                    minLines: 1,
                    inputFormatters: [LengthLimitingTextInputFormatter(500)],
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      focusColor: Colors.white38,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(color: Colors.white38),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(40),
                        borderSide: BorderSide(color: Colors.white38),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    chatProvider.sendMessage();
                  },
                  child: Icon(Icons.send, color: Colors.white38, size: 30),
                ),
              ],
            ),
          ),
        ),
      ),
      body: chatProvider.messages.isEmpty
          ? SizedBox()
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: SingleChildScrollView(
                  controller: chatProvider.scrollController,
                  child: Column(
                    children: chatProvider.messages.map((e) {
                      var isMe = e['is_me'];
                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: isMe ? 0 : 100,
                              left: isMe ? 100 : 0,
                            ),
                            child: Container(
                              constraints: BoxConstraints(
                                maxWidth: size.width / 0.2,
                                minHeight: 30,
                              ),
                              decoration: BoxDecoration(
                                color: isMe ? Colors.blue : Colors.white12,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                  topRight: Radius.circular(8),
                                  bottomLeft: Radius.circular(isMe ? 8 : 0),
                                  bottomRight: Radius.circular(!isMe ? 8 : 0),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: IntrinsicWidth(
                                  child: Column(
                                    children: [
                                      Align(
                                        alignment: !isMe
                                            ? Alignment.centerRight
                                            : Alignment.centerLeft,
                                        child: Text(
                                          e["text"],
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                      Align(
                                        alignment: isMe
                                            ? Alignment.centerRight
                                            : Alignment.centerLeft,
                                        child: Text(
                                          DateFormat(
                                            "hh:mm a",
                                          ).format(e["time"]),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
    );
  }
}
