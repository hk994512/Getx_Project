import './package/app_packages.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  DetailPageState createState() => DetailPageState();
}

class DetailPageState extends State<DetailPage> {
  List<dynamic> _loadedImages = [];
  _loadImages() async {
    await DefaultAssetBundle.of(context).loadString(AppData.imgJson).then((a) {
      setState(() {
        _loadedImages = json.decode(a);
      });
    });
  }

  final DetailsController fav = Get.put(DetailsController());

  @override
  void initState() {
    _loadImages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    final bool isSmallScreen = screenWidth < 360;
    final bool isLargeScreen = screenWidth > 400;

    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color(0xFFc5e5f3),
          child: Stack(
            children: [
              // Back button
              Positioned(
                top: screenHeight * 0.00075,
                left: screenWidth * 0.012,

                child: IconButton(
                  onPressed: () => Get.to(ContentPage()),
                  icon: Icon(
                    Icons.home,
                    size: isSmallScreen
                        ? screenWidth * 0.06
                        : screenWidth * 0.065,
                    color: const Color(0xFF3b3f42),
                  ),
                ),
              ),

              // User profile card
              Positioned(
                top: screenHeight * 0.05,
                left: 0,
                right: 0,
                height: screenHeight * 0.12,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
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
                          backgroundImage: AssetImage(Get.arguments['img']),
                        ),
                        SizedBox(width: screenWidth * 0.04),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Get.arguments['name'],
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
              ),

              // Background container
              Positioned(
                top: screenHeight * 0.25,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(color: const Color(0xFFf9fbfc)),
              ),

              // Main content card
              Positioned(
                top: screenHeight * 0.2,
                left: 0,
                right: 0,
                height: screenHeight * 0.35,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFFfcfffe),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        spreadRadius: 1,
                        offset: const Offset(0, 10),
                        color: Colors.grey.withOpacity(0.2),
                      ),
                    ],
                  ),
                  child: Container(
                    margin: EdgeInsets.all(screenWidth * 0.05),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              Get.arguments['title'],
                              style: TextStyle(
                                fontSize: isSmallScreen
                                    ? screenWidth * 0.06
                                    : screenWidth * 0.065,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF3b3f42),
                              ),
                            ),
                            Expanded(child: Container()),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            Get.arguments['text'],
                            style: TextStyle(
                              fontSize: isSmallScreen
                                  ? screenWidth * 0.038
                                  : screenWidth * 0.042,
                              color: const Color(0xFFb8b8b8),
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        const Divider(thickness: 1.0),
                        SizedBox(height: screenHeight * 0.02),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildInfoItem(
                                context,
                                Icons.watch_later,
                                const Color(0xFF69c5df),
                                Get.arguments['name'],
                                "Deadline",
                              ),
                              _buildInfoItem(
                                context,
                                Icons.monetization_on,
                                const Color(0xFFfb8483),
                                Get.arguments['prize'],
                                "Prize",
                              ),
                              _buildInfoItem(
                                context,
                                Icons.star,
                                const Color(0xFFfbc33e),
                                "Top Level",
                                "Entry",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Participants title
              Positioned(
                top: screenHeight * 0.57,
                left: screenWidth * 0.06,
                child: RichText(
                  text: TextSpan(
                    text: "Total Participants ",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: isSmallScreen
                          ? screenWidth * 0.05
                          : screenWidth * 0.055,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: "(11)",
                        style: TextStyle(color: const Color(0xFFfbc33e)),
                      ),
                    ],
                  ),
                ),
              ),

              // Participants avatars
              Positioned(
                top: screenHeight * 0.63,
                left: screenWidth * 0.06,
                right: screenWidth * 0.06,
                height: screenHeight * 0.08,
                child: Row(
                  children: [
                    for (var i in _loadedImages)
                      Container(
                        width: isSmallScreen
                            ? screenWidth * 0.12
                            : screenWidth * 0.13,
                        height: isSmallScreen
                            ? screenWidth * 0.12
                            : screenWidth * 0.13,
                        margin: EdgeInsets.only(right: screenWidth * 0.02),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            screenWidth * 0.08,
                          ),
                          image: DecorationImage(
                            image: AssetImage(i['img']),
                            fit: BoxFit.cover,
                          ),
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 5,
                              spreadRadius: 1,
                              color: Colors.grey.withOpacity(0.3),
                            ),
                          ],
                        ),
                      ),
                    if (isLargeScreen)
                      Container(
                        width: screenWidth * 0.13,
                        height: screenWidth * 0.13,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            screenWidth * 0.08,
                          ),
                          color: const Color(0xFF69c5df),
                        ),
                        child: Center(
                          child: Text(
                            "+6",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Add to favorite button
              Positioned(
                top: screenHeight * 0.75,
                left: screenWidth * 0.06,
                child: Row(
                  children: [
                    Container(
                      width: isSmallScreen
                          ? screenWidth * 0.14
                          : screenWidth * 0.16,
                      height: isSmallScreen
                          ? screenWidth * 0.14
                          : screenWidth * 0.16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xFFfbc33e),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 10,
                            spreadRadius: 1,
                            offset: const Offset(0, 5),
                            color: Colors.grey.withOpacity(0.3),
                          ),
                        ],
                      ),
                      child: GestureDetector(
                        onTap: () {
                          fav.lovedItems();
                        },
                        child: Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: isSmallScreen
                              ? screenWidth * 0.07
                              : screenWidth * 0.075,
                        ),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.04),
                    Text(
                      "Add to favorite",
                      style: TextStyle(
                        color: const Color(0xFFfbc33e),
                        fontSize: isSmallScreen
                            ? screenWidth * 0.045
                            : screenWidth * 0.05,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Join contest button
              Positioned(
                bottom: screenHeight * 0.05,
                left: screenWidth * 0.06,
                right: screenWidth * 0.06,
                height: screenHeight * 0.07,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xFF69c5df),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 10,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                        color: Colors.grey.withOpacity(0.3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Join Contest",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmallScreen
                            ? screenWidth * 0.05
                            : screenWidth * 0.055,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(
    BuildContext context,
    IconData icon,
    Color color,
    String value,
    String label,
  ) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 360;

    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: isSmallScreen ? screenWidth * 0.06 : screenWidth * 0.065,
          ),
          SizedBox(height: screenWidth * 0.01),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmallScreen
                  ? screenWidth * 0.035
                  : screenWidth * 0.04,
              color: const Color(0xFF303030),
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: isSmallScreen
                  ? screenWidth * 0.03
                  : screenWidth * 0.035,
              color: const Color(0xFFacacac),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
