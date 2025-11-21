import 'package:background_task/api/api_services.dart';
import 'package:background_task/widgets/button-widget.dart';
import 'package:background_task/widgets/common-text-widget.dart';
import 'package:background_task/widgets/common_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const MethodChannel _channel = MethodChannel('bg_service_channel');

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController nameController = TextEditingController();
  bool isRunning = false;
  int counter = 0;
  bool isTenantAvailable = false;
  int tenantId = 0;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _checkStatus();
    getTenantStatus();
    _channel.setMethodCallHandler((call) async {
      if (call.method == "counter_update") {
        setState(() => counter = call.arguments as int);
      }
    });
  }

  Future<void> getTenantStatus() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool("isTenantAvailable") != null) {
      setState(() {
        isTenantAvailable = prefs.getBool("isTenantAvailable") ?? false;
      });
    } else {
      debugPrint("Tenant Set Nahi hai");
    }
  }

  Future<void> _checkStatus() async {
    final status = await _channel.invokeMethod('isServiceRunning') ?? false;
    setState(() => isRunning = status);
  }

  Future<void> _start() async {
    await _channel.invokeMethod('setTenantId', {'tenantId': tenantId});

    await _channel.invokeMethod('startService');

    setState(() => isRunning = true);
  }


  Future<void> _stop() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("current_tenant_id"); // ← YE LINE ADD KAR DO
    await prefs.setBool("isTenantAvailable", false);
    await _channel.invokeMethod('stopService');
    setState(() {
      isTenantAvailable = false;
      isRunning = false;
      counter = 0;
    });
  }

  // Call it like this
  Future<void> getTenantId() async {
    isLoading = true;
    setState(() {});
    try {
      final model = await ApiService.getTenantId(
        tenantName: nameController.text.trim(),
      );

      if (model.result != null && model.result!.tenantId != null) {
        tenantId = model.result!.tenantId!;
        final prefs = await SharedPreferences.getInstance();
        debugPrint("----------------------$tenantId---------------------");
        // ← YE 3 LINES ZAROORI HAIN
        await prefs.setInt("current_tenant_id", tenantId);
        await prefs.setBool("isTenantAvailable", true);
        await prefs.setInt(
          "current_tenant_id",
          tenantId,
        ); // Double save for safety

        // Agar service chal rahi hai to restart kar do taaki new tenantId load ho
        if (isRunning) {
          await _channel.invokeMethod('stopService');
          await Future.delayed(const Duration(milliseconds: 800));
          await _channel.invokeMethod('startService');
        }

        setState(() {
          isTenantAvailable = true;
          isLoading = false;
        });
      }
    } catch (e) {
      isLoading = false;
      setState(() {});
      DialogHelper.error(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: DialogHelper.navigatorKey,
      home: Scaffold(
        backgroundColor: Colors.grey[900],
        appBar: AppBar(
          title: const Text(
            "SMS Logger",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.black,
        ),
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : isTenantAvailable
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isRunning ? Icons.shield : Icons.shield_outlined,
                      size: 120,
                      color: isRunning ? Colors.green : Colors.red,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Status: ${isRunning ? "RUNNING" : "STOPPED"}",
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Text("Live Count: $counter", style: const TextStyle(fontSize: 24, color: Colors.cyan)),
                    const SizedBox(height: 50),
                    ElevatedButton(
                      onPressed: isRunning ? null : _start,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        "START SERVICE",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: isRunning ? _stop : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.all(20),
                      ),
                      child: const Text(
                        "STOP SERVICE",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        "Test App on Kill Mode",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(15.0),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Please Enter Tenant Name",
                        style: TextStyle(color: Colors.white),
                      ),

                      SizedBox(height: 10),
                      modernTextFormField(
                        controller: nameController,
                        hintText: "Full Name",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                          color: Colors.indigo,
                        ),
                      ),
                      SizedBox(height: 10),

                      normalButton(
                        title: "Submit",
                        onPressed: () {
                          if (nameController.text.isNotEmpty) {
                            getTenantId();
                          } else {
                            DialogHelper.error('Please Enter Tenant Name');
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
