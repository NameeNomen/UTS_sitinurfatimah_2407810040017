import 'package:flutter/material.dart';

class LoginActivity extends StatefulWidget {
  const LoginActivity({super.key});

  @override
  State<LoginActivity> createState() => _LoginActivityState();
}

class _LoginActivityState extends State<LoginActivity> {
  bool _showPassword = true;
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
          Text('Daftar' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
          Text('Silahkan isi data diri anda' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 10, color:Colors.grey),),
          Text('Nama Lengkap' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 10),),
          TextField(controller: _namaController,
          decoration: InputDecoration(
            labelText: 'Nama Lengkap',
            border: OutlineInputBorder(),
          ),
          ),
          TextField(
          controller: _alamatController,
          decoration: InputDecoration(
          labelText: 'Alamat',
          border: OutlineInputBorder(),
          ),
          ),
          TextField(controller: _usernameController,
          decoration: InputDecoration(
            labelText: 'Username',
            border: OutlineInputBorder(),
          ),
          ),
          TextField(controller: _passwordController,
          obscureText: _showPassword,
          maxLength: 8,
          decoration: InputDecoration(
            suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _showPassword = !_showPassword;
                    });
                  },
                  icon: Icon(
                    _showPassword
                        ? Icons.remove_red_eye
                        : Icons.visibility_off,
                  ),
                ),
            labelText: 'Min 8 characters',
            border: OutlineInputBorder(),
          ),
          ),
          TextField(
            controller:_konfirmasipasswordController,
          decoration: InputDecoration(
            suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _showPassword = !_showPassword;
                    });
                  },
                  icon: Icon(
                    _showPassword
                        ? Icons.remove_red_eye
                        : Icons.visibility_off,
                  ),
                ),
            labelText: 'Konfirmasi password dulu yah',
            border: OutlineInputBorder(),
          ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: (){
                 print('Pyuh berhasil login, selamat!');
              },
              child: Text('Button'),
            ),
          ),
          Center(
            child: Row(
              children: [
                Text('Sudah punya akun?'),
                Text('Login di sini yah', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color.Colors.blueAccent),)
              ],
            ),
          )

        ],
      ),
      ),
    );
  }
}