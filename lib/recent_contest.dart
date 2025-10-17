import './package/app_packages.dart';
class RecentContest extends StatefulWidget {
  const RecentContest({super.key});

  @override
  State<RecentContest> createState() => _RecentContestState();
}

class _RecentContestState extends State<RecentContest> {
  List<dynamic> list = [];
  List<dynamic> info = [];
  AssetBundle get bundle => DefaultAssetBundle.of(context);
  @override
  void initState() {
    super.initState();
    // Load data after widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadData();
    });
  }

  _loadData() async {
    try {
      await bundle.loadString(AppData.recentJson).then((s) {
        setState(() {
          list = jsonDecode(s);
        });
      });

      if (mounted) {
        await bundle.loadString(AppData.detailJson).then((m) {
          setState(() {
            info = jsonDecode(m);
          });
        });
      }
    } on Exception catch (e) {
      debugPrint('Error loading data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    final bool isSmallScreen = screenWidth < 360;
    final bgColor = Color(0xFFcbe6f6);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF69c5df),
        leading: IconButton(
          onPressed: () => Get.to(ContentPage()),
          icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      backgroundColor: bgColor,
      body: Container(
        margin: EdgeInsets.only(left: 20, top: 10),
        child: Column(
          children: [
            // SizedBox(height: 40),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(12),

                child: Column(
                  children: [
                    for (var item in info)
                      SizedBox(
                        height: screenHeight * 0.25,
                        child: GestureDetector(
                          onTap: () => Get.toNamed(
                            '/details',
                            arguments: {
                              'title': item['title'],
                              'name': item['name'],
                              'text': item['text'],
                              'img': item['img'],
                              'time': item['time'],
                              'prize': item['prize'],
                            },
                          ),
                          child: Container(
                            padding: EdgeInsets.only(
                              left: screenWidth * 0.05,
                              top: screenHeight * 0.02,
                            ),
                            height: screenHeight * 0.25,
                            margin: EdgeInsets.only(bottom: screenWidth * 0.03),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: const Color(0xFF69c5df),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style: TextStyle(
                                    fontSize: isSmallScreen
                                        ? screenWidth * 0.06
                                        : screenWidth * 0.065,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    item['text'],
                                    style: TextStyle(
                                      fontSize: isSmallScreen
                                          ? screenWidth * 0.038
                                          : screenWidth * 0.042,
                                      color: const Color(0xFFb8eefc),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                const Divider(
                                  thickness: 1.0,
                                  color: Colors.white54,
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                Row(
                                  children: [
                                    for (var i in info)
                                      Container(
                                        width: isSmallScreen
                                            ? screenWidth * 0.1
                                            : screenWidth * 0.11,
                                        height: isSmallScreen
                                            ? screenWidth * 0.1
                                            : screenWidth * 0.11,
                                        margin: EdgeInsets.only(
                                          right: screenWidth * 0.02,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            screenWidth * 0.06,
                                          ),
                                          image: DecorationImage(
                                            image: AssetImage(i['img']),
                                            fit: BoxFit.cover,
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
