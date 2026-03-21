/// 💬 Chat Provider — State management for ANNA chat
import 'package:flutter/material.dart';
import '../models/message.dart';
import '../services/ai_service.dart';

class ChatProvider extends ChangeNotifier {
  final List<Message> _messages = [];
  bool _isLoading = false;
  bool _isServerOnline = false;

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;
  bool get isServerOnline => _isServerOnline;

  ChatProvider() {
    // Add ANNA's welcome message
    _messages.add(Message.anna(
      'Vanakkam boss! 🤖 Naan A.N.N.A. — un personal AI assistant!\n\n'
      'Iron Man kitta J.A.R.V.I.S. irukku, unakku naan iruken! 😎\n\n'
      'Enna venum sollunga boss!',
    ));
    _checkServerHealth();
  }

  Future<void> _checkServerHealth() async {
    _isServerOnline = await AiService.checkHealth();
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Add user message
    _messages.add(Message.user(text));
    notifyListeners();

    // Show loading
    _isLoading = true;
    _messages.add(Message.loading());
    notifyListeners();

    // Get ANNA's response
    final response = await AiService.sendMessage(text);

    // Remove loading message
    _messages.removeWhere((m) => m.isLoading);

    // Add ANNA's response
    _messages.add(Message.anna(
      response['text'] ?? 'Boss, response varale 😅',
      command: response['command'] as Map<String, dynamic>?,
      intent: response['intent'] as String?,
    ));

    _isLoading = false;
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    _messages.add(Message.anna(
      'Chat clear pannitchen boss! 🔄 Fresh ah start pannurom! Sollunga enna pannanum? 😎',
    ));
    AiService.resetConversation();
    notifyListeners();
  }
}
