import 'package:flutter/material.dart';
import 'profile_card.dart';

const String kNim = '20240801193';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Digit terakhir 3 = ganjil -> tealAccent pastel; genap -> amber pastel
    final bool ganjil = int.parse(kNim[kNim.length - 1]) % 2 == 1;
    final Color warnaBg =
    ganjil ? Colors.tealAccent.shade100 : Colors.amber.shade100;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Layout Flutter',
      theme: ThemeData(scaffoldBackgroundColor: warnaBg),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Skor = (2 digit terakhir NIM) + 50 = 93 + 50 = 143
    final int skor = int.parse(kNim.substring(kNim.length - 2)) + 50;

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity, // Column selebar layar
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly, // tengah vertikal
            crossAxisAlignment: CrossAxisAlignment.center, // tengah horizontal
            children: <Widget>[
              ProfileCard(
                nama: 'Zahra Aulia Putri',
                nim: kNim,
                hobi: 'Ngoding sambil dengerin musik',
                skorAktivitas: skor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}