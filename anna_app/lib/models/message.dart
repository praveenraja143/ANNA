/// 💬 Message Model for ANNA chat
class Message {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final Map<String, dynamic>? command;
  final String? intent;
  final bool isLoading;

  Message({
    required this.id,
    required this.text,
    required this.isUser,
    DateTime? timestamp,
    this.command,
    this.intent,
    this.isLoading = false,
  }) : timestamp = timestamp ?? DateTime.now();

  factory Message.user(String text) {
    return Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
    );
  }

  factory Message.anna(String text, {Map<String, dynamic>? command, String? intent}) {
    return Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: false,
      command: command,
      intent: intent,
    );
  }

  factory Message.loading() {
    return Message(
      id: 'loading',
      text: '',
      isUser: false,
      isLoading: true,
    );
  }
}
