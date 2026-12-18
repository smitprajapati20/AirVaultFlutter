import 'package:material_ui/material_ui.dart';
import 'core/theme/app_theme.dart';
import 'features/health/presentation/health_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Industrial App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HealthScreen(),
    );
  }
}
