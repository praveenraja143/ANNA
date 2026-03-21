/// 🏠 Home Screen — ANNA Dashboard with animated avatar and quick actions
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../core/theme.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnnaTheme.darkBg,
      body: _currentIndex == 0 ? _buildHomePage() : const ChatScreen(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHomePage() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // ANNA Animated Avatar
            _buildAnnaAvatar(),

            const SizedBox(height: 24),

            // ANNA Name with glow
            Text(
              'A.N.N.A.',
              style: TextStyle(
                color: AnnaTheme.primaryCyan,
                fontSize: 36,
                fontWeight: FontWeight.w800,
                letterSpacing: 4,
                shadows: [
                  Shadow(
                    color: AnnaTheme.primaryCyan.withValues(alpha: 0.5),
                    blurRadius: 20,
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),

            const SizedBox(height: 4),
            Text(
              'Advanced Neural Network Assistant',
              style: TextStyle(
                color: AnnaTheme.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                letterSpacing: 1.5,
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 24),

            // Animated greeting text
            SizedBox(
              height: 30,
              child: AnimatedTextKit(
                repeatForever: true,
                pause: const Duration(seconds: 2),
                animatedTexts: [
                  TypewriterAnimatedText(
                    'Sollunga boss! 😎',
                    textStyle: const TextStyle(
                      color: AnnaTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    speed: const Duration(milliseconds: 80),
                  ),
                  TypewriterAnimatedText(
                    'Enna help venum? 🤔',
                    textStyle: const TextStyle(
                      color: AnnaTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    speed: const Duration(milliseconds: 80),
                  ),
                  TypewriterAnimatedText(
                    'Ready ah iruken boss! 💪',
                    textStyle: const TextStyle(
                      color: AnnaTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    speed: const Duration(milliseconds: 80),
                  ),
                  TypewriterAnimatedText(
                    'Ithu vera level! 🔥',
                    textStyle: const TextStyle(
                      color: AnnaTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    speed: const Duration(milliseconds: 80),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // Quick Actions Grid
            _buildSectionTitle('⚡ Quick Actions'),
            const SizedBox(height: 12),
            _buildQuickActions(),

            const SizedBox(height: 28),

            // Chat Button
            _buildChatButton(),

            const SizedBox(height: 28),

            // Status Cards
            _buildSectionTitle('📊 System Status'),
            const SizedBox(height: 12),
            _buildStatusCards(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAnnaAvatar() {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            Color(0xFF00D4FF),
            Color(0xFF0091EA),
            Color(0xFF060B14),
          ],
          stops: [0.0, 0.4, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: AnnaTheme.primaryCyan.withValues(alpha: 0.3),
            blurRadius: 40,
            spreadRadius: 10,
          ),
          BoxShadow(
            color: AnnaTheme.primaryCyan.withValues(alpha: 0.1),
            blurRadius: 80,
            spreadRadius: 20,
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AnnaTheme.darkBg,
          border: Border.all(
            color: AnnaTheme.primaryCyan.withValues(alpha: 0.5),
            width: 2,
          ),
        ),
        child: const Center(
          child: Text(
            '🤖',
            style: TextStyle(fontSize: 56),
          ),
        ),
      ),
    )
        .animate(
          onPlay: (c) => c.repeat(reverse: true),
        )
        .scaleXY(
          begin: 1.0,
          end: 1.05,
          duration: 3000.ms,
          curve: Curves.easeInOut,
        );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: AnnaTheme.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      _QuickAction('📞', 'Call', AnnaTheme.primaryRed),
      _QuickAction('💬', 'SMS', AnnaTheme.success),
      _QuickAction('📸', 'Camera', AnnaTheme.gold),
      _QuickAction('📍', 'Location', AnnaTheme.primaryCyan),
      _QuickAction('🔦', 'Torch', AnnaTheme.warning),
      _QuickAction('🌤️', 'Weather', Color(0xFF64B5F6)),
      _QuickAction('📅', 'Calendar', Color(0xFFAB47BC)),
      _QuickAction('🔋', 'Battery', AnnaTheme.success),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return GestureDetector(
          onTap: () {
            // Navigate to chat and send the command
            setState(() => _currentIndex = 1);
          },
          child: Container(
            decoration: BoxDecoration(
              color: AnnaTheme.cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: action.color.withValues(alpha: 0.15),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(action.icon, style: const TextStyle(fontSize: 28)),
                const SizedBox(height: 6),
                Text(
                  action.label,
                  style: TextStyle(
                    color: AnnaTheme.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          )
              .animate(delay: (index * 80).ms)
              .fadeIn()
              .scaleXY(begin: 0.8, end: 1.0),
        );
      },
    );
  }

  Widget _buildChatButton() {
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = 1),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: AnnaTheme.primaryGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AnnaTheme.primaryCyan.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_rounded, color: AnnaTheme.darkBg, size: 24),
            SizedBox(width: 12),
            Text(
              'Chat with ANNA',
              style: TextStyle(
                color: AnnaTheme.darkBg,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(width: 8),
            Text('🤖', style: TextStyle(fontSize: 20)),
          ],
        ),
      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
    );
  }

  Widget _buildStatusCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatusCard(
            '🧠',
            'AI Engine',
            'Gemini 2.0',
            AnnaTheme.primaryCyan,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatusCard(
            '📡',
            'Server',
            'Phase 1',
            AnnaTheme.success,
          ),
        ),
      ],
    ).animate().fadeIn(delay: 600.ms);
  }

  Widget _buildStatusCard(
      String icon, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AnnaTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: AnnaTheme.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AnnaTheme.darkSurface,
        border: Border(
          top: BorderSide(
            color: AnnaTheme.primaryCyan.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AnnaTheme.primaryCyan,
        unselectedItemColor: AnnaTheme.textMuted,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            activeIcon: Icon(Icons.chat_bubble_rounded),
            label: 'Chat',
          ),
        ],
      ),
    );
  }
}

class _QuickAction {
  final String icon;
  final String label;
  final Color color;

  _QuickAction(this.icon, this.label, this.color);
}
