import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;
  List<String> zekr =["سبحان الله","الحمد لله","لا اله الا الله ","الله اكبر"];
  int currentindex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,
        backgroundColor: Color(0xffFEC5E5),
        title: Text(" وَالْبَاقِيَاتُ الصَّالِحَاتُ خَيْرٌ عِندَ رَبِّكَ ثَوَابًا وَخَيْرٌ أَمَلًا"),
      ),
      body:Center(child:
      Column(mainAxisAlignment:MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          Text(
          "${counter}",
          style: GoogleFonts.aclonica(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xffFEC5E5),
          )),
              const SizedBox(height: 70),
              Text(

                zekr[currentindex],
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    counter++;
                    currentindex++;
                    if(currentindex==zekr.length)
                      {
                        currentindex=0;
                      }
                  });
                },
                child: Text("Press"),
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(200, 50),
                  backgroundColor:Color(0xffFEC5E5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(5),
                  ),
                ),
              ),

              ]
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {});
          counter = 0;

        },
        child: Icon(Icons.refresh),
      ),
          );
  }
}