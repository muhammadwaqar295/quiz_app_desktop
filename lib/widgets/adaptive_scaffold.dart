import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../constants/app_colors.dart';

/// Desktop-aware scaffold that adapts layout based on screen size
class AdaptiveScaffold extends StatelessWidget {
  final Widget body;
  final int selectedNavIndex;
  final Function(int)? onNavItemTapped;
  final List<NavItem> navItems;
  final bool showBottomNav;

  const AdaptiveScaffold({
    super.key,
    required this.body,
    this.selectedNavIndex = 0,
    this.onNavItemTapped,
    required this.navItems,
    this.showBottomNav = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    if (isDesktop) {
      return _buildDesktopLayout(context);
    } else {
      return _buildMobileLayout(context);
    }
  }

  /// Desktop layout with side navigation rail
  Widget _buildDesktopLayout(BuildContext context) {
    final isExtended = MediaQuery.of(context).size.width > 1400;

    return Scaffold(
      body: Row(
        children: [
          // Styled side navigation rail - Premium Dark sidebar
          Container(
            width: isExtended ? 350 : 100,
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              border: Border(
                right: BorderSide(color: const Color(0xFF1F2937), width: 1),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 16,
                  offset: const Offset(4, 0),
                ),
              ],
            ),
            child: Column(
              children: [
                // Top spacing
                SizedBox(height: isExtended ? 24 : 16),
                // Navigation Rail
                Expanded(
                  child: NavigationRail(
                    selectedIndex: selectedNavIndex,
                    onDestinationSelected: onNavItemTapped ?? (_) {},
                    destinations: navItems.map((item) {
                      return NavigationRailDestination(
                        icon: Icon(
                          item.icon,
                          size: 24,
                          color: Colors.grey[500],
                        ),
                        selectedIcon: Icon(
                          item.selectedIcon ?? item.icon,
                          size: 24,
                          color: Colors.white,
                        ),
                        label: Text(
                          item.label,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isExtended ? 13 : 11,
                            color: Colors.grey[300],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                    extended: isExtended,
                    minWidth: 100,
                    minExtendedWidth: 350,
                    elevation: null,
                    backgroundColor: Colors.transparent,
                    indicatorColor: AppColors.primary,
                    indicatorShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    labelType: NavigationRailLabelType.all,
                    groupAlignment: -1.0,
                  ),
                ),
                // Profile section at bottom
                if (isExtended)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 12,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: AppColors.primary,
                          child: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Profile',
                                style: TextStyle(
                                  color: Colors.grey[300],
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                'User',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primary,
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Main content
          Expanded(child: body),
        ],
      ),
    );
  }

  /// Mobile layout with bottom navigation
  Widget _buildMobileLayout(BuildContext context) {
    return Scaffold(
      body: body,
      bottomNavigationBar: showBottomNav
          ? BottomNavigationBar(
              currentIndex: selectedNavIndex,
              onTap: onNavItemTapped ?? (_) {},
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: Colors.grey[600],
              elevation: 8,
              items: navItems.map((item) {
                return BottomNavigationBarItem(
                  icon: Icon(item.icon),
                  activeIcon: Icon(item.selectedIcon ?? item.icon),
                  label: item.label,
                );
              }).toList(),
            )
          : null,
    );
  }
}

/// Navigation item model
class NavItem {
  final String label;
  final IconData icon;
  final IconData? selectedIcon;

  NavItem({required this.label, required this.icon, this.selectedIcon});
}
