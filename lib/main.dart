import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:memepedia/drawer.dart';
import 'package:memepedia/memelistview.dart';
import 'package:memepedia/searchdelegate.dart';
import 'package:memepedia/theme.dart';
import 'package:memescraper/memescraper.dart';

import 'loading.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  FirebaseAnalytics analytics = FirebaseAnalytics();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [
        FirebaseAnalyticsObserver(analytics: analytics),
      ],
      debugShowCheckedModeBanner: false,
      title: 'Memepedia',
      theme: ThemeData(
        fontFamily: GoogleFonts.openSans().fontFamily,
        // primarySwatch: Color(0xFFF4EDED),
        primaryColor: AppTheme.DarkColor,
        canvasColor: AppTheme.DarkColor,
        primaryColorLight: AppTheme.BrightAccent,
        primaryColorDark: AppTheme.DarkAccent,
        scaffoldBackgroundColor: AppTheme.DarkColor,
        textTheme: TextTheme(
          subtitle1: TextStyle(color: AppTheme.BrightColor),
          subtitle2: TextStyle(color: AppTheme.BrightColor),
          bodyText1: TextStyle(color: AppTheme.BrightColor),
          bodyText2: TextStyle(color: AppTheme.BrightColor),
          headline1: TextStyle(color: AppTheme.BrightColor),
          headline2: TextStyle(color: AppTheme.BrightColor),
          headline3: TextStyle(color: AppTheme.BrightColor),
          headline4: TextStyle(color: AppTheme.BrightColor),
          headline5: TextStyle(color: AppTheme.BrightColor),
          headline6: TextStyle(color: AppTheme.BrightColor),
        ),
        primaryTextTheme: TextTheme(
          subtitle1: TextStyle(color: AppTheme.BrightColor),
          subtitle2: TextStyle(color: AppTheme.BrightColor),
          bodyText1: TextStyle(color: AppTheme.BrightColor),
          bodyText2: TextStyle(color: AppTheme.BrightColor),
          headline1: TextStyle(color: AppTheme.BrightColor),
          headline2: TextStyle(color: AppTheme.BrightColor),
          headline3: TextStyle(color: AppTheme.BrightColor),
          headline4: TextStyle(color: AppTheme.BrightColor),
          headline5: TextStyle(color: AppTheme.BrightColor),
          headline6: TextStyle(color: AppTheme.BrightColor),
        ),
        hintColor: AppTheme.BrightAccent,
        inputDecorationTheme: InputDecorationTheme(
          border: UnderlineInputBorder(
              borderSide: BorderSide(color: AppTheme.BrightAccent)),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppTheme.BrightAccent)),
        ),
        iconTheme: IconThemeData(color: AppTheme.BrightColor),
      ),
      home: MyHomePage(
        title: 'Memepedia',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key key, this.title}) : super(key: key);

  final String title;
  Type memeType = Type.confirmed;
  UnsortableType unsortableType;

  @override
  MyHomePageState createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    if (widget.memeType != null) {
      return getSortableContainer();
    } else {
      return getUnsortableContainer();
    }
  }

  Container getSortableContainer() {
    return Container(
      color: AppTheme.DarkColor,
      child: DefaultTabController(
        length: 8,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              widget.title,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            bottom: PreferredSize(
                child: TabBar(
                    isScrollable: true,
                    indicatorColor: AppTheme.BrightAccent,
                    unselectedLabelColor: Colors.white.withOpacity(0.3),
                    // indicatorColor: AppTheme.BrightColor,
                    tabs: [
                      Tab(
                        child: Text('newest'),
                      ),
                      Tab(
                        child: Text('oldest'),
                      ),
                      Tab(
                        child: Text('views'),
                      ),
                      Tab(
                        child: Text('chronological'),
                      ),
                      Tab(
                        child: Text('reverse_chronological'),
                      ),
                      Tab(
                        child: Text('comments'),
                      ),
                      Tab(
                        child: Text('images'),
                      ),
                      Tab(
                        child: Text('videos'),
                      )
                    ]),
                preferredSize: Size.fromHeight(30.0)),
            actions: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () => showSearch(
                      context: context, delegate: CustomSearchDelegate()),
                ),
              ),
            ],
          ),
          body: TabBarView(
            children: <Widget>[
              _buildMemeTab(SortedBy.newest),
              _buildMemeTab(SortedBy.oldest),
              _buildMemeTab(SortedBy.views),
              _buildMemeTab(SortedBy.chronological),
              _buildMemeTab(SortedBy.reverse_chronological),
              _buildMemeTab(SortedBy.comments),
              _buildMemeTab(SortedBy.images),
              _buildMemeTab(SortedBy.videos),
            ],
          ),
          drawer: NavDrawer(this),
        ),
      ),
    );
  }

  Widget getUnsortableContainer() {
    return Container(
      color: AppTheme.DarkColor,
      child: DefaultTabController(
        length: 8,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(widget.title),
            actions: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () => showSearch(
                      context: context, delegate: CustomSearchDelegate()),
                ),
              ),
            ],
          ),
          body: _buildUnsortableTab(),
          drawer: NavDrawer(this),
        ),
      ),
    );
  }

  Widget _buildMemeTab(SortedBy sortBy) {
    return Container(
      color: AppTheme.DarkColor,
      child: Center(
        child: FutureBuilder<MemeListView>(
          future: MemeListView.create(widget.memeType, sortBy),
          builder: (BuildContext context, AsyncSnapshot<MemeListView> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CustomLoading());
            }
            if (snapshot.hasError) {
              return _buildErrorWithRetry(snapshot.error.toString());
            }
            final data = snapshot.data;
            if (data == null) {
              return const Center(
                  child: Text('No memes found', style: TextStyle(color: AppTheme.BrightColor)));
            }
            return data;
          },
        ),
      ),
    );
  }

  Widget _buildUnsortableTab() {
    return Container(
      color: AppTheme.DarkColor,
      child: Center(
        child: FutureBuilder<MemeListView>(
          future: MemeListView.createUnsortable(widget.unsortableType),
          builder: (BuildContext context, AsyncSnapshot<MemeListView> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CustomLoading());
            }
            if (snapshot.hasError) {
              return _buildErrorWithRetry(snapshot.error.toString());
            }
            return snapshot.data ?? const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildErrorWithRetry(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppTheme.DarkAccent),
            const SizedBox(height: 12),
            Text('Failed to load: $error',
                style: const TextStyle(color: AppTheme.BrightColor), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.BrightAccent),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              onPressed: () => setState(() {}),
            ),
          ],
        ),
      ),
    );
  }

  void refresh() {
    setState(() {});
  }
}
