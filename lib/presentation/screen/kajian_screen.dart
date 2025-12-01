import 'package:bittakwa_2/presentation/screen/detail_doa_screen.dart';
import 'package:bittakwa_2/presentation/screen/detail_kajian_screen.dart';
import 'package:flutter/material.dart';
import '../../data/data_list_kajian.dart';
import '../../utils/color_constant.dart';


class KajianScreen extends StatelessWidget {
  const KajianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Video Kajian",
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
      body: ListView.builder(
        itemCount: VideoKajian.length,
        itemBuilder: (context, index){
          return GestureDetector(
            onTap: (){
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => DetailKajianScreen(
                          title: VideoKajian[index]['account']!,
                          ustadz: VideoKajian[index]['ustadz']!,
                          description: VideoKajian[index]['description']!,
                          youtubeUrl: VideoKajian[index]['url']!,
                          account:VideoKajian[index]['account']!,
                      ),
                  ),
              );
            },
           child: Card(
            color: Colors.white,
            margin: EdgeInsets.all(12),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.asset(
                    VideoKajian[index]['thumbnail']!,
                    fit: BoxFit.cover,
                    height: 200,
                    width: MediaQuery.sizeOf(context).width,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsGeometry.all(12),
                  child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        VideoKajian[index]['account']!,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        VideoKajian[index]['ustadz']!,
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        VideoKajian[index]['title']!,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          );
        }
      ),
    );
  }
}
