import 'package:material_ui/material_ui.dart';

import '../core/theme/app_constants.dart';

/// Placeholder destination for Stage 1 Screen 2 (Executive Dashboard).
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Executive Dashboard'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Text(
            'Executive Dashboard — Coming in Next Feature',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
