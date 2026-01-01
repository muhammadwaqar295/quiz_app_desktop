import 'package:flutter/material.dart';
import '../constants/design_system.dart';
import '../core/repositories/service_locator.dart';
import 'quiz_screen.dart';
import 'profile_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late String _userName = '';
  late String _userEmail = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _loadUserData();

    // Staggered animation start
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        _fadeController.forward();
        _slideController.forward();
      }
    });
  }

  Future<void> _loadUserData() async {
    try {
      final user = authRepository.getCurrentUser();
      if (user != null && mounted) {
        setState(() {
          _userName = user.displayName ?? 'User';
          _userEmail = user.email ?? '';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A2332),
        title: Text('Logout', style: AppDesign.heading3),
        content: Text(
          'Are you sure you want to logout?',
          style: AppDesign.bodyRegular,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancel',
              style: AppDesign.label.copyWith(color: AppDesign.accentCyan),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'Logout',
              style: AppDesign.label.copyWith(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed ?? false) {
      try {
        await authRepository.signOut();
        if (mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Logout failed', style: AppDesign.bodySmall),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E14),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          return Column(
            children: [
              _buildTopNavBar(context, isMobile),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 28,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildPremiumHeroSection(context),
                        const SizedBox(height: 20),
                        _buildPremiumStatsSection(context),
                        const SizedBox(height: 20),
                        _buildPremiumActionsSection(context),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Top Navigation Bar - Minimal
  Widget _buildTopNavBar(BuildContext context, bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A2332),
        border: Border(
          bottom: BorderSide(color: const Color(0xFF06B6D4).withOpacity(0.2)),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 24,
        vertical: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(child: Text('Q', style: AppDesign.heading3)),
              ),
              const SizedBox(width: 8),
              if (!isMobile) Text('QuizHub', style: AppDesign.heading2),
            ],
          ),
          if (!isMobile)
            Row(
              children: [
                _buildNavItem('Home', true),
                const SizedBox(width: 28),
                _buildNavItem('Quizzes', false),
              ],
            ),
          _buildUserMenu(context),
        ],
      ),
    );
  }

  Widget _buildUserMenu(BuildContext context) {
    final initial = _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

    return PopupMenuButton<String>(
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: const Color(0xFF1A2332),
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _userName,
                style: AppDesign.heading3.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _userEmail,
                style: AppDesign.label.copyWith(
                  color: AppDesign.textGrey,
                  fontSize: 11,
                ),
              ),
              Divider(color: AppDesign.accentCyan.withOpacity(0.2), height: 12),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person, color: AppDesign.accentCyan, size: 18),
              const SizedBox(width: 8),
              Text('View Profile', style: AppDesign.label),
            ],
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          },
        ),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: Colors.red, size: 18),
              const SizedBox(width: 8),
              Text(
                'Logout',
                style: AppDesign.label.copyWith(color: Colors.red),
              ),
            ],
          ),
          onTap: _handleLogout,
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF06B6D4).withOpacity(0.12),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFF06B6D4).withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Text(
                  initial,
                  style: AppDesign.label.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            if (MediaQuery.of(context).size.width >= 600) ...[
              const SizedBox(width: 5),
              Text(
                _isLoading ? 'User' : _userName.split(' ')[0],
                style: AppDesign.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(width: 4),
            Icon(Icons.expand_more, size: 14, color: AppDesign.accentCyan),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String label, bool isActive) {
    return Text(
      label,
      style: AppDesign.label.copyWith(
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        color: isActive ? AppDesign.accentCyan : AppDesign.textGrey,
      ),
    );
  }

  /// Premium Hero Section - Compact
  Widget _buildPremiumHeroSection(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0, end: 1).animate(_fadeController),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.4),
          end: Offset.zero,
        ).animate(_slideController),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF06B6D4).withOpacity(0.15),
                const Color(0xFF8B5CF6).withOpacity(0.08),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF06B6D4).withOpacity(0.25),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF06B6D4).withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF06B6D4).withOpacity(0.3),
                      Color(0xFF0891B2).withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF06B6D4).withOpacity(0.4),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '✨ Welcome',
                      style: AppDesign.label.copyWith(
                        color: AppDesign.accentCyan,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Master Your Knowledge',
                style: AppDesign.heading1.copyWith(height: 1.2),
              ),
              const SizedBox(height: 6),
              Text(
                'Challenge yourself with expertly crafted quizzes',
                style: AppDesign.bodySmall.copyWith(height: 1.4),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuizScreen()),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF06B6D4).withOpacity(0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 11,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.play_circle_filled,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Start Quiz',
                        style: AppDesign.label.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Premium Stats Section - Compact
  Widget _buildPremiumStatsSection(BuildContext context) {
    final stats = [
      {
        'label': 'Completed',
        'value': '12',
        'icon': Icons.assignment_turned_in,
        'color': const Color(0xFF06B6D4),
        'progress': 0.6,
      },
      {
        'label': 'Score',
        'value': '85%',
        'icon': Icons.star_rounded,
        'color': const Color(0xFFF59E0B),
        'progress': 0.85,
      },
      {
        'label': 'Rank',
        'value': '#127',
        'icon': Icons.emoji_events,
        'color': const Color(0xFF10B981),
        'progress': 0.45,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your Statistics',
          style: AppDesign.heading2.copyWith(letterSpacing: 0.2),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: stats.map((stat) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _buildCompactStatCard(
                  stat['label'] as String,
                  stat['value'] as String,
                  stat['icon'] as IconData,
                  stat['color'] as Color,
                  stat['progress'] as double,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCompactStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
    double progress,
  ) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.12), color.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppDesign.heading3.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppDesign.label.copyWith(color: AppDesign.textMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 2,
              backgroundColor: Colors.white10,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  /// Premium Quick Actions Section - Compact
  Widget _buildPremiumActionsSection(BuildContext context) {
    final actions = [
      {
        'label': 'Leaderboard',
        'description': 'Top Performers',
        'icon': Icons.trending_up,
        'color': const Color(0xFF8B5CF6),
        'onTap': () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Leaderboard coming soon!',
              style: AppDesign.bodySmall,
            ),
            backgroundColor: const Color(0xFF8B5CF6),
            duration: const Duration(seconds: 2),
          ),
        ),
      },
      {
        'label': 'My Profile',
        'description': 'View Stats',
        'icon': Icons.person_rounded,
        'color': const Color(0xFF10B981),
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        },
      },
      {
        'label': 'Achievements',
        'description': 'Earn Badges',
        'icon': Icons.emoji_events,
        'color': const Color(0xFFF59E0B),
        'onTap': () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Achievements coming soon!',
              style: AppDesign.bodySmall,
            ),
            backgroundColor: const Color(0xFFF59E0B),
            duration: const Duration(seconds: 2),
          ),
        ),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: AppDesign.heading2.copyWith(letterSpacing: 0.2),
        ),
        const SizedBox(height: 12),
        Column(
          children: List.generate(actions.length, (index) {
            final action = actions[index];
            return Padding(
              padding: EdgeInsets.only(
                bottom: index < actions.length - 1 ? 10 : 0,
              ),
              child: _buildCompactActionCard(
                action['label'] as String,
                action['description'] as String,
                action['icon'] as IconData,
                action['color'] as Color,
                action['onTap'] as VoidCallback,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildCompactActionCard(
    String label,
    String description,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.1), color.withOpacity(0.04)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.2), color.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, color: color, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppDesign.label.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    description,
                    style: AppDesign.label.copyWith(color: AppDesign.textMuted),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_rounded,
              color: color.withOpacity(0.6),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
