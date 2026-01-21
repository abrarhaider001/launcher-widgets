import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:launcher_shortcuts/launcher_shortcuts.dart';

import 'controllers/shortcut_controller.dart';
import 'views/launcher_management_view.dart';
import 'views/page1.dart';
import 'views/page2.dart';
import 'views/page3.dart';
import 'views/page4.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize LauncherShortcuts plugin
  await LauncherShortcuts.initialize();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Launcher Shortcuts Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialBinding: BindingsBuilder(() {
        Get.put(ShortcutController());
      }),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const LauncherManagementView()),
        GetPage(name: '/page1', page: () => const Page1()),
        GetPage(name: '/page2', page: () => const Page2()),
        GetPage(name: '/page3', page: () => const Page3()),
        GetPage(name: '/page4', page: () => const Page4()),
      ],
    );
  }
}
