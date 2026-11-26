import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';
import 'package:toastification/toastification.dart';
import 'package:trdltool/firebase_options.dart';
import 'package:trdltool/logic/custom_scroll_behavior.dart';
import 'package:trdltool/screens/rolechoice_screen.dart';
import 'package:trdltool/signals/version_signal.dart';
import 'package:trdltool/theme/flex_theme.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

// TODO: MCN belt na ontvangen DEI terug naar TRDL, maar beltoon speelt niet af.
// TODO: Opleider wil ook geschiedenis DEI zoals TRDL zien.
// TODO: Opleider wil de DEI eerst zien voor hij belt (knopje met oogje?).

Future<void> main() async {
  // Bind the Flutter framework to the engine.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with the default options for the current platform.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Load app version.
  await loadAppVersion();

  // Run Wakelock to keep the screen on.
  await WakelockPlus.enable();

  // Run the application.
  runApp(const MainEntry());
}

class MainEntry extends SignalWidget {
  const MainEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        scrollBehavior: CustomScrollBehavior(),
        debugShowCheckedModeBanner: false,
        title: 'TRDLtool',
        theme: cThemeData.value,
        home: const RoleChoiceScreen(),
      ),
    );
  }
}
