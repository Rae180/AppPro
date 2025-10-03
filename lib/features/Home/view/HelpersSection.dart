import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SkillChip extends StatelessWidget {
  final String label;
  final ThemeData theme;

  const SkillChip({super.key, required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          fontFamily: 'PressStart2P',
          fontSize: 10,
          color: theme.colorScheme.onPrimary,
        ),
      ),
      backgroundColor: theme.primaryColor,
    );
  }
}

class ContactForm extends StatefulWidget {
  final Function(String, String, String) onSubmit;
  final ThemeData theme;
  final bool isMobile;
  final AppLocalizations? localizations;

  const ContactForm(
      {super.key,
      required this.onSubmit,
      required this.theme,
      required this.isMobile,
      this.localizations});

  @override
  _ContactFormState createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _messageFocusNode = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmit(
        _nameController.text,
        _emailController.text,
        _messageController.text,
      );

      // Clear the form
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.localizations?.messageSent ?? 'Message sent successfully!',
            style: TextStyle(
              fontFamily: 'PressStart2P',
              fontSize: widget.isMobile ? 8 : 10,
              color: widget.theme.colorScheme.onPrimary,
            ),
          ),
          backgroundColor: widget.theme.primaryColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(widget.isMobile ? 15 : 20),
      decoration: BoxDecoration(
        color: widget.theme.cardColor,
        border: Border.all(
            color: widget.theme.primaryColor.withOpacity(0.3), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.localizations?.sendMessage ?? 'SEND ME A MESSAGE',
              style: TextStyle(
                fontFamily: 'PressStart2P',
                fontSize: widget.isMobile ? 12 : 14,
                color: widget.theme.primaryColor,
              ),
            ),
            SizedBox(height: widget.isMobile ? 15 : 20),
            TextFormField(
              focusNode: _nameFocusNode,
              controller: _nameController,
              decoration: InputDecoration(
                labelText: widget.localizations?.yourName ?? 'Your Name',
                labelStyle: TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: widget.isMobile ? 8 : 10,
                  color: widget.theme.colorScheme.onBackground,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                      color: widget.theme.primaryColor.withOpacity(0.3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      BorderSide(color: widget.theme.primaryColor, width: 1.5),
                ),
              ),
              style: TextStyle(
                fontFamily: 'PressStart2P',
                fontSize: widget.isMobile ? 8 : 10,
                color: widget.theme.colorScheme.onBackground,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return widget.localizations?.nameRequired ??
                      'Please enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: widget.isMobile ? 10 : 15),
            TextFormField(
              focusNode: _emailFocusNode,
              controller: _emailController,
              decoration: InputDecoration(
                labelText: widget.localizations?.yourEmail ?? 'Your Email',
                labelStyle: TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: widget.isMobile ? 8 : 10,
                  color: widget.theme.colorScheme.onBackground,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                      color: widget.theme.primaryColor.withOpacity(0.3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      BorderSide(color: widget.theme.primaryColor, width: 1.5),
                ),
              ),
              style: TextStyle(
                fontFamily: 'PressStart2P',
                fontSize: widget.isMobile ? 8 : 10,
                color: widget.theme.colorScheme.onBackground,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return widget.localizations?.emailRequired ??
                      'Please enter your email';
                }
                if (!value.contains('@')) {
                  return widget.localizations?.validEmail ??
                      'Please enter a valid email';
                }
                return null;
              },
            ),
            SizedBox(height: widget.isMobile ? 10 : 15),
            TextFormField(
              focusNode: _messageFocusNode,
              controller: _messageController,
              maxLines: widget.isMobile ? 4 : 5,
              decoration: InputDecoration(
                labelText: widget.localizations?.yourMessage ?? 'Your Message',
                labelStyle: TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: widget.isMobile ? 8 : 10,
                  color: widget.theme.colorScheme.onBackground,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                      color: widget.theme.primaryColor.withOpacity(0.3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      BorderSide(color: widget.theme.primaryColor, width: 1.5),
                ),
              ),
              style: TextStyle(
                fontFamily: 'PressStart2P',
                fontSize: widget.isMobile ? 8 : 10,
                color: widget.theme.colorScheme.onBackground,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return widget.localizations?.messageRequired ??
                      'Please enter a message';
                }
                if (value.length < 10) {
                  return widget.localizations?.messageLength ??
                      'Message should be at least 10 characters long';
                }
                return null;
              },
            ),
            SizedBox(height: widget.isMobile ? 15 : 20),
            ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.theme.primaryColor,
                foregroundColor: widget.theme.colorScheme.onPrimary,
                padding: EdgeInsets.symmetric(
                  horizontal: widget.isMobile ? 15 : 20,
                  vertical: widget.isMobile ? 12 : 14,
                ),
              ),
              child: Text(
                widget.localizations?.sendMessageButton ?? 'SEND MESSAGE',
                style: TextStyle(
                  fontFamily: 'PressStart2P',
                  fontSize: widget.isMobile ? 8 : 10,
                  color: widget.theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
