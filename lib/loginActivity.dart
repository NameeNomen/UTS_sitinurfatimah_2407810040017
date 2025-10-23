import 'package:flutter/material.dart';

class LoginActivity extends StatefulWidget {
  const LoginActivity({super.key});

  @override
  State<LoginActivity> createState() => _LoginActivityState();
}

class _LoginActivityState extends State<LoginActivity> {
  bool _showPassword = true;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
final TextEditingController _alamatController = TextEditingController();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();
final TextEditingController _konfirmasipasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Padding(padding: const EdgeInsets.all(4),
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
          Form(
            key: _formKey,
            child: Column(
              children: [
                 Text('Daftar' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
          Text('Silahkan isi data diri anda' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 10, color:Colors.grey),),
          Text('Nama Lengkap' ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 10),),
          TextFormField(controller: _namaController,
          decoration: InputDecoration(
            labelText: 'Nama Lengkap',
            labelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold
            ),
          
            border: OutlineInputBorder(),
          ),
          ),
            const SizedBox(height: 20,),
          TextFormField(
          controller: _alamatController,
          decoration: InputDecoration(
          labelText: 'Alamat',
          labelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold
            ),
          border: OutlineInputBorder(),
          ),
          ),
            const SizedBox(height: 20,),
          TextFormField(controller: _usernameController,
          decoration: InputDecoration(
            labelText: 'Username',
            labelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold
            ),
            
            border: OutlineInputBorder(),
          ),
             validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Namanya sayang jangan lupa';
          }
          return null;
        },
          ),
            const SizedBox(height: 20,),
          TextFormField(controller: _passwordController,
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
            labelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold
            ),
            border: OutlineInputBorder(),
          ),
             validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Password nya isi dulu donk';
          }
          return null;
        },
          ),
            const SizedBox(height: 20,),
          TextFormField(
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
            labelStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold
            ),
            border: OutlineInputBorder(),
          ),
          ),
            const SizedBox(height: 20,),
          Center(
            child: ElevatedButton(
              onPressed: (){
                 print('Pyuh berhasil login, selamat!');
                  Navigator.push(context, 
          MaterialPageRoute(builder: (context) => MenuActivity());
          );
              },
            
               style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,  
              elevation: 5,
              shadowColor: Colors.pinkAccent,

            ),

              child: Text('Button'),
            ),
          ),
          Center(
            child: Row(
              children: [
                Text('Sudah punya akun?',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10,),),
                Text('Login di sini yah', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color:Colors.blueAccent),)
              ],
            ),
          )
              ],
            ),
          ),
         

        ],
      ),
      ),
        ],
      )
    );
  }
}