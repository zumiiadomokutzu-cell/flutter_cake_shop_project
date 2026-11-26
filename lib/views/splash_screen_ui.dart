import 'package:flutter_cake_shop_project/views/cake_shop_list_ui.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {

  @override
  void initState() {
    // หน่วงเวลาหน้าจอ 3 วิ แล้วเปิดไป CakeShopListUI แบบย้อนกลับไมได้
    Future.delayed(
      // ระยะเวลที่หน่วง
      Duration(
        seconds: 3,
      ),
      // คำสั่งเมื่อครบเวลาหน่วง เปิดไปหน้าจอที่กำหนดไว้
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => CakeShopListUi(),
          ),
        );
      }
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ชั้นที่ 1 แสดงรูปพื้นหลัง
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/bg_welcome.png',
                ),
                fit: BoxFit.cover
              ),
            ),
          ),
          // ชั้นที่ 2 แสดง ProgressIndicator
          Center(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.15,
                ),
                Text(
                  'สายด่วนกินเค้ก',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: MediaQuery.of(context).size.height * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Cake Call Fast',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 235, 93, 83),
                    fontSize: MediaQuery.of(context).size.height * 0.028,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.035,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.1,
                  height: MediaQuery.of(context).size.width * 0.1,
                  child: CircularProgressIndicator(
                    color: Colors.grey[700],
                    strokeWidth: 8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}