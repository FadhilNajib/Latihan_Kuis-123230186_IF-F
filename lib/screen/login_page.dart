import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/screen/moviel_list_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Variabel penampung input
    String uNameValue = '';
    String PassValue = '';

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0), 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Login",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            TextField(
              onChanged: (v) => uNameValue = v,
              decoration: InputDecoration(
                hintText: 'Username',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12), // Pengganti spacing jika versi Flutter lama
            TextField(
              onChanged: (v) => PassValue = v,
              obscureText: true, // Tambahkan ini sesuai instruksi soal
              decoration: InputDecoration(
                hintText: 'Password',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, 
              child: ElevatedButton(
                onPressed: () {
                  // Logic login
                  if (uNameValue == "Najib" && PassValue == "186") {
                    // Tampilkan SnackBar Berhasil
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login Berhasil!"), backgroundColor: Colors.green),
                    );

                    //Navigasi ke MovieListPage
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieListPage(username: uNameValue),
                      ),
                    );
                  } else if (uNameValue.isEmpty || PassValue.isEmpty) {
                    //Cek jika kosong
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Username/Password tidak boleh kosong"), backgroundColor: Colors.orange),
                    );
                  } else {
                    // 4. Jika salah
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login Gagal: Akun tidak ditemukan"), backgroundColor: Colors.red),
                    );
                  }
                },
                child: const Text("Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}