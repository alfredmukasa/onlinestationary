import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../auth/presentation/auth_provider.dart';
import 'widgets/service_card.dart';
import 'widgets/daily_quota_card.dart';
import 'widgets/premium_banner.dart';
import '../profile/profile_screen.dart';
import '../tools/tools_screen.dart';
import '../history/history_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider).value;
    final userName =
        user?.userMetadata?['full_name'] ??
        user?.email?.split('@').first ??
        'User';

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            // Tab 0: Home Dashboard
            SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: 100,
              ), // Space for bottom nav
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppTheme.primary.withOpacity(0.5),
                                  width: 2,
                                ),
                                image: user?.userMetadata?['avatar_url'] != null
                                    ? DecorationImage(
                                        image: NetworkImage(
                                          user!.userMetadata!['avatar_url'],
                                        ),
                                      )
                                    : null,
                              ),
                              child: user?.userMetadata?['avatar_url'] == null
                                  ? const Icon(
                                      Icons.person,
                                      color: AppTheme.textLight,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome back,',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppTheme.textLight,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  userName,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textDark,
                                    height: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () => context.push('/profile'),
                          icon: const Icon(
                            Icons.settings_outlined,
                            color: AppTheme.textDark,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withOpacity(0.05),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Daily Quota
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: DailyQuotaCard(),
                  ),

                  const SizedBox(height: 32),

                  // Core Tools
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Core Tools',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.push('/tools'),
                          child: const Text(
                            'View All',
                            style: TextStyle(color: AppTheme.forestGreen),
                          ),
                        ),
                      ],
                    ),
                  ),

                  GridView.count(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                    children: [
                      ServiceCard(
                        title: 'Passport Photo',
                        subtitle: 'Create compliant ID photos',
                        icon: Icons.camera_front_outlined,
                        color: Colors.blue.shade600,
                        onTap: () => context.push('/passport-photo'),
                      ),
                      ServiceCard(
                        title: 'Doc Scanner',
                        subtitle: 'Scan receipts & docs',
                        icon: Icons.document_scanner_outlined,
                        color: Colors.teal.shade600,
                        onTap: () => context.push('/doc-scanner'),
                      ),
                      ServiceCard(
                        title: 'PDF Tools',
                        subtitle: 'Merge, split & edit',
                        icon: Icons.picture_as_pdf_outlined,
                        color: Colors.red.shade600,
                        onTap: () => context.push('/pdf-tools'),
                      ),
                      ServiceCard(
                        title: 'File Converter',
                        subtitle: 'Any format to any',
                        icon: Icons.transform_outlined,
                        color: Colors.amber.shade600,
                        onTap: () => context.push('/file-converter'),
                      ),
                      ServiceCard(
                        title: 'Web Tools',
                        subtitle: 'Utilities for web developers',
                        icon: Icons.language,
                        color: Colors.purple.shade600,
                        onTap: () => context.push('/tools'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Premium Banner
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: PremiumBanner(),
                  ),
                ],
              ),
            ),
            // Tab 1: Tools / Files
            const ToolsScreen(),
            // Tab 2: Placeholder for FAB (handled in NavigationBar)
            const SizedBox.shrink(),
            // Tab 3: History
            const HistoryScreen(),
            // Tab 4: Profile
            const ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          border: const Border(top: BorderSide(color: Colors.white12)),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            if (index == 2) {
              // Open quick action modal or creating context
              context.push('/doc-scanner'); // Quick action example
              return;
            }
            setState(() => _currentIndex = index);
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          indicatorColor: Colors.transparent,
          destinations: [
            NavigationDestination(
              icon: Icon(
                Icons.home_outlined,
                color: _currentIndex == 0 ? AppTheme.forestGreen : Colors.grey,
              ),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.grid_view, // "Files" -> All Tools/Grid
                color: _currentIndex == 1 ? AppTheme.forestGreen : Colors.grey,
              ),
              label: 'Tools',
            ),
            const NavigationDestination(
              icon: CircleAvatar(
                radius: 24,
                backgroundColor: AppTheme.forestGreen,
                child: Icon(Icons.add, color: Colors.white),
              ),
              label: '',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.history,
                color: _currentIndex == 3 ? AppTheme.forestGreen : Colors.grey,
              ),
              label: 'History',
            ),
            NavigationDestination(
              icon: Icon(
                Icons.person_outline,
                color: _currentIndex == 4 ? AppTheme.forestGreen : Colors.grey,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
