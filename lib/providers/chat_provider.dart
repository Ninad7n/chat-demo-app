import 'dart:math';

import 'package:flutter/material.dart';

class ChatProvider extends ChangeNotifier {
  TextEditingController chatController = TextEditingController();
  ScrollController scrollController = ScrollController();

  final List<Map<String, dynamic>> messages = [];

  List<String> wordPool = [
    "lorem",
    "ipsum",
    "dolor",
    "sit",
    "amet",
    "elit",
    "massa",
    "nunc",
    "velit",
    "tincidunt",
    "eget",
    "dictum",
    "hendrerit",
  ];

  void scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void sendMessage() async {
    var msg = {
      "text": chatController.text,
      "time": DateTime.now(),
      "is_me": true,
    };

    messages.add(msg);
    chatController.clear();
    notifyListeners();
    scrollToBottom();
    await Future.delayed(Duration(seconds: 2));
    msg = {
      "text": generateRandomSentence(10 + Random().nextInt(15)),
      "time": DateTime.now(),
      "is_me": false,
    };
    messages.add(msg);
    notifyListeners();
    scrollToBottom();
  }

  void clearChat() {
    messages.clear();
    notifyListeners();
  }

  String generateRandomSentence(int wordCount) {
    final random = Random();

    if (wordPool.isEmpty || wordCount <= 0) return "";

    List<String> picked = List.generate(wordCount, (_) {
      return wordPool[random.nextInt(wordPool.length)];
    });

    String sentence = picked.join(" ");

    sentence =
        "${sentence.substring(0, 1).toUpperCase()}${sentence.substring(1)}.";

    return sentence;
  }
}
