import './package/app_packages.dart';

class ContentPage extends StatefulWidget {
  const ContentPage({super.key});

  @override
  ContentPageState createState() => ContentPageState();
}

class ContentPageState extends State<ContentPage> {
  List<dynamic> list = [];
  List<dynamic> infoList = [];
  deJson(String source) => jsonDecode(source);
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
      await DefaultAssetBundle.of(context).loadString(AppData.recentJson).then((
        s,
      ) {
        setState(() {
          list = deJson(s);
        });
      });

      if (mounted) {
        await DefaultAssetBundle.of(
          context,
        ).loadString(AppData.detailJson).then((m) {
          setState(() {
            infoList = deJson(m);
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

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(
            top: screenHeight * 0.02,
            left: screenWidth * 0.04,
            right: screenWidth * 0.04,
          ),
          color: const Color(0xFFc5e5f3),
          child: Column(
            children: [
              // User profile card
              Container(
                width: double.infinity,
                height: screenHeight * 0.12,
                margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color(0xFFebf8fd),
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: isSmallScreen
                            ? screenWidth * 0.08
                            : screenWidth * 0.09,
                        backgroundImage: const AssetImage(AppData.bgImage),
                      ),
                      SizedBox(width: screenWidth * 0.04),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "James Smith",
                            style: TextStyle(
                              color: const Color(0xFF3b3f42),
                              fontSize: isSmallScreen
                                  ? screenWidth * 0.045
                                  : screenWidth * 0.05,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.005),
                          Text(
                            "Top Level",
                            style: TextStyle(
                              color: const Color(0xFFfdebb2),
                              fontSize: isSmallScreen
                                  ? screenWidth * 0.03
                                  : screenWidth * 0.035,
                            ),
                          ),
                        ],
                      ),
                      Expanded(child: Container()),
                      Container(
                        width: isSmallScreen
                            ? screenWidth * 0.12
                            : screenWidth * 0.14,
                        height: isSmallScreen
                            ? screenWidth * 0.12
                            : screenWidth * 0.14,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: const Color(0xFFf3fafc),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.notifications,
                            color: const Color(0xFF69c5df),
                            size: isSmallScreen
                                ? screenWidth * 0.06
                                : screenWidth * 0.065,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: Get.height * 0.03),

              // Popular contest header
              Container(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                child: Row(
                  children: [
                    Text(
                      "Popular Contest",
                      style: TextStyle(
                        color: const Color(0xFF1f2326),
                        fontSize: isSmallScreen
                            ? screenWidth * 0.055
                            : screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(child: Container()),
                    Text(
                      "Show all",
                      style: TextStyle(
                        color: const Color(0xFFcfd5b3),
                        fontSize: isSmallScreen
                            ? screenWidth * 0.035
                            : screenWidth * 0.04,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Container(
                      width: isSmallScreen
                          ? screenWidth * 0.1
                          : screenWidth * 0.12,
                      height: isSmallScreen
                          ? screenWidth * 0.1
                          : screenWidth * 0.12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: const Color(0xFFfdc33c),
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: isSmallScreen
                            ? screenWidth * 0.04
                            : screenWidth * 0.045,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Popular contest list
              SizedBox(
                height: screenHeight * 0.25,
                child: PageView.builder(
                  controller: PageController(
                    viewportFraction: isSmallScreen ? 0.85 : 0.88,
                  ),
                  itemCount: infoList.length,
                  itemBuilder: (context, index) {
                    final item = infoList[index];
                    return GestureDetector(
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
                        margin: EdgeInsets.only(right: screenWidth * 0.03),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: index.isEven
                              ? const Color(0xFF69c5df)
                              : const Color(0xFF9294cc),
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
                                for (var i in infoList)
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
                    );
                  },
                ),
              ),

              SizedBox(height: screenHeight * 0.03),

              // Recent contests header
              Container(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
                child: Row(
                  children: [
                    Text(
                      "Recent Contests",
                      style: TextStyle(
                        color: const Color(0xFF1f2326),
                        fontSize: isSmallScreen
                            ? screenWidth * 0.055
                            : screenWidth * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(child: Container()),
                    Text(
                      "Show all",
                      style: TextStyle(
                        color: const Color(0xFFcfd5b3),
                        fontSize: isSmallScreen
                            ? screenWidth * 0.035
                            : screenWidth * 0.04,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    GestureDetector(
                      onTap: () => Get.to(RecentContest()),
                      child: Container(
                        width: isSmallScreen
                            ? screenWidth * 0.1
                            : screenWidth * 0.12,
                        height: isSmallScreen
                            ? screenWidth * 0.1
                            : screenWidth * 0.12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: const Color(0xFFfdc33c),
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                          size: isSmallScreen
                              ? screenWidth * 0.04
                              : screenWidth * 0.045,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Recent contests list
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      return Container(
                        width: double.infinity,
                        height: screenHeight * 0.12,
                        margin: EdgeInsets.only(
                          left: screenWidth * 0.02,
                          right: screenWidth * 0.02,
                          bottom: screenHeight * 0.02,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xFFebf8fd),
                        ),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.05,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: isSmallScreen
                                    ? screenWidth * 0.08
                                    : screenWidth * 0.09,
                                backgroundImage: AssetImage(
                                  item['img']?.toString() ??
                                      'assets/background.jpg',
                                ),
                              ),
                              SizedBox(width: screenWidth * 0.04),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['status']?.toString() ?? 'Ongoing',
                                      style: TextStyle(
                                        color: const Color(0xFFfdc33c),
                                        fontSize: isSmallScreen
                                            ? screenWidth * 0.03
                                            : screenWidth * 0.035,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(height: screenHeight * 0.005),
                                    Text(
                                      item['text'],
                                      style: TextStyle(
                                        color: const Color(0xFF3b3f42),
                                        fontSize: isSmallScreen
                                            ? screenWidth * 0.04
                                            : screenWidth * 0.045,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(screenWidth * 0.02),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      item['time']?.toString() ?? '24h',
                                      style: TextStyle(
                                        fontSize: isSmallScreen
                                            ? screenWidth * 0.035
                                            : screenWidth * 0.04,
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF3b3f42),
                                      ),
                                    ),
                                    Text(
                                      "Left",
                                      style: TextStyle(
                                        fontSize: isSmallScreen
                                            ? screenWidth * 0.025
                                            : screenWidth * 0.03,
                                        color: const Color(0xFFb2b8bb),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
