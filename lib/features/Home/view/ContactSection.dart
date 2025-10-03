import 'package:flutter/material.dart';
import 'package:start/features/Home/view/HelpersSection.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:start/features/Pro/view/Pros.dart';


class ContactSection extends StatefulWidget {
  final ThemeData theme;
  final ScreenSize screenSize;
  final AppLocalizations? localizations;
  final VoidCallback onDownloadResume;
  final Function(String) onUrlLaunch;
  final Function(String, String, String) onSubmitContactForm;

  const ContactSection({
    super.key,
    required this.theme,
    required this.screenSize,
    required this.localizations,
    required this.onDownloadResume,
    required this.onUrlLaunch,
    required this.onSubmitContactForm,
  });

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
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
            widget.localizations?.contactMeSection ?? 'CONTACT ME',
            style: _pressStart2PTextStyle(
              fontSize: isMobile ? 18 : 22,
              color: widget.theme.primaryColor,
            ),
          ),
          SizedBox(height: isMobile ? 25 : 40),
          isMobile
              ? Column(
                  children: [
                    Column(
                      children: [
                        _buildContactItem(
                          Icons.email,
                          'riorae436@gmail.com',
                          () =>
                              widget.onUrlLaunch('mailto:riorae436@gmail.com'),
                          isMobile,
                        ),
                        SizedBox(height: 15),
                        _buildContactItem(
                          Icons.phone,
                          '+963 996 736 575',
                          () => widget.onUrlLaunch('tel:+963996736575'),
                          isMobile,
                        ),
                        SizedBox(height: 15),
                        _buildContactItem(
                          Icons.link,
                          'linkedin.com',
                          () => widget.onUrlLaunch(
                              'https://linkedin.com/in/ali-hassn-1b2a73296'),
                          isMobile,
                        ),
                        SizedBox(height: 15),
                        _buildContactItem(
                          Icons.code,
                          'github.com/Rae180',
                          () => widget.onUrlLaunch('https://github.com/Rae180'),
                          isMobile,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: widget.onDownloadResume,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.theme.primaryColor,
                        foregroundColor: widget.theme.colorScheme.onPrimary,
                      ),
                      icon: const Icon(Icons.download, size: 18),
                      label: Text(
                        widget.localizations?.downloadResume ??
                            'DOWNLOAD RESUME',
                        style: _pressStart2PTextStyle(
                          fontSize: isMobile ? 8 : 10,
                          color: widget.theme.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    ContactForm(
                        onSubmit: widget.onSubmitContactForm,
                        theme: widget.theme,
                        isMobile: isMobile,
                        localizations: widget.localizations),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          _buildContactItem(
                            Icons.email,
                            'riorae436@gmail.com',
                            () => widget
                                .onUrlLaunch('mailto:riorae436@gmail.com'),
                            isMobile,
                          ),
                          SizedBox(height: 20),
                          _buildContactItem(
                            Icons.phone,
                            '+963 996 736 575',
                            () => widget.onUrlLaunch('tel:+963996736575'),
                            isMobile,
                          ),
                          SizedBox(height: 20),
                          _buildContactItem(
                            Icons.link,
                            'linkedin.com',
                            () => widget.onUrlLaunch(
                                'https://linkedin.com/in/ali-hassn-1b2a73296'),
                            isMobile,
                          ),
                          SizedBox(height: 20),
                          _buildContactItem(
                            Icons.code,
                            'github.com/Rae180',
                            () =>
                                widget.onUrlLaunch('https://github.com/Rae180'),
                            isMobile,
                          ),
                          SizedBox(height: 25),
                          ElevatedButton.icon(
                            onPressed: widget.onDownloadResume,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.theme.primaryColor,
                              foregroundColor:
                                  widget.theme.colorScheme.onPrimary,
                            ),
                            icon: const Icon(Icons.download, size: 18),
                            label: Text(
                              widget.localizations?.downloadResume ??
                                  'DOWNLOAD RESUME',
                              style: _pressStart2PTextStyle(
                                fontSize: isMobile ? 8 : 10,
                                color: widget.theme.colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 40),
                    Expanded(
                      flex: 2,
                      child: ContactForm(
                          onSubmit: widget.onSubmitContactForm,
                          theme: widget.theme,
                          isMobile: isMobile,
                          localizations: widget.localizations),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
      IconData icon, String text, VoidCallback onTap, bool isMobile) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(isMobile ? 12 : 15),
          decoration: BoxDecoration(
            color: widget.theme.cardColor,
            border: Border.all(
                color: widget.theme.primaryColor.withOpacity(0.3), width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(icon,
                  color: widget.theme.primaryColor, size: isMobile ? 20 : 24),
              SizedBox(width: isMobile ? 15 : 20),
              Expanded(
                child: Text(
                  text,
                  style: _pressStart2PTextStyle(
                    fontSize: isMobile ? 10 : 12,
                    color: widget.theme.colorScheme.onBackground,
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
