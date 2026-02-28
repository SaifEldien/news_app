import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:news_app/dio_helper.dart';
import 'package:news_app/screens/business_screen.dart';
import 'package:news_app/screens/science_screen.dart';
import 'package:news_app/screens/settings_screen.dart';
import 'package:news_app/screens/sport_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
            backwardsCompatibility: false,
            backgroundColor: Colors.white,
            systemOverlayStyle: SystemUiOverlayStyle(
                statusBarColor: Colors.red.shade50,
                statusBarIconBrightness: Brightness.dark),
            elevation: 5.0,
            titleTextStyle: TextStyle(
                color: Colors.blue[500],
                fontSize: 20.0,
                fontWeight: FontWeight.bold)),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blue[500],
          elevation: 10.0,
          backgroundColor: Colors.white,
        ),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  inti () async {
    await  getBusinessList();
    await getSportList();
    await getScienceList();
    isDataLoaded = true;
    setState(() {

    });
  }

  @override
  void initState() {
    super.initState();
    inti();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteBlack,
      appBar:appBarIndex == 0 ?  AppBar(
        backgroundColor: whiteBlack,
        leading: TextButton (
          onPressed: () {


            int t = screenIndex ;
            switchModes();
            if (screenIndex == 0) screenIndex =2;
            else screenIndex = 0;
            setState(() {

            });

            Future.delayed(Duration(milliseconds: 100) , () {
              screenIndex = t;
              setState(() {

              });
            });
          },
          child: Icon(Icons.brightness_4,size: 30,),
        ),
        centerTitle: true,
        title: Text('News App'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(left: 17.0),
            child: TextButton(
              onPressed: () {
                appBarIndex = 1;
                setState(() {

                });
              },
              child: Icon(
                Icons.search,
                size: 30,
                color: Colors.blue[500],
              ),
            ),
          )
        ],
      ) :
      AppBar(
        backgroundColor: whiteBlack,
        leading: TextButton(
          onPressed: () {
            appBarIndex = 0;
            fList = [];
            setState(() {


            });
          },
          child: Icon(Icons.arrow_back_ios),
        ),
        actions: [  Center(
          child: Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              width:  MediaQuery
                  .of(context)
                  .size
                  .width * 0.85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border:  Border.all(
                  color: Colors.blue,
                ),
              ),
              child: TextFormField(
                textAlign: TextAlign.end,
                style: TextStyle(color: blackWhite),
                onChanged: (value) {
                  if (screenIndex == 0) {
                    fList = businessList.where((element) => element['title'].toString().contains(value)).toList();
                    setState(() {

                    });
                  }

               else   if (screenIndex == 1) {
                    fList = sportList.where((element) => element['title'].toString().contains(value)).toList();
                    setState(() {

                    });
                  }


               else   if (screenIndex == 2) {
                    fList = scienceList.where((element) => element['title'].toString().contains(value)).toList();
                    setState(() {

                    });
                  }



                  print(value);
                },

              )
            ),
          ),
        )]
    ),
      body: isDataLoaded
          ? appBarIndex == 1 ? listViewOfData(fList) :  screens[screenIndex]
          : Center(
              child: CircularProgressIndicator(),
            ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: whiteBlack,
        unselectedItemColor: Colors.grey,
        items: bottomItems,
        currentIndex: screenIndex,
        onTap: (index) {
          screenIndex = index;
          setState(() {});
        },
      ),
    );
  }
}

List<BottomNavigationBarItem> bottomItems = [
  BottomNavigationBarItem(label: 'Business', icon: Icon(Icons.business_center_rounded)),
  BottomNavigationBarItem(label: 'Sport', icon: Icon(Icons.sports_soccer)),
  BottomNavigationBarItem(label: 'Science', icon: Icon(Icons.science)),
];

List screens = [
  BusinessScreen(),
  SportScreen(),
  ScienceScreen(),
];

int screenIndex = 0;
DioHelper dio = DioHelper();
List businessList = [];
List sportList = [];
List scienceList = [];

bool isDataLoaded = false;

listViewOfData (List list) {
  return ListView.builder(
   // physics: BouncingScrollPhysics(),
    itemBuilder: (BuildContext context, int index) {
      return Container(
        color: whiteBlack,
        child: Padding(
          padding: index+1 == list.length?  EdgeInsets.only(bottom: 15) : index == 0?  EdgeInsets.only(top: 15) : EdgeInsets.only(bottom: 0) ,
          child: Row(
            children: [
              Padding(
                padding:  EdgeInsets.only(left: 7,right: 10,bottom: 0,top: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.network(
                    "${list[index]['urlToImage']}",
                    width: 200.0,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 10,right: 15,bottom: 0,top: 20),
                      child: Text(
                          "${list[index]['title']}",
                        style: TextStyle(color: blackWhite),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      );
    },
    itemCount: list.length,
  );
}

getBusinessList() async {
  List temp = [] ;
  await DioHelper.getData(url: '/v2/top-headlines', query: {
    'country': 'eg',
    'category': 'business',
    'apiKey': '3445682920874060b90c7ec1cf082761',
  }).then((value) async {
    temp = await value.data['articles'];
    for (int i = 0 ; i < temp.length ; i++) {
      if (temp[i]['urlToImage']!=null) businessList.add(temp[i]);
    }
    print('business List is Loaded');
  });
}

getSportList() async {
  List temp = [] ;
  await DioHelper.getData(url: '/v2/top-headlines', query: {
    'country': 'eg',
    'category': 'sport',
    'apiKey': '3445682920874060b90c7ec1cf082761',
  }).then((value) async {
    temp = await value.data['articles'];
    for (int i = 0 ; i < temp.length ; i++) {
      if (temp[i]['urlToImage']!=null) sportList.add(temp[i]);
    }
    print('sport List is Loaded');
  });
}

getScienceList() async {
  List temp = [] ;
  await DioHelper.getData(url: '/v2/top-headlines', query: {
    'country': 'eg',
    'category': 'science',
    'apiKey': '3445682920874060b90c7ec1cf082761',
  }).then((value) async {
    temp  = await value.data['articles'];
    for (int i = 0 ; i < temp.length ; i++) {
      if (temp[i]['urlToImage']!=null) scienceList.add(temp[i]);
    }
    print('science List is Loaded');


  });
}

bool isDarkModeOn = false;

Color whiteBlack = Colors.white;
Color blackWhite = Colors.black ;

switchModes () {

  isDarkModeOn = !isDarkModeOn ;

  if (isDarkModeOn) {
    whiteBlack = Colors.black;
    blackWhite = Colors.white;
  }

  else {
    whiteBlack = Colors.white;
    blackWhite = Colors.black;
  }

}

int appBarIndex =0;

var fList  = [];



