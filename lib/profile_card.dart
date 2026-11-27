import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String nama;
  final String nim;
  final String hobi;
  final int skorAktivitas;

  const ProfileCard({
    Key? key,
    required this.nama,
    required this.nim,
    required this.hobi,
    required this.skorAktivitas,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Nilai styling dihitung dari digit NIM
    final int digitTerakhir = int.parse(nim[nim.length - 1]);
    final int digitKe2Belakang = int.parse(nim[nim.length - 2]);

    final double lebarKartu = 320.0 + (digitKe2Belakang * 5); // 365.0
    final double radius = 12.0 + (digitTerakhir * 1.5); // 16.5
    final double ukuranLogo = 60.0 + (digitTerakhir * 2); // 66.0
    final double jarakPemisah = 15.0 + digitTerakhir; // 18.0

    return Container(
      width: lebarKartu,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Header (Row)
          Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(radius),
                ),
                child: FlutterLogo(size: ukuranLogo),
              ),
              SizedBox(width: jarakPemisah),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Kartu Praktikan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(nama, style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ],
          ),

          const Divider(thickness: 1.5),

          // Detail identitas (Column)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _baris('NIM', nim),
              const SizedBox(height: 6),
              _baris('Hobi', hobi),
              const SizedBox(height: 6),
              _baris('Skor Aktivitas', skorAktivitas.toString()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _baris(String label, String nilai) {
    return Row(
      children: <Widget>[
        Text('$label : ',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        Expanded(
          child: Text(nilai,
              style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}