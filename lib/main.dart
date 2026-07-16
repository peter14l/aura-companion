import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'theme/aura_theme.dart';
import 'providers/house_status_provider.dart';
import 'screens/home_screen.dart';
import 'screens/activity_screen.dart';
import 'screens/devices_screen.dart';
import 'screens/settings_sheet.dart';
import 'widgets/offline_banner.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: AuraColors.background,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const ProviderScope(child: AURAApp()));
}

class AURAApp extends ConsumerStatefulWidget {
  const AURAApp({super.key});

  @override
  ConsumerState<AURAApp> createState() => _AURAAppState();
}

class _AURAAppState extends ConsumerState<AURAApp> {
  int _currentIndex = 0;

  final _screens = const [
    HomeScreen(),
    ActivityScreen(),
    DevicesScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(houseStatusProvider.notifier).startPolling();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AURA',
      debugShowCheckedModeBanner: false,
      theme: AuraTheme.darkTheme,
      home: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
        ),
        child: Scaffold(
          backgroundColor: AuraColors.background,
          body: Column(
            children: [
              const OfflineBanner(),
              Expanded(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _screens[_currentIndex],
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: _FloatingPillNav(
                        currentIndex: _currentIndex,
                        onTap: (index) {
                          setState(() => _currentIndex = index);
                        },
                        onSettingsTap: () => _showSettings(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const SettingsSheet(),
    );
  }
}

class _FloatingPillNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onSettingsTap;

  const _FloatingPillNav({
    required this.currentIndex,
    required this.onTap,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                color: AuraColors.surfaceContainerLowest.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: AuraColors.glassBorder,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: AuraColors.primaryContainer.withValues(alpha: 0.03),
                    blurRadius: 40,
                    offset: const Offset(0, -4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavIcon(
                      icon: LucideIcons.home,
                      activeIcon: LucideIcons.home,
                      isActive: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),
                    _NavIcon(
                      icon: LucideIcons.messageSquare,
                      activeIcon: LucideIcons.messageSquare,
                      isActive: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),
                    _NavIcon(
                      icon: LucideIcons.toggleLeft,
                      activeIcon: LucideIcons.toggleRight,
                      isActive: currentIndex == 2,
                      onTap: () => onTap(2),
                    ),
                    _NavIcon(
                      icon: LucideIcons.bell,
                      activeIcon: LucideIcons.bell,
                      isActive: false,
                      onTap: () {},
                    ),
                    _NavIcon(
                      icon: LucideIcons.settings,
                      activeIcon: LucideIcons.settings,
                      isActive: false,
                      onTap: onSettingsTap,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(10),
        decoration: isActive
            ? BoxDecoration(
                color: AuraColors.primaryContainer.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AuraColors.primaryContainer.withValues(alpha: 0.15),
                    blurRadius: 12,
                    spreadRadius: -2,
                  ),
                ],
              )
            : null,
        child: Icon(
          isActive ? activeIcon : icon,
          size: 22,
          color: isActive
              ? AuraColors.primaryContainer
              : AuraColors.onSurfaceVariant.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}
