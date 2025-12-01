import 'package:bittakwa_2/data/data_list_doa.dart';
import 'package:bittakwa_2/presentation/screen/detail_doa_screen.dart';
import 'package:flutter/material.dart';
import '../../utils/color_constant.dart';

class DoaListscreen extends StatelessWidget {
  final String caterory;

  const DoaListscreen({
    super.key,
    required this.caterory,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> doaList = getDoaList(caterory);
    return Scaffold(
      backgroundColor: const Color(0xFFE4F3FD),
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
          caterory,
          style: const TextStyle(
            fontFamily: "PoppinsMedium",
            color: Colors.white,
          ),
        ),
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
      ),
      body: ListView.builder(
        itemCount: doaList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: ListTile(
                leading: Image.asset(doaList[index]['image']!),
                title: Text(doaList[index]["title"]!),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailDoaScreen(
                        title: doaList[index]["title"]!,
                        arabicText: doaList[index]["arabicText"]!,
                        translation: doaList[index]["translation"]!,
                        reference: doaList[index]["reference"]!,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
