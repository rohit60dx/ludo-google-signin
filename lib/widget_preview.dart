import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

// Simple example
// import 'package:notifly/main.dart';   // abhi comment kar de agar crash kare

@Preview(name: "Basic Button Preview")
Widget previewMyButton() {
  return Material(
    child: Center(
      child: ElevatedButton(
        onPressed: () {},
        child: const Text("Hello Preview!"),
      ),
    ),
  );
}

@Preview(name: "Dark Mode Button")
Widget previewDarkButton() {
  return MaterialApp(
    theme: ThemeData.dark(),
    home: const Scaffold(
      body: Center(child: Text("Dark Mode Preview")),
    ),
  );
}

@Preview(name: "My Home Page")
Widget previewHomePage() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text("Preview Chal Gaya! 🔥")),
      body: const Center(child: Text("Ab full app bhi daal sakta hai")),
    ),
  );
  // Jab pura app preview karna ho to niche wala uncomment karna
  // (lekin pehle Stripe wali cheezein conditional bana)
  // return const MyApp();
}