import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:start/core/managers/theme_manager.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:device_frame/device_frame.dart';
import 'package:photo_view/photo_view.dart';

// Add the same ScreenSize enum and getScreenSize function from homepage
enum ScreenSize {
  small(300), // Mobile
  normal(600), // Large mobile/small tablet
  large(900), // Tablet
  extraLarge(1200); // Desktop

  final double size;

  const ScreenSize(this.size);
}

ScreenSize getScreenSize(BuildContext context) {
  double deviceWidth = MediaQuery.sizeOf(context).width;
  if (deviceWidth > ScreenSize.extraLarge.size) return ScreenSize.extraLarge;
  if (deviceWidth > ScreenSize.large.size) return ScreenSize.large;
  if (deviceWidth > ScreenSize.normal.size) return ScreenSize.normal;
  return ScreenSize.small;
}

class Project {
  final String title;
  final String description;
  final IconData icon;
  final List<String> technologies;
  final List<String> features;
  final String projectUrl;
  final List<String> imageUrls;
  final String role;
  final String duration;
  final String challenges;
  final String results;
  final List<String> technicalHighlights;

  const Project({
    required this.title,
    required this.description,
    required this.icon,
    required this.technologies,
    required this.features,
    required this.projectUrl,
    required this.imageUrls,
    required this.role,
    required this.duration,
    required this.challenges,
    required this.results,
    this.technicalHighlights = const [],
  });
}

class ProjectDetailsScreen extends StatefulWidget {
  static const String routeName = '/project_details';

  final Project? project;
  final bool isDarkMode;

  const ProjectDetailsScreen({super.key, this.project, this.isDarkMode = true});

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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

  ThemeData _getTheme() {
    return widget.isDarkMode ? darkTheme : lightTheme;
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

  
  // Helper method to get the PressStart2P text style
  TextStyle _pressStart2PTextStyle({
    required double fontSize,
    required Color color,
    double? height,
    double? letterSpacing,
    FontWeight? fontWeight,
  }) {
    return TextStyle(
      fontFamily: 'PressStart2P',
      fontSize: fontSize,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontWeight: fontWeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = _getTheme();
    final colorScheme = theme.colorScheme;
    final screenSize = getScreenSize(context);
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return RawKeyboardListener(
      focusNode: FocusNode()..requestFocus(),
      autofocus: true,
      onKey: _handleKeyEvent,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              backgroundColor: theme.scaffoldBackgroundColor,
              pinned: true,
              expandedHeight: isMobile ? 300.0 : 500.0,
              flexibleSpace: FlexibleSpaceBar(
                background: _buildImageCarousel(theme, screenSize),
                // title: Text(
                //   widget.project!.title,
                //   style: _pressStart2PTextStyle(
                //     fontSize: isMobile ? 10 : 14,
                //     color: colorScheme.onBackground,
                //   ),
                // ),
                // centerTitle: true,
              ),
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_back,
                    color: colorScheme.onBackground,
                    size: isMobile ? 20 : 24,
                  ),
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 16.0 : 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProjectHeader(theme, screenSize),
                    SizedBox(height: isMobile ? 16 : 24),
                    _buildProjectDescription(theme, screenSize),
                    SizedBox(height: isMobile ? 24 : 32),
                    _buildProjectDetailsTabs(theme, screenSize),
                    SizedBox(height: isMobile ? 24 : 32),
                    _buildActionButtons(theme, screenSize),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: widget.project!.imageUrls.length,
          itemBuilder: (context, index) {
            final imageUrl = widget.project!.imageUrls[index];
            final bool isWeb =
                imageUrl.contains("web") || imageUrl.contains("desktop");

            return Center(
              child: Container(
                margin: EdgeInsets.symmetric(
                    horizontal: isMobile ? 4 : 8, vertical: isMobile ? 4 : 8),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: isMobile ? 10 : 20,
                      spreadRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: isWeb
                    ? _buildBrowserFrame(imageUrl, theme, screenSize)
                    : _buildDeviceFrame(imageUrl, theme, screenSize),
              ),
            );
          },
        ),

        // Dots Indicator
        Positioned(
          bottom: isMobile ? 10 : 20,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List<Widget>.generate(
              widget.project!.imageUrls.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _currentPage == index
                    ? (isMobile ? 12 : 18)
                    : (isMobile ? 6 : 8),
                height: isMobile ? 6 : 8,
                margin: EdgeInsets.symmetric(horizontal: isMobile ? 2 : 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _currentPage == index
                      ? theme.primaryColor
                      : Colors.white.withOpacity(0.5),
                ),
              ),
            ),
          ),
        ),

