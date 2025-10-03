import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:start/core/managers/theme_manager.dart';
import 'package:start/features/Home/view/AboutSection.dart';
import 'package:start/features/Home/view/ContactSection.dart';
import 'package:start/features/Home/view/ProSection.dart';
import 'package:start/features/Pro/view/Pros.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  static const String routeName = '/Home_Page';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _slideAnimation;

  bool _isDarkMode = true; // Default to light mode
  final ValueNotifier<double> _scrollOffset = ValueNotifier(0.0);

  final List<Project> _projects = [
    const Project(
      title: 'Ara\'ak — Augmented Reality App',
      description:
          'AR-powered mobile app allowing users to visualize furniture in their space using Unity + Flutter integration.',
      icon: Icons.chair,
      technologies: [
        'Flutter',
        'Unity (ARCore & ARKit)',
        'Firebase',
        'BLoC State Management',
        'REST APIs',
        '3D Asset Optimization',
      ],
      features: [
        'Integrated Unity AR modules with Flutter frontend and Firebase backend',
        'Built scalable state management system to keep AR sessions stable',
        'Optimized 3D models and rendering pipeline for smooth 60 FPS performance',
        'Implemented realistic lighting and placement accuracy in AR scenes',
        'Designed cross-platform compatibility for modern Android and iOS devices',
      ],
      projectUrl: 'https://github.com/Rae180/Araak',
      imageUrls: [
        'assets/WalletAR.jpg',
        'assets/ItemAR.jpg',
        'assets/Home2AR.jpg',
        'assets/CustomizatioAR.jpg',
        'assets/ARView.jpg',
      ],
      role: 'Flutter & AR Developer',
      duration: '7 months',
      challenges:
          'Reducing load times for high-poly 3D models while maintaining fidelity and AR tracking stability.',
      results:
          'Delivered a functional AR demo app showcasing cross-framework integration and performance optimization.',
      technicalHighlights: [
        'Optimized 3D models for reduced file size without quality loss',
        'Implemented custom shaders for realistic material rendering',
        'Maintained 60 FPS performance across mid-range mobile devices',
      ],
    ),
    const Project(
      title: 'Real Estate Marketplace',
      description:
          'Cross-platform real estate app with property listings, advanced filtering, and map-based search.',
      icon: Icons.real_estate_agent,
      technologies: [
        'Flutter',
        'Firebase',
        'Laravel REST API',
        'Provider State Management',
        'OpenStreetMap',
        'Caching Strategies',
      ],
      features: [
        'Developed role-based workflows for buyers and sellers with secure authentication',
        'Implemented advanced filtering and location-based property search',
        'Built responsive UI capable of handling large-scale property listings',
        'Integrated caching strategies to improve search performance',
        'Collaborated with backend team on Laravel API optimization',
      ],
      projectUrl: 'https://github.com/Rae180/MyProperity',
      imageUrls: [
        'assets/SearchResultsProp.jpg',
        'assets/HomePageProperty.jpg',
        'assets/Deailes2Prop.jpg',
        'assets/Core2Prop.jpg',
      ],
      role: 'Flutter Developer',
      duration: '6 months',
      challenges:
          'Managing real-time synchronization of thousands of listings while maintaining smooth response times.',
      results:
          'Delivered a production-ready property marketplace app with scalable architecture and clean, maintainable code.',
      technicalHighlights: [
        'Optimized API queries for faster response times',
        'Implemented offline-first architecture for better reliability',
        'Maintained high code quality with state management (Provider)',
      ],
    ),
    const Project(
      title: 'On-Demand Service Marketplace',
      description:
          'Booking platform connecting service providers with customers using real-time scheduling and notifications.',
      icon: Icons.handyman,
      technologies: [
        'Flutter',
        'Firebase',
        'Laravel REST API',
        'BLoC State Management',
        'OpenStreetMap',
        'Real-time Messaging',
        'Push Notifications',
      ],
      features: [
        'Developed provider verification system with secure role-based access',
        'Built real-time booking system with live scheduling and notifications',
        'Implemented chat and location tracking between providers and customers',
        'Designed scalable state management with BLoC',
        'Created user-friendly flows to handle multiple concurrent sessions',
      ],
      projectUrl: 'https://github.com/Rae180/MyServices',
      imageUrls: [
        'assets/HomepgaeServ.png',
        'assets/FiltersServ.png',
        'assets/makinganorderServ.png',
        'assets/peovidersinoneserviceServ.png',
      ],
      role: 'Flutter Developer',
      duration: '8 months',
      challenges:
          'Ensuring reliable real-time matching between providers and users while minimizing wait times.',
      results:
          'Shipped a cross-platform service booking app with strong reliability and user-focused features.',
      technicalHighlights: [
        'Implemented real-time location tracking and chat',
        'Optimized app size and performance',
        'Ensured smooth booking workflows with robust BLoC state management',
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _slideAnimation = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();

    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  Future<void> _downloadResume() async {
    const String resumeUrl =
        'https://raw.githubusercontent.com/Rae180/MyResume/master/Ali_Faez_Hassn.pdf';
    await _launchURL(resumeUrl);
  }

  Future<void> _launchURL(String url) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _scrollToKey(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  void _navigateToProjectDetails(Project project) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            ProjectDetailsScreen(project: project, isDarkMode: _isDarkMode),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  void _submitContactForm(String name, String email, String message) {
    final String subject = 'Portfolio Contact: $name';
    final String body = 'From: $email\n\n$message';

    final String mailtoUrl =
        'mailto:riorae436@gmail.com?subject=$subject&body=$body';

    _launchURL(mailtoUrl);
  }

  void _handleKeyEvent(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        _scrollController.animateTo(
          _scrollController.offset + 300,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        _scrollController.animateTo(
          _scrollController.offset - 300,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    }
  }

  void _setViewportMetaTag() {
    // This ensures proper viewport scaling on mobile devices
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  // Helper method to create PressStart2P text style
  TextStyle _pressStart2PTextStyle({
    required double fontSize,
    required Color color,
    double? height,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return TextStyle(
      fontFamily: 'PressStart2P',
      fontSize: fontSize,
      color: color,
      height: height,
      fontWeight: fontWeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = _isDarkMode ? darkTheme : lightTheme;
    final screenSize = getScreenSize(context);
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;
    final localizations = AppLocalizations.of(context);

    // Call viewport setup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setViewportMetaTag();
    });

    // Build the main content without RawKeyboardListener for mobile
    Widget content = MaterialApp(
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: {
          // Enable mouse drag scrolling
          PointerDeviceKind.mouse,
          PointerDeviceKind.touch,
          PointerDeviceKind.stylus,
          PointerDeviceKind.unknown,
        },
      ),
      theme: theme,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        resizeToAvoidBottomInset: true,
        key: _scaffoldKey,
        backgroundColor: theme.scaffoldBackgroundColor,
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is OverscrollNotification) {
              return true;
            }
            return false;
          },
          child: CustomScrollView(
            controller: _scrollController,
            physics: const ClampingScrollPhysics(),
            slivers: [
              _buildAppBar(theme, screenSize, localizations),
              SliverToBoxAdapter(
                child: _buildHeroSection(theme, screenSize, localizations),
              ),
              if (isMobile)
                const SliverToBoxAdapter(
                  child: SizedBox(height: 20),
                ),
              SliverToBoxAdapter(
                child: Divider(
                  color: theme.primaryColor,
                  thickness: 1,
                  height: isMobile ? 20 : 40,
                ),
              ),
              SliverToBoxAdapter(
                key: _projectsKey,
                child: ProjectsSection(
                  projects: _projects,
                  theme: theme,
                  screenSize: screenSize,
                  localizations: localizations,
                  onProjectTap: _navigateToProjectDetails,
                  onUrlLaunch: _launchURL,
                ),
              ),
              SliverToBoxAdapter(
                child: Divider(
                  color: theme.primaryColor,
                  thickness: 1,
                  height: isMobile ? 20 : 40,
                ),
              ),
              SliverToBoxAdapter(
                key: _aboutKey,
                child: AboutSection(
                  theme: theme,
                  screenSize: screenSize,
                  localizations: localizations,
                ),
              ),
              SliverToBoxAdapter(
                child: Divider(
                  color: theme.primaryColor,
                  thickness: 1,
                  height: isMobile ? 20 : 40,
                ),
              ),
              SliverToBoxAdapter(
                key: _contactKey,
                child: ContactSection(
                  theme: theme,
                  screenSize: screenSize,
                  localizations: localizations,
                  onDownloadResume: _downloadResume,
                  onUrlLaunch: _launchURL,
                  onSubmitContactForm: _submitContactForm,
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: isMobile ? 20 : 40),
              ),
            ],
          ),
        ),
        floatingActionButton: ValueListenableBuilder<double>(
          valueListenable: _scrollOffset,
          builder: (context, offset, child) {
            return AnimatedOpacity(
              opacity: offset > 300 ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: FloatingActionButton(
                onPressed: () {
                  _scrollController.animateTo(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                backgroundColor: theme.primaryColor,
                mini: isMobile,
                child: Icon(
                  Icons.arrow_upward,
                  color: theme.colorScheme.onPrimary,
                  size: isMobile ? 20 : 24,
                ),
              ),
            );
          },
        ),
      ),
    );

    // Only wrap with RawKeyboardListener on desktop
    if (!isMobile) {
      return RawKeyboardListener(
        focusNode: FocusNode()..requestFocus(),
        autofocus: true,
        onKey: _handleKeyEvent,
        child: content,
      );
    }

    return content;
  }

  Widget _buildAppBar(
      ThemeData theme, ScreenSize screenSize, AppLocalizations? localizations) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return SliverAppBar(
      backgroundColor: theme.scaffoldBackgroundColor,
      pinned: true,
      floating: false,
      expandedHeight: isMobile ? 60.0 : 80.0, // Keep this for the initial state
      toolbarHeight: isMobile ? 60.0 : 80.0, // Add this to fix the height
      collapsedHeight:
          isMobile ? 60.0 : 80.0, // Add this to fix collapsed height
      elevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        height: isMobile ? 60.0 : 80.0, // Fixed height for the container
        padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 20, vertical: isMobile ? 8 : 15),
        decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(color: theme.dividerTheme.color!, width: 1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                ),
                child: Stack(
                  children: [
                    Text(
                      'ALI.dev',
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 14 : 20,
                        color: theme.primaryColor.withOpacity(0.5),
                      ).copyWith(
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = isMobile ? 2 : 4
                          ..color = theme.primaryColor.withOpacity(0.5),
                      ),
                    ),
                    Text(
                      'ALI.dev',
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 14 : 20,
                        color: theme.colorScheme.onBackground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!isMobile)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () => _scrollToKey(_projectsKey),
                    child: Text(
                      localizations?.projects ?? 'PROJECTS',
                      style: _pressStart2PTextStyle(
                        fontSize: 10,
                        color: theme.colorScheme.onBackground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () => _scrollToKey(_aboutKey),
                    child: Text(
                      localizations?.about ?? 'ABOUT',
                      style: _pressStart2PTextStyle(
                        fontSize: 10,
                        color: theme.colorScheme.onBackground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () => _scrollToKey(_contactKey),
                    child: Text(
                      localizations?.contact ?? 'CONTACT',
                      style: _pressStart2PTextStyle(
                        fontSize: 10,
                        color: theme.colorScheme.onBackground,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 40, // Fixed height for the icon button container
                    alignment: Alignment.center,
                    child: IconButton(
                      icon: Icon(
                        _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        color: theme.primaryColor,
                        size: 20,
                      ),
                      onPressed: _toggleTheme,
                    ),
                  ),
                ],
              )
            else
              Container(
                height: 40, // Fixed height for the icon button container
                alignment: Alignment.center,
                child: IconButton(
                  icon: Icon(
                    _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: theme.primaryColor,
                    size: 20,
                  ),
                  onPressed: _toggleTheme,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(
      ThemeData theme, ScreenSize screenSize, AppLocalizations? localizations) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      height: isMobile
          ? MediaQuery.of(context).size.height *
              0.8 // Reduced height for mobile
          : MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.only(top: isMobile ? 10 : 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Container(
              width: isMobile ? 100 : 150,
              height: isMobile ? 100 : 150,
              decoration: BoxDecoration(
                border: Border.all(color: theme.primaryColor, width: 2),
                borderRadius: BorderRadius.circular(isMobile ? 50 : 75),
                image: const DecorationImage(
                  image: AssetImage('assets/Avatar.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 15 : 30),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Stack(
              children: [
                Text(
                  localizations?.fullName ?? 'ALI HASSN',
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 16 : 28,
                    color: theme.primaryColor.withOpacity(0.5),
                  ).copyWith(
                    foreground: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = isMobile ? 2 : 4
                      ..color = theme.primaryColor.withOpacity(0.5),
                  ),
                ),
                Text(
                  'ALI HASSN',
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 16 : 28,
                    color: theme.colorScheme.onBackground,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: isMobile ? 8 : 15),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Text(
              'MOBILE APP DEVELOPER • SOFTWARE ENGINEER',
              textAlign: TextAlign.center,
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 8 : 14,
                color: theme.primaryColor,
              ),
            ),
          ),
          SizedBox(height: isMobile ? 12 : 25),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Text(
              'Creating innovative mobile & web solutions using Flutter, AR technology, and enterprise-grade APIs',
              textAlign: TextAlign.center,
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 8 : 12,
                color: theme.colorScheme.onBackground,
                height: 1.4,
              ),
            ),
          ),
          SizedBox(height: isMobile ? 20 : 35),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: isMobile
                ? Column(
                    children: [
                      _buildStat(
                          '3+',
                          localizations?.yearsExperience ?? 'Years Experience',
                          theme,
                          isMobile),
                      SizedBox(height: 12),
                      _buildStat(
                          '3',
                          localizations?.largeScaleApps ?? 'Large Scale Apps',
                          theme,
                          isMobile),
                      SizedBox(height: 12),
                      _buildStat(
                          '10+',
                          localizations?.studentsMentored ??
                              'Students Mentored',
                          theme,
                          isMobile),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStat(
                          '3+',
                          localizations?.yearsExperience ?? 'Years Experience',
                          theme,
                          isMobile),
                      _buildStat(
                          '3',
                          localizations?.largeScaleApps ?? 'Large Scale Apps',
                          theme,
                          isMobile),
                      _buildStat(
                          '10+',
                          localizations?.studentsMentored ??
                              'Students Mentored',
                          theme,
                          isMobile),
                    ],
                  ),
          ),
          SizedBox(height: isMobile ? 25 : 40),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Text(
              localizations?.techStack ?? 'TECH STACK',
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 10 : 14,
                color: theme.colorScheme.onBackground.withOpacity(0.7),
              ),
            ),
          ),
          SizedBox(height: isMobile ? 12 : 20),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: Wrap(
              spacing: isMobile ? 10 : 25,
              runSpacing: isMobile ? 8 : 15,
              children: [
                _buildTechIcon(
                    Icons.mobile_friendly, 'Flutter', theme, isMobile),
                _buildTechIcon(Icons.cloud, 'Firebase', theme, isMobile),
                _buildTechIcon(Icons.code, 'Laravel API', theme, isMobile),
                _buildTechIcon(
                    Icons.videogame_asset, 'AR Development', theme, isMobile),
              ],
            ),
          ),
          SizedBox(height: isMobile ? 5 : 40),
          AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _slideAnimation.value),
                child: Opacity(
                  opacity: _fadeAnimation.value,
                  child: child,
                ),
              );
            },
            child: isMobile
                ? Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 20 : 0),
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: ElevatedButton(
                              onPressed: () => _scrollToKey(_projectsKey),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.primaryColor,
                                foregroundColor: theme.colorScheme.onPrimary,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: isMobile ? 12 : 15,
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                localizations?.viewMyWork ?? 'VIEW MY WORK',
                                style: _pressStart2PTextStyle(
                                  fontSize: isMobile ? 9 : 12,
                                  color: theme.colorScheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 1),
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: isMobile ? 20 : 0),
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: OutlinedButton(
                              onPressed: () => _scrollToKey(_contactKey),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: theme.primaryColor,
                                side: BorderSide(
                                    color: theme.primaryColor, width: 1.5),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: isMobile ? 12 : 15,
                                ),
                              ),
                              child: Text(
                                localizations?.contactMe ?? 'CONTACT ME',
                                style: _pressStart2PTextStyle(
                                  fontSize: isMobile ? 9 : 12,
                                  color: theme.primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: ElevatedButton(
                          onPressed: () => _scrollToKey(_projectsKey),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColor,
                            foregroundColor: theme.colorScheme.onPrimary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                            elevation: 2,
                          ),
                          child: Text(
                            localizations?.viewMyWork ?? 'VIEW MY WORK',
                            style: _pressStart2PTextStyle(
                              fontSize: isMobile ? 9 : 12,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: OutlinedButton(
                          onPressed: () => _scrollToKey(_contactKey),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: theme.primaryColor,
                            side: BorderSide(
                                color: theme.primaryColor, width: 1.5),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 15,
                            ),
                          ),
                          child: Text(
                            localizations?.contactMe ?? 'CONTACT ME',
                            style: _pressStart2PTextStyle(
                              fontSize: isMobile ? 9 : 12,
                              color: theme.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(
      String value, String label, ThemeData theme, bool isMobile) {
    return Column(
      children: [
        Text(
          value,
          style: _pressStart2PTextStyle(
            fontSize: isMobile ? 16 : 22,
            color: theme.primaryColor,
          ),
        ),
        SizedBox(height: isMobile ? 4 : 8),
        Text(
          label,
          style: _pressStart2PTextStyle(
            fontSize: isMobile ? 7 : 10,
            color: theme.colorScheme.onBackground,
          ),
        ),
      ],
    );
  }

  Widget _buildTechIcon(
      IconData icon, String label, ThemeData theme, bool isMobile) {
    return Column(
      children: [
        Icon(icon, color: theme.primaryColor, size: isMobile ? 28 : 36),
        SizedBox(height: isMobile ? 4 : 8),
        Text(
          label,
          style: _pressStart2PTextStyle(
            fontSize: isMobile ? 7 : 10,
            color: theme.colorScheme.onBackground,
          ),
        ),
      ],
    );
  }
}
