import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_gradients.dart';
import '../constants/app_theme.dart';
import '../constants/design_system.dart';
import '../core/models/score.dart';
import '../core/repositories/service_locator.dart';
import '../screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late String _userName = '';
  late String _userEmail = '';
  int _totalQuizzes = 0;
  int _highestScore = 0;
  double _averageScore = 0;
  List<QuizScore> _userScores = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = authRepository.getCurrentUser();
      if (user != null) {
        final scores = await scoreRepository.getUserScores(user.uid);
        final bestScore = await scoreRepository.getBestScore(user.uid);
        final avgScore = await scoreRepository.getAverageScore(user.uid);

        setState(() {
          _userName = user.displayName ?? 'User';
          _userEmail = user.email ?? '';
          _userScores = scores;
          _totalQuizzes = scores.length;
          _highestScore = bestScore?.score ?? 0;
          _averageScore = avgScore;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handleLogout() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Logout', style: Theme.of(context).textTheme.headlineSmall),
        content: Text(
          'Are you sure you want to logout?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.accentTeal,
                  ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await authRepository.signOut();
              if (mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
            child: Text(
              'Logout',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(
            color: AppColors.accentTeal,
          ),
        ),
      );
    }

    final isMobile = MediaQuery.of(context).size.width < 768;
    final screenWidth = MediaQuery.of(context).size.width;
    final maxWidth = isMobile ? screenWidth : 900.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppTheme.spacingMedium,
              vertical: AppTheme.spacingMedium,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ============ PROFILE HEADER ============
                    _buildProfileHeader(),
                    SizedBox(height: AppTheme.spacingMedium),

                    // ============ STATS CARDS ============
                    _buildStatsSection(isMobile),
                    SizedBox(height: AppTheme.spacingMedium),

                    // ============ PROFILE DETAILS ============
                    _buildProfileDetails(isMobile),
                    SizedBox(height: AppTheme.spacingMedium),

                    // ============ ACHIEVEMENTS ============
                    _buildAchievementsSection(isMobile),
                    SizedBox(height: AppTheme.spacingMedium),

                    // ============ QUICK ACTIONS ============
                    _buildQuickActionsSection(isMobile),
                    if (_userScores.isNotEmpty) SizedBox(height: AppTheme.spacingSmall),

                    // ============ LAST QUIZ ============
                    if (_userScores.isNotEmpty) _buildLastQuizSection(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: EdgeInsets.all(AppTheme.spacingSmall),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            border: Border.all(
              color: AppColors.border.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: AppTheme.shadowsSmall,
          ),
          child: Icon(
            Icons.arrow_back,
            color: AppColors.accentTeal,
            size: 20,
          ),
        ),
      ),
      title: Text(
        'Profile',
        style: Theme.of(context).textTheme.headlineLarge,
      ),
      centerTitle: false,
      actions: [
        GestureDetector(
          onTap: _handleLogout,
          child: Container(
            margin: EdgeInsets.all(AppTheme.spacingSmall),
            padding: EdgeInsets.symmetric(
              horizontal: AppTheme.spacingMedium,
              vertical: AppTheme.spacingSmall,
            ),
            decoration: BoxDecoration(
              color: AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
              border: Border.all(
                color: AppColors.error.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: AppTheme.shadowsSmall,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  color: AppColors.error,
                  size: 18,
                ),
                SizedBox(width: AppTheme.spacingSmall),
                Text(
                  'Logout',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.error,
                      ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: AppTheme.spacingMedium),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.all(AppTheme.spacingMedium),
      decoration: BoxDecoration(
        gradient: AppGradients.cardGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        border: Border.all(
          color: AppColors.border.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: AppTheme.shadowsMedium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circular Avatar with Gradient
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppGradients.secondaryButtonGradient,
              shape: BoxShape.circle,
              boxShadow: [AppTheme.shadowMedium],
            ),
            child: Center(
              child: Text(
                _userName.isNotEmpty ? _userName[0].toUpperCase() : '?',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: AppColors.headingText,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          SizedBox(height: AppTheme.spacingSmall),

          // User Name
          Text(
            _userName,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),

          // User Email
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.email_outlined,
                color: AppColors.accentTeal,
                size: 14,
              ),
              SizedBox(width: 4),
              Text(
                _userEmail,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.bodyText,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Statistics',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 8),
        isMobile
            ? Column(
                children: [
                  _buildStatCard('Total Quizzes', '$_totalQuizzes', Icons.quiz,
                      AppColors.accentTeal),
                  SizedBox(height: AppTheme.spacingMedium),
                  _buildStatCard('Best Score', '$_highestScore', Icons.star,
                      AppColors.accent),
                  SizedBox(height: AppTheme.spacingMedium),
                  _buildStatCard(
                    'Average Score',
                    _averageScore.toStringAsFixed(1),
                    Icons.trending_up,
                    AppColors.primary,
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: _buildStatCard('Total Quizzes', '$_totalQuizzes',
                        Icons.quiz, AppColors.accentTeal),
                  ),
                  SizedBox(width: AppTheme.spacingMedium),
                  Expanded(
                    child: _buildStatCard('Best Score', '$_highestScore',
                        Icons.star, AppColors.accent),
                  ),
                  SizedBox(width: AppTheme.spacingMedium),
                  Expanded(
                    child: _buildStatCard(
                      'Average Score',
                      _averageScore.toStringAsFixed(1),
                      Icons.trending_up,
                      AppColors.primary,
                    ),
                  ),
                ],
              ),
      ],
    );
  }

  Widget _buildStatCard(
      String label, String value, IconData icon, Color accentColor) {
    return Container(
      padding: EdgeInsets.all(AppTheme.spacingMedium),
      decoration: BoxDecoration(
        gradient: AppGradients.cardGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(
          color: AppColors.border.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: AppTheme.shadowsSmall,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius:
                      BorderRadius.circular(AppTheme.radiusSmall),
                ),
                child: Icon(
                  icon,
                  color: accentColor,
                  size: 16,
                ),
              ),
              SizedBox(width: AppTheme.spacingSmall),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileDetails(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profile Information',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            gradient: AppGradients.cardGradient,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            border: Border.all(
              color: AppColors.border.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: AppTheme.shadowsSmall,
          ),
          child: Column(
            children: [
              _buildDetailRow('Member Since', 'Account Created', Icons.calendar_today),
              Divider(
                height: 1,
                color: AppColors.border.withOpacity(0.2),
              ),
              _buildDetailRow('Skill Level', 'Intermediate', Icons.school),
              Divider(
                height: 1,
                color: AppColors.border.withOpacity(0.2),
              ),
              _buildDetailRow('Joined Quizzes', '$_totalQuizzes', Icons.done_all),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppTheme.spacingMedium, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.accentTeal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            ),
            child: Icon(
              icon,
              color: AppColors.accentTeal,
              size: 16,
            ),
          ),
          SizedBox(width: AppTheme.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.headingText,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(bool isMobile) {
    final achievements = _getAchievements();
    final unlockedCount = achievements.where((a) => a['unlocked']).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Achievements',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppTheme.spacingSmall,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
              ),
              child: Text(
                '$unlockedCount/${achievements.length}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(AppTheme.spacingSmall),
          decoration: BoxDecoration(
            gradient: AppGradients.cardGradient,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            border: Border.all(
              color: AppColors.border.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: AppTheme.shadowsSmall,
          ),
          child: GridView.count(
            crossAxisCount: isMobile ? 3 : 6,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: achievements.map((achievement) {
              return _buildAchievementBadge(
                icon: achievement['icon'] as IconData,
                label: achievement['label'] as String,
                unlocked: achievement['unlocked'] as bool,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementBadge({
    required IconData icon,
    required String label,
    required bool unlocked,
  }) {
    return GestureDetector(
      onTap: () => _showAchievementInfo(label, unlocked),
      child: Container(
        decoration: BoxDecoration(
          gradient: unlocked
              ? AppGradients.goldGlowGradient
              : AppGradients.cardGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(
            color: unlocked
                ? AppColors.accent.withOpacity(0.3)
                : AppColors.border.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: unlocked ? AppTheme.shadowsSmall : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: unlocked ? AppColors.accent : AppColors.secondaryText,
              size: 20,
            ),
            SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    color:
                        unlocked ? AppColors.accent : AppColors.secondaryText,
                    fontWeight: unlocked ? FontWeight.bold : FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAchievementInfo(String title, bool unlocked) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          unlocked ? '✓ $title unlocked!' : '🔒 $title - locked',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.headingText,
              ),
        ),
        backgroundColor: AppColors.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          side: BorderSide(
            color: AppColors.border.withOpacity(0.3),
            width: 1,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildQuickActionsSection(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 8),
        isMobile
            ? Column(
                children: [
                  _buildActionButton(
                    'Edit Profile',
                    Icons.edit_outlined,
                    AppColors.accentTeal,
                    () => _showComingSoon('Edit Profile'),
                  ),
                  SizedBox(height: AppTheme.spacingSmall),
                  _buildActionButton(
                    'Settings',
                    Icons.settings_outlined,
                    AppColors.primary,
                    () => _showComingSoon('Settings'),
                  ),
                  SizedBox(height: AppTheme.spacingSmall),
                  _buildActionButton(
                    'Help & Support',
                    Icons.help_outline,
                    AppColors.accentTeal,
                    () => _showComingSoon('Help & Support'),
                  ),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      'Edit Profile',
                      Icons.edit_outlined,
                      AppColors.accentTeal,
                      () => _showComingSoon('Edit Profile'),
                    ),
                  ),
                  SizedBox(width: AppTheme.spacingSmall),
                  Expanded(
                    child: _buildActionButton(
                      'Settings',
                      Icons.settings_outlined,
                      AppColors.primary,
                      () => _showComingSoon('Settings'),
                    ),
                  ),
                  SizedBox(width: AppTheme.spacingSmall),
                  Expanded(
                    child: _buildActionButton(
                      'Help & Support',
                      Icons.help_outline,
                      AppColors.accentTeal,
                      () => _showComingSoon('Help & Support'),
                    ),
                  ),
                ],
              ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    IconData icon,
    Color accentColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppTheme.spacingSmall),
        decoration: BoxDecoration(
          gradient: AppGradients.cardGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          border: Border.all(
            color: AppColors.border.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: AppTheme.shadowsSmall,
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              ),
              child: Icon(
                icon,
                color: accentColor,
                size: 18,
              ),
            ),
            SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.headingText,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLastQuizSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Latest Quiz Result',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        SizedBox(height: 8),
        _buildLastQuizCard(_userScores.first),
      ],
    );
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$feature coming soon!',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.headingText,
              ),
        ),
        backgroundColor: AppColors.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          side: BorderSide(
            color: AppColors.border.withOpacity(0.3),
            width: 1,
          ),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildLastQuizCard(QuizScore score) {
    final percentage = score.percentage;
    final isGood = percentage >= 70;
    final isExcellent = percentage >= 90;
    final accentColor = isExcellent
        ? AppColors.success
        : isGood
            ? AppColors.accentTeal
            : AppColors.warning;

    return Container(
      decoration: BoxDecoration(
        gradient: AppGradients.cardGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(
          color: accentColor.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: AppTheme.shadowsSmall,
      ),
      padding: EdgeInsets.all(AppTheme.spacingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      score.category,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_outlined,
                          color: AppColors.secondaryText,
                          size: 12,
                        ),
                        SizedBox(width: 4),
                        Text(
                          _formatDate(score.timestamp),
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    fontSize: 10,
                                    color: AppColors.secondaryText,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${percentage.toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '${score.score}/${score.totalQuestions}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          color: accentColor,
                        ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppTheme.spacingSmall),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            child: LinearProgressIndicator(
              value: percentage / 100,
              minHeight: 4,
              backgroundColor: AppColors.border.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
            ),
          ),
        ],
      ),
    );
  }

  // ===== HELPER METHODS =====
  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks week${weeks > 1 ? 's' : ''} ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  List<Map<String, dynamic>> _getAchievements() {
    final achievements = [
      {
        'icon': Icons.flash_on,
        'label': 'First Quiz',
        'unlocked': _totalQuizzes >= 1,
      },
      {
        'icon': Icons.local_fire_department,
        'label': 'Hot Streak',
        'unlocked': _totalQuizzes >= 5,
      },
      {
        'icon': Icons.star,
        'label': 'Perfect Score',
        'unlocked': _userScores.any((s) => s.score == s.totalQuestions),
      },
      {
        'icon': Icons.trending_up,
        'label': 'Improving',
        'unlocked': _averageScore > 50,
      },
      {
        'icon': Icons.verified,
        'label': 'Expert',
        'unlocked': _averageScore >= 80,
      },
      {
        'icon': Icons.emoji_events,
        'label': 'Master',
        'unlocked': _highestScore >= 20 && _totalQuizzes >= 10,
      },
    ];

    return achievements;
  }
}
