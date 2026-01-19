import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

/// Accessibility wrapper for widgets
class AccessibilityWrapper extends StatelessWidget {
  final Widget child;
  final String? label;
  final String? hint;
  final String? value;
  final bool? isButton;
  final bool? isHeader;
  final VoidCallback? onTap;

  const AccessibilityWrapper({
    super.key,
    required this.child,
    this.label,
    this.hint,
    this.value,
    this.isButton,
    this.isHeader,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      hint: hint,
      value: value,
      button: isButton ?? false,
      header: isHeader ?? false,
      onTap: onTap,
      child: child,
    );
  }
}

/// Accessible card wrapper
class AccessibleCard extends StatelessWidget {
  final Widget child;
  final String label;
  final String? hint;
  final VoidCallback? onTap;

  const AccessibleCard({
    super.key,
    required this.child,
    required this.label,
    this.hint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      hint: hint,
      button: onTap != null,
      onTap: onTap,
      child: Card(
        child: child,
      ),
    );
  }
}

/// Accessible text widget
class AccessibleText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final String? semanticLabel;
  final TextAlign? textAlign;

  const AccessibleText({
    super.key,
    required this.text,
    this.style,
    this.semanticLabel,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel ?? text,
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
      ),
    );
  }
}

