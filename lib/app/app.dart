
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../core/core.dart';
import 'main_shell.dart';

class SajjelniApp extends StatelessWidget {
  const SajjelniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سجّلني | Sajjelni',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (_, __) => const Locale('ar'),
      // Single RTL wrapper — all children inherit automatically
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const MainShell(),
      },
    );
  }
}
