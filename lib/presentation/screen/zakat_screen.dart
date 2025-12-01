import 'package:bittakwa_2/presentation/widget/card_total.dart';
import 'package:bittakwa_2/utils/color_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:intl/intl.dart';

class ZakatScreen extends StatefulWidget {
  const ZakatScreen({super.key});

  @override
  State<ZakatScreen> createState() => _ZakatScreenState();
}

class _ZakatScreenState extends State<ZakatScreen> {
  final MoneyMaskedTextController controller = MoneyMaskedTextController(
    thousandSeparator: '.',
    precision: 0,
    decimalSeparator: '',
  );

  double totalUang = 0;
  double zakatDikeluarkan = 0;
  final double minimunHarta = 85000000;

  String formattedTotalUang = '';
  String formattedZakatDikeluarkan = '';

  void hitungZakat(){
    String cleanValue = controller.text.replaceAll(".", "");
    double inputValue = double.tryParse(cleanValue) ?? 0;

    if(inputValue >= minimunHarta){
      setState(() {
        totalUang = inputValue;
        zakatDikeluarkan = (totalUang * 2.5 / 100);
      });

      formattedTotalUang = NumberFormat.currency(locale: 'id_ID',symbol: '').format(totalUang);
      formattedZakatDikeluarkan = NumberFormat.currency(locale: 'id_ID',symbol: '').format(zakatDikeluarkan);
    }else{
      setState(() {
        totalUang = inputValue;
        zakatDikeluarkan = 0;
      });

      formattedTotalUang = NumberFormat.currency(locale: 'id_ID',symbol: '').format(totalUang);
      formattedZakatDikeluarkan = NumberFormat.currency(locale: 'id_ID',symbol: '').format(zakatDikeluarkan);

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          icon: Icon(Icons.warning_rounded,
          color: Colors.amber,
            size: 40,
          ),
          title: Text('PERINGATAN!',
            style: TextStyle(
              fontFamily: 'PoppinsBold',
              color: Colors.black,
              fontSize: 32,
            ),
            textAlign: TextAlign.center,
          ),
          content: Text("Total Harta Kamu Belum Mencapai Nisab (Minimanal 85Gram emas)",
            style: TextStyle(
              fontFamily: 'PoppinsRegular',
              color: Colors.black,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
                onPressed: (){
                  Navigator.pop(context);
                },
              style: TextButton.styleFrom(
                backgroundColor: Colorconstant.colorPrimary,
                minimumSize: Size(double.infinity, 12)
              ),
                child: Text(
                  "Close",
                style: TextStyle(
                  fontFamily: "PoppinsSemiBold",
                  color: Colors.white,
                ),
                ),
            ),
          ],
        ),
      );
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colorconstant.colorPrimary,
        title: Text(
            "Zakat",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'PoppinsBold',
            fontSize: 24
          ),
        ),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        },
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 24,
            ),
        ),
      ),
      body: Column(
        children: [
          Image.asset("assets/images/bg_header_zakat.png",
              width: double.infinity,
              fit: BoxFit.cover
          ),
          cardHarta(),
          cardResultHarta(),
        ],
      ),
    );
  }

  Container cardHarta() {
    return Container(
      margin: EdgeInsets.all(24),
        padding: EdgeInsets.symmetric(
            horizontal: 26,
          vertical: 16
        ),
        decoration: BoxDecoration(
          color: Colors.grey[400],
          borderRadius: BorderRadius.circular(20),
        ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              "Total Harta",
            style: TextStyle(
              fontFamily: 'PoppinsMedium',
              color: Colorconstant.colorPrimary,
              fontSize: 14,
            ),
          ),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Masukan Total Harta",
              labelStyle: TextStyle(
                color: Colorconstant.colorText,
                fontSize: 14,
              ),
              fillColor: Colors.white,
              filled: true,
              prefixText: "Rp.",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colorconstant.colorPrimary,
                  width: 2,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colorconstant.colorPrimary,
                    width: 2,
              ),
            ),
          ),
          ),
            ElevatedButton(
                onPressed: (){
                  hitungZakat();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colorconstant.colorPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                  ),
                  padding: EdgeInsets.all(12),
                  minimumSize: Size(double.infinity, 0),
                ),
              child: Text(
                  "Hitung Zakat",
                style: TextStyle(
                  fontFamily: "PoppinsMedium",
                  color: Colors.white,
                ),
              )
                ),
        ]
      ),
      );
  }

  Row cardResultHarta() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 25,
      children: [
        CardTotal(
            title: "Total Uang",
            result: "Rp $formattedTotalUang",
            color: Colorconstant.colorPrimary,
        ),
        CardTotal(
          title: "Zakat Dikeluarkan",
          result: "Rp $formattedZakatDikeluarkan",
          color: Colorconstant.coloPurple,
        ),
      ],
    );
  }
}
