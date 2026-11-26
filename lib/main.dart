import 'package:flutter_cake_shop_project/views/splash_screen_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';


//------------------------------------------------------------

void main() {
  runApp(const FlutterCakeShopProject());
}

//--------------------------------------------------------------------------
// คลาสที่เรียก Widget หลักองแอพ
class FlutterCakeShopProject extends StatefulWidget {
  const FlutterCakeShopProject({super.key});

  @override
  State<FlutterCakeShopProject> createState() => _FlutterCakeShopProjectState();
}

class _FlutterCakeShopProjectState extends State<FlutterCakeShopProject> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //ซ่อน Debug
      debugShowCheckedModeBanner: false,
      // กำหนดหน้าแรกของแอพ
      home: SplashScreenUi(),
      // กำหนด Theme ของแอพ
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: GoogleFonts.kanit().fontFamily,
          fontFamilyFallback: GoogleFonts.kanit().fontFamilyFallback,
        )
      ),
    );
  }
}
