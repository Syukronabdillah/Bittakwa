import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import '../../utils/color_constant.dart';
import '../widget/jadwal_sholat.dart';
import 'package:http/http.dart' as http;


class JadwalSholatScreen extends StatefulWidget {
  const JadwalSholatScreen({super.key});

  @override
  State<JadwalSholatScreen> createState() => _JadwalSholatScreenState();
}

class _JadwalSholatScreenState extends State<JadwalSholatScreen> {
 String? _locationName;

 String? _dateTime;

  Map<String,dynamic>? _jadwalShalat;

  bool isLoading = true;

  Future<List<dynamic>> fetchJadwalSholat(
      String location,
      String year,
      String month,
      ) async {
    final url = "https://raw.githubusercontent.com/lakuapik/jadwalsholatorg/master/adzan/$location/$year/$month.json";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mendapatkan data jadwal sholat");
    }
  }

 Future<void> fetchLocation() async {
   // Ubah Future menjadi Future<void> karena tidak mengembalikan nilai, hanya state
   setState(() => isLoading = true);

   try {
     final position = await Geolocator.getCurrentPosition();

     final double longitude = position.longitude;
     final double latitude = position.latitude;

     final placemarks = await placemarkFromCoordinates(latitude, longitude);

     final place = placemarks.isNotEmpty ? placemarks.first : null;

     final subLocality = place?.locality;
     final locality = place?.subAdministrativeArea;

     if (locality == null || locality.isEmpty) {
       throw Exception(
         "Gagal mendapatkan nama lokasi $locality dari koordinat.",
       );
     }
     final formattedLocality = locality.toLowerCase()
         .replaceAll(" regency", "")
         .replaceAll(" city", "")
         .replaceAll(" kabupaten", "")
         .replaceAll(" kota", "")
     ;

     print(locality);
     print(subLocality);

     final month = DateFormat("MM").format(DateTime.now());
     final year = DateFormat("yyyy").format(DateTime.now());

     print(month);
     print(year);

     // 6. Ambil Jadwal Shalat
     List<dynamic> jadwalShalat = await fetchJadwalSholat(
       formattedLocality,
       year,
       month,
     );
     print(jadwalShalat);

     final today = DateFormat("dd").format(DateTime.now());
     final String dateTime = DateFormat(
       "EEEE, dd MMMM yyyy",
     ).format(DateTime.now());

     final todaySchedule = jadwalShalat.firstWhere(
           (item) => item["tanggal"].toString().split('-').last == today,
       orElse: () {
         throw Exception("Jadwal shalat hari ini tidak dapat ditemukan!");
         return {};
       },
     );

     print(todaySchedule);

     // 7. Update State
     setState(() {
       _jadwalShalat = todaySchedule;
       _locationName = "$subLocality, $locality";
       _dateTime = dateTime;
       isLoading = false;
     });
   } catch (e) {
     setState(() => isLoading = false); // Matikan loading state meski error
     throw Exception("Jadwal Shalat gagal didapatkan: ${e.toString()}");
   }
 }


  @override
  void initState() {
    fetchLocation();
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFe4f2fd),
      appBar: AppBar(
        title: const Text(
          "Jadwal Sholat",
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
      body: isLoading
        ? Center(child: CircularProgressIndicator(),)
          : _jadwalShalat == null
        ? Center(child: Text("Data jadwal tidak dapet di temukan"),)
          :
      Column(
        children: [
          Container(
            height: 700,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg_header_jadwal_sholat.png"),
                fit: BoxFit.none,
                scale: 0.9,
                alignment: Alignment.topCenter,
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: 32),
                Text(
                  _dateTime ??"",
                  style: TextStyle(
                    fontFamily: "PoppinsSemiBold",
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 4,
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      color: Colors.red,
                      size: 14,
                    ),
                    Text(
                      _locationName ?? "Mencari lokasi...",
                      style: TextStyle(
                          fontSize: 16,
                          fontFamily: "PoppinsSemiBold",
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(
                    top: 80,
                    left: 30,
                    right: 30,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.all(40),
                  child: Column(
                    children: [
                      JadwalSholat(
                        prayer: "Subuh",
                        prayerTime: _jadwalShalat?['shubuh']?? "-",),
                      Divider(
                        color: Colors.greenAccent,
                        height: 20,
                        thickness: 3,
                        radius: BorderRadius.circular(20),
                      ),
                      JadwalSholat(
                        prayer: "Dzuhur",
                        prayerTime: _jadwalShalat?['dzuhur']?? "-",),
                      Divider(
                        color: Colors.greenAccent,
                        height: 20,
                        thickness: 3,
                        radius: BorderRadius.circular(20),
                      ),
                      JadwalSholat(
                        prayer: "Ashar",
                        prayerTime: _jadwalShalat?['ashr']?? "-",),
                      Divider(
                        color: Colors.greenAccent,
                        height: 20,
                        thickness: 3,
                        radius: BorderRadius.circular(20),
                      ),
                      JadwalSholat(
                        prayer: "Maghrib",
                        prayerTime: _jadwalShalat?['magrib']?? "-",),
                      Divider(
                        color: Colors.greenAccent,
                        height: 20,
                        thickness: 3,
                        radius: BorderRadius.circular(20),
                      ),
                      JadwalSholat(
                        prayer: "isya",
                        prayerTime: _jadwalShalat?['isya']?? "-",),
                      Divider(
                        color: Colors.greenAccent,
                        height: 20,
                        thickness: 3,
                        radius: BorderRadius.circular(20),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
