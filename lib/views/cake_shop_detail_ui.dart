import 'package:flutter_cake_shop_project/models/cake_shop.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:latlong2/latlong.dart';

class CakeShopDetailUi extends StatefulWidget {
  // สร้างตัวแปรมารับจ้อมูลร้านที่ส่งมาจากอีกหน้าหนึ่ง
  final CakeShop? cakeShopshow;

  //นำตัวแปรที่สร้างไว้เพื่อรับข้อมูลที่ส่งมา มาทำการรับข้อมูล
  const CakeShopDetailUi({super.key, this.cakeShopshow});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  // Method โทรออกได้ชื่อ _makePhoneCall
  Future<void> _makePhoneCall(String phoneNumber) async {
    final launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  //Method เปิด Browser ภายนอกทั้งเว็บไซต์ และ Facebook Googlemap Youtube ได้
  // ตัวที่ส่งมาต้องเป็น  URI ไม่ใช่ URL
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        // ส่วนของ appBar
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
              )),
          backgroundColor: Colors.red,
          title: Text(
            widget.cakeShopshow!.name!,
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),

        // ส่วนของ body
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              top: 65.5,
              bottom: 50.0,
              left: 45.5,
              right: 45.5,
            ),
            child: Center(
              child: Column(
                children: [
                  //รูปที่ 1
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.asset(
                      widget.cakeShopshow!.image1!,
                      width: MediaQuery.of(context).size.width * 0.3,
                    ),
                  ),

                  SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // รูปที่ 2
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: Image.asset(
                          widget.cakeShopshow!.image2!,
                          width: MediaQuery.of(context).size.width * 0.3,
                        ),
                      ),

                      SizedBox(
                        width: 20.0,
                      ),
                      // รูปที่ 3
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: Image.asset(
                          widget.cakeShopshow!.image3!,
                          width: MediaQuery.of(context).size.width * 0.3,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.0),
                  //  ชื่อร้าน
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'ชื่อร้าน 🏪',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),
                  // ชื่อร้านเค้ก
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.cakeShopshow!.name!,
                      style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),

                  SizedBox(height: 25.0),
                  // เวลาเปิด-ปิด
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'เวลาเปิด-ปิด ⏰',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),
                  // เวลาเปิด-ปิดร้านเค้ก
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.cakeShopshow!.openCloseTime!,
                      style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),

                  SizedBox(height: 25.0),
                  // รายละเอียดของร้าน
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'รายละเอียดของร้าน 📃',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),
                  // รายละเอียดของร้านเค้ก
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.cakeShopshow!.description!,
                      style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),

                  SizedBox(height: 25.0),
                  // ที่อยู่ของร้าน
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'ที่อยู่ของร้าน 📍',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),
                  // ที่อยู่ของร้านเค้ก
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.cakeShopshow!.address!,
                      style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                  ),

                  // เบอร์โทรร้านที่เป็นปุ่มโทรออกได้เลย
                  SizedBox(height: 25.0),
                  ElevatedButton(
                    onPressed: () {
                      //กดแล้วโทรออกได้จริงด้วย url launcher
                      // ไปที่ pub.dev ดูตัวอย่างการใช้
                      _makePhoneCall(
                        widget.cakeShopshow!.phone!,
                      );
                    },
                    child: Text(
                      // อิโมจิ บวกกับข้อมูลที่ดึงมาแสดง Syntax เลยเป็นแบบนี้
                      '☎️   ${widget.cakeShopshow!.phone!}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: MediaQuery.of(context).size.height * 0.018,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[800],
                      fixedSize: Size(250, 55),
                    ),
                  ),

                  // เว็บร้าน
                  SizedBox(height: 25.0),
                  ListTile(
                    onTap: () {
                      //กดแล้วเปิดเว็บไซต์
                      _launchInBrowser(
                        Uri.parse(widget.cakeShopshow!.website!),
                      );
                    },
                    leading: FaIcon(
                      FontAwesomeIcons.globe,
                      color: Colors.amber,
                    ),
                    trailing: Icon(
                      Icons.link,
                    ),
                    title: Text(
                      widget.cakeShopshow!.website!,
                    ),
                  ),

                  //Facebook
                  SizedBox(height: 25.0),
                  ListTile(
                    onTap: () {
                      //กดแล้วเปิด Facebook
                      _launchInBrowser(
                        Uri.parse(widget.cakeShopshow!.facebook!),
                      );
                    },
                    leading: FaIcon(
                      FontAwesomeIcons.facebook,
                      color: const Color.fromARGB(255, 6, 55, 191),
                    ),
                    trailing: Icon(
                      Icons.link,
                    ),
                    title: Text(
                      widget.cakeShopshow!.facebook!,
                    ),
                  ),

                  //Map
                  SizedBox(height: 15.0),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height * 0.35,
                    child: FlutterMap(
                      options: MapOptions(
                        // กำหนดพิกัดเริ่มต้น (ศูนย์กลางแผนที่) และระดับการซูม (Zoom)
                        initialCenter: LatLng(
                          double.parse(widget.cakeShopshow!.latitude!),
                          double.parse(widget.cakeShopshow!.longitude!),
                        ),
                        initialZoom: 13.0,
                      ),
                      children: [
                        //1. เลเยอร์แสดงภาพแผนที่ (Tile Layer) จาก OpenStreetMap
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.flutter_map_demo',
                        ),

                        // 2. เลเยอร์สำหรับปักหมุดหรือแสดง Marker บนแผนที่
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: LatLng(
                                double.parse(widget.cakeShopshow!.latitude!),
                                double.parse(widget.cakeShopshow!.longitude!),
                              ),
                              width: 80.0,
                              height: 80.0,
                              child: GestureDetector(
                                onTap: () {
                                  // ---------- แบบเก่า (เก็บไว้อ่านสอบ) ----------
                                  // URL แบบ @lat,lng,zoom แค่เลื่อนแผนที่ไปที่พิกัดนั้นเฉยๆ
                                  // ไม่มีหมุดปักร้าน และไม่นำทาง
                                  // ตัวเลข 13z คือระดับการซูม
                                  // _launchInBrowser(
                                  //   Uri.parse(
                                  //     'https://www.google.com/maps/@${widget.cakeShopshow!.latitude!},${widget.cakeShopshow!.longitude!},13z'
                                  //     ),
                                  // );

                                  // ---------- แบบใหม่ (ใช้อยู่ตอนนี้) ----------
                                  // กดแล้วเปิด Google Maps นำทางจากตำแหน่งปัจจุบันไปยังร้าน
                                  // maps/dir/ = โหมดนำทาง (dir ย่อมาจาก directions)
                                  // api=1 = ต้องใส่ทุกครั้ง เพื่อบอกว่าใช้ Google Maps URL แบบมาตรฐาน
                                  // destination = ปลายทาง ใส่เป็น ละติจูด,ลองจิจูด ของร้าน
                                  // travelmode = วิธีเดินทาง ใช้ driving (ขับรถ), walking (เดิน),
                                  //              transit (รถสาธารณะ) หรือ two-wheeler (มอเตอร์ไซค์)
                                  // ไม่ต้องใส่จุดเริ่มต้น เพราะ Google Maps จะใช้ตำแหน่งปัจจุบันให้เอง
                                  _launchInBrowser(
                                    Uri.parse(
                                      'https://www.google.com/maps/dir/?api=1'
                                      '&destination=${widget.cakeShopshow!.latitude!},${widget.cakeShopshow!.longitude!}'
                                      '&travelmode=driving',
                                    ),
                                  );
                                },
                                child: Icon(
                                  Icons.location_pin,
                                  color: Colors.red,
                                  size: 40.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
