/// 💬 Chat Screen — Main conversation interface with ANNA
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    context.read<ChatProvider>().sendMessage(text);
    _controller.clear();

    // Scroll to bottom after a short delay
    Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnnaTheme.darkBg,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: Consumer<ChatProvider>(
              builder: (context, chat, _) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _scrollToBottom();
                });

                return ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(top: 16, bottom: 16),
                  itemCount: chat.messages.length,
                  itemBuilder: (context, index) {
                    return ChatBubble(message: chat.messages[index]);
                  },
                );
              },
            ),
          ),

          // Input area
          _buildInputArea(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AnnaTheme.darkBg,
      elevation: 0,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ANNA avatar
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AnnaTheme.primaryCyan, Color(0xFF0091EA)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AnnaTheme.primaryCyan.withValues(alpha: 0.4),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: Text('🤖', style: TextStyle(fontSize: 20)),
            ),
          )
              .animate(
                onPlay: (c) => c.repeat(reverse: true),
              )
              .scaleXY(begin: 1.0, end: 1.08, duration: 2000.ms),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'A.N.N.A.',
                style: TextStyle(
                  color: AnnaTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              Consumer<ChatProvider>(
                builder: (context, chat, _) {
                  return Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: chat.isServerOnline
                              ? AnnaTheme.success
                              : AnnaTheme.warning,
                          boxShadow: [
                            BoxShadow(
                              color: (chat.isServerOnline
                                      ? AnnaTheme.success
                                      : AnnaTheme.warning)
                                  .withValues(alpha: 0.5),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        chat.isServerOnline ? 'Online' : 'Offline',
                        style: TextStyle(
                          color: chat.isServerOnline
                              ? AnnaTheme.success
                              : AnnaTheme.warning,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.delete_outline, color: AnnaTheme.textMuted),
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                backgroundColor: AnnaTheme.cardBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: AnnaTheme.primaryCyan.withValues(alpha: 0.1),
                  ),
                ),
                title: const Text('Clear Chat?',
                    style: TextStyle(color: AnnaTheme.textPrimary)),
                content: const Text('Ellaa messages um delete aagum boss!',
                    style: TextStyle(color: AnnaTheme.textSecondary)),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Cancel',
                        style: TextStyle(color: AnnaTheme.textMuted)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ChatProvider>().clearChat();
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AnnaTheme.primaryRed,
                    ),
                    child: const Text('Clear',
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 8,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: AnnaTheme.darkSurface,
        border: Border(
          top: BorderSide(
            color: AnnaTheme.primaryCyan.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: Row(
        children: [
          // Text input
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AnnaTheme.cardBg,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AnnaTheme.primaryCyan.withValues(alpha: 0.1),
                ),
              ),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                style: const TextStyle(
                  color: AnnaTheme.textPrimary,
                  fontSize: 15,
                ),
                decoration: const InputDecoration(
                  hintText: 'Sollunga boss... 😎',
                  hintStyle: TextStyle(color: AnnaTheme.textMuted),
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                maxLines: null,
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Send button
          Consumer<ChatProvider>(
            builder: (context, chat, _) {
              return GestureDetector(
                onTap: chat.isLoading ? null : _sendMessage,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: chat.isLoading
                        ? LinearGradient(
                            colors: [
                              AnnaTheme.textMuted.withValues(alpha: 0.3),
                              AnnaTheme.textMuted.withValues(alpha: 0.2),
                            ],
                          )
                        : AnnaTheme.primaryGradient,
                    boxShadow: chat.isLoading
                        ? []
                        : [
                            BoxShadow(
                              color:
                                  AnnaTheme.primaryCyan.withValues(alpha: 0.4),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                  ),
                  child: Icon(
                    chat.isLoading ? Icons.hourglass_empty : Icons.send_rounded,
                    color: chat.isLoading
                        ? AnnaTheme.textMuted
                        : AnnaTheme.darkBg,
                    size: 22,
                  ),
                )
                    .animate(
                      target: chat.isLoading ? 1 : 0,
                      onPlay: (c) {
                        if (chat.isLoading) c.repeat();
                      },
                    )
                    .rotate(
                      begin: 0,
                      end: 1,
                      duration: 1500.ms,
                    ),
              );
            },
          ),
        ],
      ),
    );
  }
}
