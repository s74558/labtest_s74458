//S74558
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NADMA - Flood Victim',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F6FB),
      ),
      home: const RegisterScreen(),
    );
  }
}

// ================= REGISTER SCREEN =================

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final icController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    icController.dispose();
    super.dispose();
  }

  void register() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const DashboardPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Account'),
        backgroundColor: const Color(0xFF536DFE),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                          .hasMatch(value.trim())) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: icController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'IC No',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^\d{6}-?\d{2}-?\d{4}$')
                          .hasMatch(value.trim())) {
                    return 'Enter a valid IC number';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF536DFE),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),
                  child: const Text('Register'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= DASHBOARD SCREEN =================

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  final nameController = TextEditingController();
  final icController = TextEditingController();
  final searchController = TextEditingController();

  List<Map<String, String>> victims = [
    {
      'name': 'Ahmad Bin Ali',
      'ic': '850101-11-5123',
    },
    {
      'name': 'Nur Aina Hassan',
      'ic': '920315-11-5068',
    },
  ];

  void addVictim() {
    String name = nameController.text.trim();
    String ic = icController.text.trim();

    if (name.isEmpty || ic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter Name and IC No'),
        ),
      );
      return;
    }

    setState(() {
      victims.add({
        'name': name,
        'ic': ic,
      });

      nameController.clear();
      icController.clear();
    });
  }

  void deleteVictim(int index) {
    setState(() {
      victims.removeAt(index);
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    icController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final filteredVictims = victims.where((victim) {
      final search = searchController.text.toLowerCase();

      return victim['name']!.toLowerCase().contains(search) ||
          victim['ic']!.toLowerCase().contains(search);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF536DFE),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // Dashboard Card

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: const Color(0xFF536DFE),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Total Victims',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${victims.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Flood Victims Management',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Search Function

            TextField(
              controller: searchController,

              decoration: InputDecoration(
                hintText: 'Search for Victims...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {});
              },
            ),

            const SizedBox(height: 15),

            // Add Victim

            TextField(
              controller: nameController,

              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: icController,
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'IC No',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                onPressed: addVictim,

                icon: const Icon(Icons.add),

                label: const Text('Add Victims'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF536DFE),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Victims List',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Victims List

            Expanded(
              child: ListView.builder(
                itemCount: filteredVictims.length,

                itemBuilder: (context, index) {

                  final victim = filteredVictims[index];

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 10),

                    child: ListTile(

                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE0E5FF),

                        child: Icon(
                          Icons.person,
                          color: Color(0xFF536DFE),
                        ),
                      ),

                      title: Text(victim['name']!),

                      subtitle: Text('IC No: ${victim['ic']}'),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfileCard(
                              name: victim['name']!,
                              ic: victim['ic']!,
                            ),
                          ),
                        );
                      },

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        onPressed: () {
                          final actualIndex =
                          victims.indexOf(victim);

                          if (actualIndex != -1) {
                            deleteVictim(actualIndex);
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= PROFILE SCREEN =================

class ProfileCard extends StatelessWidget {
  final String name;
  final String ic;

  const ProfileCard({
    super.key,
    required this.name,
    required this.ic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text('Victim Details'),
        backgroundColor: const Color(0xFF536DFE),
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.account_circle,
              size: 100,
              color: Colors.teal,
            ),

            const SizedBox(height: 15),

            Text(
              name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'IC No: $ic',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Follow button pressed'),
                  ),
                );
              },

              child: const Text('Follow'),
            ),
          ],
        ),
      ),
    );
  }
}
