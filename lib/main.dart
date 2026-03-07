import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'router.dart';
import 'theme/oya_theme.dart';
import 'services/language_provider.dart';
import 'services/app_state.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Hydrate persisted state before first frame
  final langProvider = LanguageProvider();
  await langProvider.init();

  final appState = AppState();
  await appState.init();

  final notificationService = NotificationService();
  // Start polling if already logged in
  if (appState.userId != null) {
    await notificationService.init(appState.userId!);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: langProvider),
        ChangeNotifierProvider.value(value: appState),
        ChangeNotifierProvider.value(value: notificationService),
      ],
      child: const OyaApp(),
    ),
  );
}

class OyaApp extends StatelessWidget {
  const OyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'OYA',
      debugShowCheckedModeBanner: false,
      theme: OyaTheme.theme,
      routerConfig: oyaRouter,
      builder: (context, child) {
        // Global notification banner overlay (equivalent to NotificationService.tsx render)
        return Consumer<NotificationService>(
          builder: (context, svc, _) {
            return Stack(
              children: [
                child!,
                if (svc.showBanner && svc.currentBanner != null)
                  OyaNotificationBanner(
                    notification: svc.currentBanner!,
                    onDismiss: svc.dismissBanner,
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
