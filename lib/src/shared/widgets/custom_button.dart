import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool loading;
  final Color? color;
  final IconData? icon;

  const CustomButton({
    required this.label,
    required this.onTap,
    this.loading = false,
    this.color,
    this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      icon: icon != null ? Icon(icon) : SizedBox.shrink(),
      label: loading
          ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
          : Text(label),
      onPressed: loading ? null : onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Theme.of(context).primaryColor
      ),
    ),
  );
}
