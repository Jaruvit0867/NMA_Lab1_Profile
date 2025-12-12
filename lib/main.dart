import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.dark,   // บังคับ dark mode
      home: const MyHomePage(title: 'Profile Card'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }
  Future<void> openGitHub() async {
    final url = Uri.parse("https://github.com/Jaruvit0867");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [

            // ---- KK University watermark background ----
            Positioned(
              top: -80,
              left: 20,
              child: Opacity(
                opacity: 0.1,
                child: Image.asset(
                  "assets/images/logo_kku.png",
                  width: 600,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // ---- Card ----
            Container(
              width: 330,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.10),   // modern translucent
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.15)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // ---- Profile Image ----
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Colors.deepPurple, Colors.blueAccent],
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/profile.png",
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Name
                  const Text(
                    'Jaruvit Sangkaewsirikul',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 18),

                  Divider(
                    thickness: 1,
                    color: Colors.white.withOpacity(0.2),
                  ),

                  const SizedBox(height: 20),

                  // Student ID Row
                  Row(
                    children: const [
                      Icon(Icons.confirmation_number, size: 26, color: Colors.deepPurple),
                      SizedBox(width: 12),
                      Text('653450086-7', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Major Row
                  Row(
                    children: const [
                      Icon(Icons.school, size: 26, color: Colors.blueAccent),
                      SizedBox(width: 12),
                      Text('CIS', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // University Row
                  Row(
                    children: const [
                      Icon(Icons.location_city, size: 26, color: Colors.green),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Khon Kaen University',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.github,
                        color: Colors.white,
                        size: 26,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: openGitHub,
                          child: const Text(
                            'https://github.com/Jaruvit0867',
                            style: TextStyle(
                              color: Colors.lightBlueAccent,
                              fontSize: 16,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      )




      
    );
  }
}
