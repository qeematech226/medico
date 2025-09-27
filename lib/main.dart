import 'dart:io';

import 'package:flutter/material.dart';
// import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webviewApp/utils.dart';
import 'package:webviewApp/webview_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
  // await FlutterWindowManagerPlus.addFlags(FlutterWindowManagerPlus.FLAG_SECURE);

  if (haveMicAccess) {
    await Permission.microphone.request();
  }
  if (haveStorageAccess) {
    if (Platform.isAndroid) {
      await Permission.storage.request();
      await Permission.manageExternalStorage.request();
    } else {
      await Permission.mediaLibrary.request();
    }
  }
  if (haveCameraAccess) {
    await Permission.camera.request();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WebViewScreen(),
    );
  }
}
