import 'package:flutter/material.dart';
import 'package:start/features/Pro/view/Pros.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class ProjectsSection extends StatefulWidget {
  final List<Project> projects;
  final ThemeData theme;
  final ScreenSize screenSize;
  final AppLocalizations? localizations;
  final Function(Project) onProjectTap;
  final Function(String) onUrlLaunch;

  const ProjectsSection({
    super.key,
    required this.projects,
    required this.theme,
    required this.screenSize,
    required this.localizations,
    required this.onProjectTap,
    required this.onUrlLaunch,
  });

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  @override
  Widget build(BuildContext context) {
    final isMobile = widget.screenSize == ScreenSize.small ||
        widget.screenSize == ScreenSize.normal;

    return Container(
      padding: EdgeInsets.all(isMobile ? 15 : 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              widget.localizations?.featuredProjects ?? 'FEATURED PROJECTS',
              style: _pressStart2PTextStyle(
                fontSize: isMobile ? 16 : 22,
                color: widget.theme.primaryColor,
              ),
            ),
          ),
          SizedBox(height: isMobile ? 8 : 15),
          Text(
            widget.localizations?.projectsSubtitle ??
                'Large-scale applications built with Flutter, Firebase, and modern architectures',
            textAlign: TextAlign.center,
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 8 : 12,
              color: widget.theme.colorScheme.onBackground,
            ),
          ),
          SizedBox(height: isMobile ? 20 : 40),
          ...widget.projects.map((project) => Column(
                children: [
                  _buildProjectCard(project, isMobile),
                  SizedBox(height: isMobile ? 20 : 40),
                ],
              )),
        ],
      ),
    );
  }

  Widget _buildProjectCard(Project project, bool isMobile) {
    return GestureDetector(
      onTap: () => widget.onProjectTap(project),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: EdgeInsets.all(isMobile ? 12 : 25),
          decoration: BoxDecoration(
            border: Border.all(
                color: widget.theme.primaryColor.withOpacity(0.2), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(project.icon,
                      color: widget.theme.primaryColor,
                      size: isMobile ? 28 : 36),
                  SizedBox(width: isMobile ? 12 : 20),
                  Expanded(
                    child: Text(
                      project.title,
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 12 : 16,
                        color: widget.theme.colorScheme.onBackground,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 12 : 20),
              Text(
                project.description,
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 8 : 12,
                  color: widget.theme.colorScheme.onBackground,
                  height: 1.4,
                ),
              ),
              SizedBox(height: isMobile ? 12 : 20),
              Text(
                widget.localizations?.technologiesUsed ?? 'TECHNOLOGIES USED:',
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 8 : 12,
                  color: widget.theme.primaryColor,
                ),
              ),
              SizedBox(height: isMobile ? 8 : 15),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: project.technologies.map((tech) {
                  return Chip(
                    label: Text(
                      tech,
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 6 : 10,
                        color: widget.theme.primaryColor,
                      ),
                    ),
                    backgroundColor: widget.theme.primaryColor.withOpacity(0.1),
                    side: BorderSide(
                        color: widget.theme.primaryColor.withOpacity(0.3)),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  );
                }).toList(),
              ),
              SizedBox(height: isMobile ? 12 : 20),
              Text(
                widget.localizations?.keyFeatures ?? 'KEY FEATURES:',
                style: _pressStart2PTextStyle(
                  fontSize: isMobile ? 8 : 12,
                  color: widget.theme.primaryColor,
                ),
              ),
              SizedBox(height: isMobile ? 8 : 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: project.features.map((feature) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_circle,
                            size: 14, color: widget.theme.primaryColor),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            feature,
                            style: _pressStart2PTextStyle(
                              fontSize: isMobile ? 7 : 10,
                              color: widget.theme.colorScheme.onBackground,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: isMobile ? 12 : 20),
              Align(
                alignment: Alignment.centerRight,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: ElevatedButton(
                    onPressed: () => widget.onUrlLaunch(project.projectUrl),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.theme.primaryColor,
                      foregroundColor: widget.theme.colorScheme.onPrimary,
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 20,
                        vertical: isMobile ? 8 : 12,
                      ),
                    ),
                    child: Text(
                      widget.localizations?.viewProject ?? 'VIEW PROJECT',
                      style: _pressStart2PTextStyle(
                        fontSize: isMobile ? 7 : 10,
                        color: widget.theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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