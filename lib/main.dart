import 'package:flutter/material.dart';
import 'app/app.dart';

/// Entry point — initialise Flutter bindings and launch the app.
/// No business logic lives here.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SajjelniApp());
}
