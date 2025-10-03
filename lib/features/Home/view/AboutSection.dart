import 'package:flutter/material.dart';
import 'package:start/features/Home/view/HelpersSection.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:start/features/Pro/view/Pros.dart';

class AboutSection extends StatefulWidget {
  final ThemeData theme;
  final ScreenSize screenSize;
  final AppLocalizations? localizations;

  const AboutSection({
    super.key,
    required this.theme,
    required this.screenSize,
    required this.localizations,
  });

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  @override
  Widget build(BuildContext context) {
    final isMobile = widget.screenSize == ScreenSize.small ||
        widget.screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            widget.localizations?.aboutMe ?? 'ABOUT ME',
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 18 : 22,
              color: widget.theme.primaryColor,
            ),
          ),
          SizedBox(height: isMobile ? 25 : 40),
          DefaultTabController(
            length: 4,
            child: SizedBox(
              width: isMobile
                  ? double.infinity
                  : MediaQuery.of(context).size.width * 0.8,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: widget.theme.cardColor,
                      border: Border.all(
                          color: widget.theme.primaryColor, width: 2),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: widget.theme.primaryColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: TabBar(
                      indicator: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.theme.primaryColor,
                            widget.theme.primaryColor.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: widget.theme.primaryColor.withOpacity(0.4),
                            blurRadius: 4,
                            offset: const Offset(1, 1),
                          ),
                        ],
                      ),
                      labelPadding: isMobile
                          ? EdgeInsets.symmetric(horizontal: 8, vertical: 8)
                          : EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      labelColor: widget.theme.colorScheme.onPrimary,
                      unselectedLabelColor:
                          widget.theme.colorScheme.onBackground,
                      labelStyle: _pressStart2PTextStyle(
                        fontSize: isMobile ? 8 : 10,
                        color: widget.theme.colorScheme.onPrimary,
                      ),
                      unselectedLabelStyle: _pressStart2PTextStyle(
                        fontSize: isMobile ? 8 : 10,
                        color: widget.theme.colorScheme.onBackground,
                      ),
                      tabs: isMobile
                          ? [
                              Tab(text: 'PROF'),
                              Tab(text: 'SKILLS'),
                              Tab(text: 'EDU'),
                              Tab(text: 'EXP'),
                            ]
                          : [
                              Tab(text: 'PROFILE'),
                              Tab(text: 'SKILLS'),
                              Tab(text: 'EDUCATION'),
                              Tab(text: 'EXPERIENCE'),
                            ],
                    ),
                  ),
                  SizedBox(height: isMobile ? 20 : 30),
                  SizedBox(
                    height: isMobile ? 350 : 400,
                    child: TabBarView(
                      children: [
                        _buildProfileTab(isMobile),
                        _buildSkillsTab(isMobile),
                        _buildEducationTab(isMobile),
                        _buildExperienceTab(isMobile),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProfileTab(bool isMobile) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 20 : 25),
        decoration: BoxDecoration(
          color: widget.theme.cardColor,
          border: Border.all(color: widget.theme.primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: widget.theme.primaryColor.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MOBILE APP DEVELOPER & FLUTTER SPECIALIST',
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 10 : 12,
                color: widget.theme.primaryColor,
                height: 1.5,
              ),
            ),
            SizedBox(height: isMobile ? 15 : 20),
            Text(
              'Experienced Flutter developer with 3+ years specializing in cross-platform mobile applications. Proven track record of leading development teams and delivering high-performance applications for diverse industries including e-commerce, AR, and social networking.\n\nMy expertise spans the complete development lifecycle from concept to deployment, with a strong focus on creating scalable architectures and engaging user experiences.',
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 10 : 12,
                color: widget.theme.colorScheme.onBackground,
                height: 1.6,
              ),
            ),
            SizedBox(height: isMobile ? 20 : 25),
            _buildInfoSection(
                'SPECIALIZATIONS',
                [
                  '• Cross-Platform Mobile Development',
                  '• AR Integration',
                  '• Scalable App Architecture',
                  '• Team Leadership & Mentoring',
                  '• UI/UX Excellence',
                  '• Performance Optimization'
                ],
                isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsTab(bool isMobile) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 20 : 25),
        decoration: BoxDecoration(
          color: widget.theme.cardColor,
          border: Border.all(color: widget.theme.primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: widget.theme.primaryColor.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildSectionTitle(
                widget.localizations?.technicalSkills ?? 'TECHNICAL EXPERTISE',
                isMobile),
            SizedBox(height: isMobile ? 20 : 25),
            _buildSkillProgress('Flutter/Dart', 0.95, isMobile),
            _buildSkillProgress('Mobile Architecture', 0.90, isMobile),
            _buildSkillProgress('REST API Integration', 0.88, isMobile),
            _buildSkillProgress('State Management', 0.92, isMobile),
            _buildSkillProgress('AR Development', 0.80, isMobile),
            _buildSkillProgress('UI/UX Implementation', 0.87, isMobile),
            SizedBox(height: isMobile ? 25 : 30),
            _buildSectionTitle(
                widget.localizations?.softSkills ?? 'PROFESSIONAL SKILLS',
                isMobile),
            SizedBox(height: isMobile ? 20 : 25),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                SkillChip(label: 'Technical Leadership', theme: widget.theme),
                SkillChip(label: 'Project Management', theme: widget.theme),
                SkillChip(label: 'Team Mentoring', theme: widget.theme),
                SkillChip(label: 'Problem Solving', theme: widget.theme),
                SkillChip(label: 'Client Communication', theme: widget.theme),
                SkillChip(label: 'Agile Methodology', theme: widget.theme),
                SkillChip(
                    label: 'Technical Documentation', theme: widget.theme),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationTab(bool isMobile) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 20 : 25),
        decoration: BoxDecoration(
          color: widget.theme.cardColor,
          border: Border.all(color: widget.theme.primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: widget.theme.primaryColor.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEducationItem(
              'Bachelor of Information Technology Engineering',
              'Damascus University',
              '2020 - 2025',
              [
                'Specialized in Software Engineering & Mobile Development',
                'Thesis: "Advanced AR Integration in E-commerce Applications"',
                'Lead Developer for University Mobile App Project'
              ],
              isMobile,
            ),
            SizedBox(height: isMobile ? 20 : 25),
            _buildEducationItem(
              'Advanced Flutter & Dart Specialization',
              'Google Certified • Online Program',
              '2023',
              [
                'Advanced State Management & Architecture Patterns',
                'Performance Optimization & Native Integration',
                'CI/CD Pipeline Implementation for Mobile Apps'
              ],
              isMobile,
            ),
            SizedBox(height: isMobile ? 20 : 25),
          ],
        ),
      ),
    );
  }

  Widget _buildExperienceTab(bool isMobile) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 20 : 25),
        decoration: BoxDecoration(
          color: widget.theme.cardColor,
          border: Border.all(color: widget.theme.primaryColor, width: 2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: widget.theme.primaryColor.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProjectExperienceItem(
              'Ara\'ak - AR Furniture App',
              'Lead Flutter & AR Developer',
              '2023 - Present',
              [
                'Built IKEA-style AR app with 15,000+ users visualizing 200+ furniture items',
                'Engineered AR rendering pipeline reducing model load time by 70%',
                'Created 200+ photorealistic 3D models with 95% size accuracy',
                'Achieved 60 FPS AR performance on mid-range mobile devices',
                'Drove 30% increase in customer conversion rates for client'
              ],
              isMobile,
            ),
            SizedBox(height: isMobile ? 20 : 25),
            _buildProjectExperienceItem(
              'Real Estate & Automotive Marketplace',
              'Full-Stack Flutter Developer',
              '2023 - 2024',
              [
                'Developed full-stack e-commerce platform serving 5,000+ users',
                'Architected dual-role system supporting 200+ sellers and 4,800+ buyers',
                'Implemented payment gateway processing 1,200+ transactions securely',
                'Reduced search latency by 65% through optimized algorithms',
                'Built responsive UI supporting 10,000+ listings with sub-second load times'
              ],
              isMobile,
            ),
            SizedBox(height: isMobile ? 20 : 25),
            _buildProjectExperienceItem(
              'On-Demand Service Marketplace',
              'Full-Stack Developer & Product Lead',
              '2023 - 2024',
              [
                'Built scalable platform connecting 800+ professionals with 12,000+ customers',
                'Developed intelligent matching algorithm with 88% first-match success rate',
                'Implemented provider verification reducing fake profiles by 92%',
                'Created real-time booking system handling 300+ concurrent sessions',
                'Processed \$150K+ in transaction volume within first 3 months'
              ],
              isMobile,
            ),
            SizedBox(height: isMobile ? 20 : 25),
            _buildProjectExperienceItem(
              'Flutter Development Instructor & Mentor',
              'Technical Instructor',
              '2023 - Present',
              [
                'Authored comprehensive Flutter curriculum for 100+ students',
                'Mentored 15+ students to successful app store deployments',
                'Conducted workshops on Flutter architecture and best practices',
                'Published research on mobile development methodologies',
                'Helped students build portfolio projects from concept to deployment'
              ],
              isMobile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectExperienceItem(String title, String role, String period,
      List<String> achievements, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: widget.theme.primaryColor.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 12 : 14,
              color: widget.theme.primaryColor,
            ),
          ),
          SizedBox(height: 4),
          Text(
            role,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: widget.theme.colorScheme.onBackground,
            ),
          ),
          SizedBox(height: 4),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: widget.theme.primaryColor.withOpacity(0.1),
              border: Border.all(color: widget.theme.primaryColor, width: 1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              period,
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 8 : 10,
                color: widget.theme.primaryColor,
              ),
            ),
          ),
          SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: achievements
                .map((achievement) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(top: 4, right: 8),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: widget.theme.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              achievement,
                              style: _pressStart2PTextStyle(
                                fontSize: isMobile ? 8 : 10,
                                color: widget.theme.colorScheme.onBackground,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
          SizedBox(height: 8),
          Divider(color: widget.theme.dividerTheme.color, height: 1),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, List<String> items, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: _pressStart2PTextStyle(
            fontSize: isMobile ? 10 : 12,
            color: widget.theme.primaryColor,
          ),
        ),
        SizedBox(height: 10),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                item,
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 9 : 11,
                  color: widget.theme.colorScheme.onBackground,
                  height: 1.4,
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildSectionTitle(String title, bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: widget.theme.primaryColor.withOpacity(0.1),
        border: Border.all(color: widget.theme.primaryColor, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: _pressStart2PTextStyle(
          fontSize: isMobile ? 10 : 12,
          color: widget.theme.primaryColor,
        ),
      ),
    );
  }

  Widget _buildSkillProgress(String skill, double value, bool isMobile) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  skill,
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 9 : 11,
                    color: widget.theme.colorScheme.onBackground,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.theme.primaryColor.withOpacity(0.1),
                  border:
                      Border.all(color: widget.theme.primaryColor, width: 1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${(value * 100).toInt()}%',
                  style: _pressStart2PTextStyle(
                    fontSize: 8,
                    color: widget.theme.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Container(
            height: 12,
            decoration: BoxDecoration(
              color: widget.theme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: widget.theme.primaryColor, width: 1),
            ),
            child: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOut,
                  width: MediaQuery.of(context).size.width * 0.6 * value,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        widget.theme.primaryColor,
                        widget.theme.primaryColor.withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: [
                      BoxShadow(
                        color: widget.theme.primaryColor.withOpacity(0.3),
                        blurRadius: 4,
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildEducationItem(String degree, String institution, String period,
      List<String> highlights, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.theme.cardColor,
        border: Border.all(
            color: widget.theme.primaryColor.withOpacity(0.3), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            degree,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: widget.theme.primaryColor,
              height: 1.4,
            ),
          ),
          SizedBox(height: 6),
          Text(
            institution,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 9 : 11,
              color: widget.theme.colorScheme.onBackground,
            ),
          ),
          SizedBox(height: 6),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: widget.theme.primaryColor.withOpacity(0.1),
              border: Border.all(color: widget.theme.primaryColor, width: 1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              period,
              style: _pressStart2PTextStyle(
                fontSize: 8,
                color: widget.theme.primaryColor,
              ),
            ),
          ),
          SizedBox(height: 12),
          ...highlights.map((highlight) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: _pressStart2PTextStyle(
                        fontSize: 8,
                        color: widget.theme.primaryColor,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        highlight,
                        style: _pressStart2PTextStyle(
                          fontSize: 8,
                          color: widget.theme.colorScheme.onBackground,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildExperienceItem(String title, String company, String period,
      List<String> achievements, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.theme.cardColor,
        border: Border.all(
            color: widget.theme.primaryColor.withOpacity(0.3), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 10 : 12,
              color: widget.theme.primaryColor,
            ),
          ),
          SizedBox(height: 4),
          Text(
            company,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 9 : 11,
              color: widget.theme.colorScheme.onBackground,
            ),
          ),
          SizedBox(height: 6),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: widget.theme.primaryColor.withOpacity(0.1),
              border: Border.all(color: widget.theme.primaryColor, width: 1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              period,
              style: _pressStart2PTextStyle(
                fontSize: 8,
                color: widget.theme.primaryColor,
              ),
            ),
          ),
          SizedBox(height: 12),
          ...achievements.map((achievement) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 4, right: 8),
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: widget.theme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        achievement,
                        style: _pressStart2PTextStyle(
                          fontSize: 8,
                          color: widget.theme.colorScheme.onBackground,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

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
}
