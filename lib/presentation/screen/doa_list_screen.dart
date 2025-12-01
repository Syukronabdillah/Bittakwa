import 'package:bittakwa_2/presentation/screen/doa_list_screen.dart';
import 'package:bittakwa_2/presentation/screen/doa_screen.dart';
import 'package:bittakwa_2/presentation/widget/card_doa.dart';
import 'package:bittakwa_2/utils/color_constant.dart';
import 'package:flutter/material.dart';

class DoaScreen extends StatelessWidget {
  const DoaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Doa-Doa",
          style: TextStyle(
            fontSize: 24,
            fontFamily: "PoppinsMedium",
            color: Colors.white,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 25,
          ),
        ),
        backgroundColor: Colorconstant.colorPrimary,
      ),
      body: Column(
        children: [
          Image.asset(
            "assets/images/bg_header_doa.png",
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 37,
                children: [
                  CardDoa(
                    image: "assets/images/ic_doa_pagi_malam.png",
                    title: "Pagi & Malam",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Pagi & Malam',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/ic_doa_rumah.png",
                    title: "Rumah",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Rumah',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/ic_doa_makanan_minuman.png",
                    title: "Makan & Minum",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Makanan & Minuman',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/ic_doa_perjalanan.png",
                    title: "Perjalanan",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Perjalanan',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/ic_doa_sholat.png",
                    title: "Sholat",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Sholat',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/ic_doa_etika_baik.png",
                    title: "Etika Baik",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Etika Baik',
                          ),
                        ),
                      );
                    },
                  ),
                  CardDoa(
                    image: "assets/images/pp.png", // ganti dengan icon ibadah beneran
                    title: "Ibadah Harian",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DoaListscreen(
                            caterory: 'Doa Ibadah Harian',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
