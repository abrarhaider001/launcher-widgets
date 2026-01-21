import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:launcher_shortcuts/launcher_shortcuts.dart';

class ShortcutController extends GetxController {
  /// The route that needs to be navigated to.
  final Rx<String?> pendingRoute = Rx<String?>(null);

  @override
  void onInit() {
    super.onInit();
    _listenToShortcuts();

    // Listen to changes in pendingRoute and navigate automatically
    ever(pendingRoute, (String? route) {
      if (route != null) {
        _handleNavigation(route);
      }
    });
  }

  void _listenToShortcuts() {
    LauncherShortcuts.shortcutStream.listen(
      (String route) {
        debugPrint("ShortcutController: Shortcut triggered for route: $route");
        pendingRoute.value = route;
      },
      onError: (err) {
        debugPrint("ShortcutController: Error in shortcut stream: $err");
      },
    );
  }

  void _handleNavigation(String route) {
    debugPrint("ShortcutController: Navigating to $route");
    // Get.toNamed pushes a new screen.
    // If you want to clear stack or replace, use Get.offNamed or similar logic.
    // For this requirement "Open its corresponding page directly", simple push is fine
    // or we can ensure we don't stack duplicates.
    Get.toNamed(route);

    // Clear the pending route after navigation is initiated
    // We use a small delay or just set it null to avoid re-triggering immediately if logic changes
    pendingRoute.value = null;
  }

  Future<void> registerShortcuts() async {
    try {
      await LauncherShortcuts.setShortcuts([
        ShortcutItem(
          type: '/page1',
          localizedTitle: 'Page 1',
          androidConfig: AndroidConfig(icon: 'assets/launcher/page1.png'),
          iosConfig: IosConfig(
            icon: 'page1',
            localizedSubtitle: 'Go to Page 1',
          ),
        ),
        ShortcutItem(
          type: '/page2',
          localizedTitle: 'Page 2',
          androidConfig: AndroidConfig(icon: 'assets/launcher/page2.png'),
          iosConfig: IosConfig(
            icon: 'page2',
            localizedSubtitle: 'Go to Page 2',
          ),
        ),
        ShortcutItem(
          type: '/page3',
          localizedTitle: 'Page 3',
          androidConfig: AndroidConfig(icon: 'assets/launcher/page3.png'),
          iosConfig: IosConfig(
            icon: 'page3',
            localizedSubtitle: 'Go to Page 3',
          ),
        ),
        ShortcutItem(
          type: '/page4',
          localizedTitle: 'Page 4',
          androidConfig: AndroidConfig(icon: 'assets/launcher/page4.png'),
          iosConfig: IosConfig(
            icon: 'page4',
            localizedSubtitle: 'Go to Page 4',
          ),
        ),
      ]);
      Get.snackbar(
        'Success',
        'Shortcuts Registered Successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      debugPrint("ShortcutController: Shortcuts registered successfully");
    } catch (e) {
      debugPrint("ShortcutController: Error registering shortcuts: $e");
      Get.snackbar(
        'Error',
        'Failed to register shortcuts',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> clearShortcuts() async {
    try {
      await LauncherShortcuts.clearShortcuts();
      Get.snackbar(
        'Success',
        'Shortcuts Cleared Successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      debugPrint("ShortcutController: Shortcuts cleared successfully");
    } catch (e) {
      debugPrint("ShortcutController: Error clearing shortcuts: $e");
      Get.snackbar(
        'Error',
        'Failed to clear shortcuts',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