        // Left Arrow
        if (!isMobile)
          Positioned(
            left: 16,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: theme.primaryColor),
              onPressed: () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                );
              },
            ),
          ),

        // Right Arrow
        if (!isMobile)
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: IconButton(
              icon: Icon(Icons.arrow_forward_ios, color: theme.primaryColor),
              onPressed: () {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildBrowserFrame(
      String imageUrl, ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      constraints: BoxConstraints(
          maxWidth: isMobile ? 500 : 800, maxHeight: isMobile ? 300 : 500),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: isMobile ? 8 : 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Browser Top Bar
          Container(
            height: isMobile ? 28 : 36,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(isMobile ? 8 : 12),
                topRight: Radius.circular(isMobile ? 8 : 12),
              ),
            ),
            child: Row(
              children: [
                SizedBox(width: isMobile ? 8 : 12),
                _browserDot(Colors.red, isMobile),
                _browserDot(Colors.yellow, isMobile),
                _browserDot(Colors.green, isMobile),
              ],
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(isMobile ? 8 : 12),
                bottomRight: Radius.circular(isMobile ? 8 : 12),
              ),
              child: Image.asset(
                imageUrl,
                fit: BoxFit.contain,
                width: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _browserDot(Color color, bool isMobile) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isMobile ? 2 : 4),
      width: isMobile ? 8 : 12,
      height: isMobile ? 8 : 12,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildProjectHeader(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.6),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: isMobile ? 48 : 60,
            height: isMobile ? 48 : 60,
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
              border: Border.all(
                  color: theme.primaryColor, width: isMobile ? 1.5 : 2),
            ),
            child: Icon(widget.project!.icon,
                color: theme.primaryColor, size: isMobile ? 24 : 32),
          ),
          SizedBox(width: isMobile ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.project!.title,
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 14 : 18,
                    color: theme.colorScheme.onBackground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: isMobile ? 6 : 10),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 8 : 12,
                    vertical: isMobile ? 4 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: theme.primaryColor, width: 0.5),
                  ),
                  child: Text(
                    widget.project!.role,
                    style: _pressStart2PTextStyle(
                      fontSize: isMobile ? 9 : 12,
                      color: theme.primaryColor,
                    ),
                  ),
                ),
                SizedBox(height: isMobile ? 4 : 6),
                Row(
                  children: [
                    Icon(Icons.schedule,
                        size: isMobile ? 10 : 12,
                        color: theme.colorScheme.onBackground.withOpacity(0.7)),
                    SizedBox(width: isMobile ? 4 : 6),
                    Text(
                      widget.project!.duration,
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 8 : 10,
                        color: theme.colorScheme.onBackground.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectDescription(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline,
                  size: isMobile ? 14 : 16, color: theme.primaryColor),
              SizedBox(width: isMobile ? 6 : 8),
              Text(
                'PROJECT OVERVIEW',
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 12 : 14,
                  color: theme.primaryColor,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            widget.project!.description,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: theme.colorScheme.onBackground,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectDetailsTabs(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: DefaultTabController(
        length: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 12 : 16),
              child: TabBar(
                indicator: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(isMobile ? 6 : 8),
                ),
                labelColor: theme.colorScheme.onPrimary,
                unselectedLabelColor: theme.colorScheme.onBackground,
                labelStyle: _pressStart2PTextStyle(
                  fontSize: isMobile ? 8 : 10,
                  color: theme.colorScheme.onPrimary,
                ),
                unselectedLabelStyle: _pressStart2PTextStyle(
                  fontSize: isMobile ? 8 : 10,
                  color: theme.colorScheme.onBackground,
                ),
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: const [
                  Tab(text: 'KEY FEATURES'),
                  Tab(text: 'TECH STACK'),
                  Tab(text: 'CHALLENGES & RESULTS'),
                  Tab(text: 'TECHNICAL HIGHLIGHTS'),
                ],
              ),
            ),
            SizedBox(
              height: isMobile ? 300 : 400,
              child: TabBarView(
                children: [
                  _buildFeaturesTab(theme, screenSize),
                  _buildTechnologiesTab(theme, screenSize),
                  _buildDetailsTab(theme, screenSize),
                  _buildTechnicalHighlightsTab(theme, screenSize),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesTab(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return ListView.builder(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      itemCount: widget.project!.features.length,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: isMobile ? 8 : 12),
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            color: theme.cardColor.withOpacity(0.6),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: theme.primaryColor.withOpacity(0.1),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: isMobile ? 20 : 24,
                height: isMobile ? 20 : 24,
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check,
                    size: isMobile ? 12 : 14, color: theme.primaryColor),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: Text(
                  widget.project!.features[index],
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 8 : 10,
                    color: theme.colorScheme.onBackground,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTechnologiesTab(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TECHNOLOGIES & TOOLS',
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: theme.primaryColor,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Wrap(
            spacing: isMobile ? 8 : 12,
            runSpacing: isMobile ? 8 : 12,
            children: widget.project!.technologies.map((tech) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 10 : 14,
                  vertical: isMobile ? 6 : 8,
                ),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: theme.primaryColor.withOpacity(0.3)),
                ),
                child: Text(
                  tech,
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 8 : 10,
                    color: theme.primaryColor,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsTab(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      child: ListView(
        children: [
          _buildDetailSection(
            'CHALLENGES OVERCOME',
            widget.project!.challenges,
            Icons.flag_outlined,
            theme,
            screenSize,
          ),
          SizedBox(height: isMobile ? 16 : 20),
          _buildDetailSection(
            'BUSINESS IMPACT',
            widget.project!.results,
            Icons.rocket_launch_outlined,
            theme,
            screenSize,
          ),
        ],
      ),
    );
  }

  Widget _buildTechnicalHighlightsTab(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      child: ListView.builder(
        itemCount: widget.project!.technicalHighlights.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: isMobile ? 8 : 12),
            padding: EdgeInsets.all(isMobile ? 12 : 16),
            decoration: BoxDecoration(
              color: theme.cardColor.withOpacity(0.6),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: theme.primaryColor.withOpacity(0.1),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.star_outline,
                    size: isMobile ? 14 : 16, color: theme.primaryColor),
                SizedBox(width: isMobile ? 12 : 16),
                Expanded(
                  child: Text(
                    widget.project!.technicalHighlights[index],
                    style: _pressStart2PTextStyle(
                      fontSize: isMobile ? 8 : 10,
                      color: theme.colorScheme.onBackground,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailSection(String title, String content, IconData icon,
      ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: isMobile ? 16 : 18, color: theme.primaryColor),
              SizedBox(width: isMobile ? 8 : 12),
              Text(
                title,
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 10 : 12,
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 8 : 12),
          Text(
            content,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 8 : 10,
              color: theme.colorScheme.onBackground,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceFrame(
      String imageUrl, ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      constraints: BoxConstraints(
          maxWidth: isMobile ? 280 : 350, maxHeight: isMobile ? 500 : 600),
      child: DeviceFrame(
        device: Devices.ios.iPhone13,
        orientation: Orientation.portrait,
        screen: Image.asset(
          imageUrl,
          fit: BoxFit.contain,
          frameBuilder: (BuildContext context, Widget child, int? frame,
              bool? wasSynchronouslyLoaded) {
            if (frame != null) {
              return child;
            }
            return Container(
              color: theme.cardColor,
              child: Center(
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: theme.cardColor,
              child: Icon(
                widget.project!.icon,
                size: isMobile ? 40 : 60,
                color: theme.primaryColor,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButtons(ThemeData theme, ScreenSize screenSize) {
    final isMobile =
        screenSize == ScreenSize.small || screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: theme.cardColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'EXPLORE THE CODE',
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: theme.primaryColor,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _launchURL(widget.project!.projectUrl),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: theme.colorScheme.onPrimary,
                padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
              ),
              icon: Icon(Icons.code, size: isMobile ? 18 : 20),
              label: Text(
                'VIEW SOURCE CODE ON GITHUB',
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 10 : 12,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}