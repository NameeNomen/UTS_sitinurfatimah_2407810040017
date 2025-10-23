import 'package:flutter/material.dart';

class LoginActivity extends StatefulWidget {
  const LoginActivity({super.key});

  @override
  State<LoginActivity> createState() => _LoginActivityState();
}

class _LoginActivityState extends State<LoginActivity> {
  bool _showPassword = true;
  final _form = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
final TextEditingController _alamatController = TextEditingController();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();
final TextEditingController _konfirmasipasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
           child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('gambar/Logo.png'),
              Text('LKS MART', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30,color:Colors.blueAccent ),
              ),
            ],
           ),
          
          ),
          const SizedBox(height: 10),
          Form(child: child)
         

        ],
      ),
      ),
    );
  }
}