import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum 4',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

// ================= HOME PAGE =================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff0f172a),
              Color(0xff1e3a8a),
              Color(0xff2563eb),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 20),

                const Text(
                  "Praktikum 4",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                )
                    .animate()
                    .fade(duration: 800.ms)
                    .slideX(begin: -0.5),

                const SizedBox(height: 10),

                const Text(
                  "Navigasi • Form • API • FutureBuilder",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 40),

                // FORM PAGE
                buildMenuCard(
                  context,
                  title: "Form Mahasiswa",
                  subtitle: "Input data ke MockAPI",
                  icon: Icons.edit_note_rounded,
                  color: Colors.orange,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FormPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                // API PAGE
                buildMenuCard(
                  context,
                  title: "Data Mahasiswa",
                  subtitle: "Menampilkan data API",
                  icon: Icons.cloud_download_rounded,
                  color: Colors.green,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ApiPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // GESTURE DETECTOR
                GestureDetector(

                  onTap: () {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "GestureDetector ditekan",
                        ),
                      ),
                    );
                  },

                  onLongPress: () {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Long Press berhasil",
                        ),
                      ),
                    );
                  },

                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.white.withOpacity(0.12),

                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),

                    child: const Row(
                      children: [

                        Icon(
                          Icons.touch_app_rounded,
                          color: Colors.white,
                          size: 35,
                        ),

                        SizedBox(width: 15),

                        Expanded(
                          child: Text(
                            "Tap atau tekan lama card ini",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    .animate(
                  onPlay: (controller) =>
                      controller.repeat(reverse: true),
                )
                    .shimmer(duration: 2.seconds),

                const Spacer(),

                const Center(
                  child: Text(
                    "Flutter Modern UI",
                    style: TextStyle(
                      color: Colors.white60,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildMenuCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color color,
        required VoidCallback onTap,
      }) {

    return GestureDetector(

      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(22),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Icon(
                icon,
                color: color,
                size: 35,
              ),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios_rounded),
          ],
        ),
      ),
    )
        .animate()
        .fade(duration: 600.ms)
        .slideY(begin: 0.3);
  }
}

// ================= FORM PAGE =================

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final nimController = TextEditingController();

  // FUNCTION POST API
  Future<void> tambahMahasiswa() async {

    final response = await http.post(

      Uri.parse(
        'https://69fc12e8fce564e259174008.mockapi.io/mahasiswa',
      ),

      headers: {
        'Content-Type': 'application/json',
      },

      body: jsonEncode({

        'nama': namaController.text,
        'nim': nimController.text,
      }),
    );

    if (response.statusCode == 201) {

      showDialog(
        context: context,

        builder: (_) {

          return AlertDialog(
            title: const Text("Berhasil"),

            content: const Text(
              "Data berhasil ditambahkan",
            ),

            actions: [

              TextButton(
                onPressed: () {

                  Navigator.pop(context);

                  namaController.clear();
                  nimController.clear();
                },

                child: const Text("OK"),
              ),
            ],
          );
        },
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Gagal menambahkan data",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Form Mahasiswa"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // NAMA
              TextFormField(
                controller: namaController,

                decoration: InputDecoration(
                  labelText: "Nama",

                  prefixIcon: const Icon(Icons.person),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Nama wajib diisi";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // NIM
              TextFormField(
                controller: nimController,

                decoration: InputDecoration(
                  labelText: "NIM",

                  prefixIcon: const Icon(Icons.badge),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "NIM wajib diisi";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              // BUTTON SUBMIT
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(

                  onPressed: () async {

                    if (_formKey.currentState!.validate()) {

                      await tambahMahasiswa();
                    }
                  },

                  icon: const Icon(Icons.send),

                  label: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              )
                  .animate()
                  .fade(duration: 600.ms)
                  .scale(),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= API PAGE =================

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  // GET API
  Future<List<dynamic>> fetchMahasiswa() async {

    final response = await http.get(

      Uri.parse(
        'https://69fc12e8fce564e259174008.mockapi.io/mahasiswa',
      ),
    );

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      throw Exception("Gagal mengambil data");
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
      ),

      body: FutureBuilder(

        future: fetchMahasiswa(),

        builder: (context, snapshot) {

          // LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ERROR
          else if (snapshot.hasError) {

            return const Center(
              child: Text("Terjadi Error"),
            );
          }

          // SUCCESS
          else {

            final data = snapshot.data as List;

            return ListView.builder(

              padding: const EdgeInsets.all(15),

              itemCount: data.length,

              itemBuilder: (_, i) {

                return Container(

                  margin: const EdgeInsets.only(bottom: 15),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: ListTile(

                    contentPadding:
                    const EdgeInsets.all(20),

                    leading: CircleAvatar(
                      radius: 28,

                      child: Text(
                        "${data[i]['id']}",
                      ),
                    ),

                    title: Text(

                      data[i]['nama'],

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),

                      child: Text(
                        data[i]['nim'],
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fade(duration: 500.ms)
                    .slideX(begin: 0.2);
              },
            );
          }
        },
      ),
    );
  }
}