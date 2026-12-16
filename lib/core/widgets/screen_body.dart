import 'package:flutter/material.dart';

/// Shared page layout: scrollable, padded, and no wider than a comfortable
/// reading width on tablets or in landscape.
class ScreenBody extends StatelessWidget {
  const ScreenBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: children,
        ),
      ),
    );
  }
}
