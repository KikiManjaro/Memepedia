import 'package:flutter/material.dart';
import 'package:memepedia/main.dart';
import 'package:memepedia/theme.dart';
import 'package:memescraper/memescraper.dart';

class NavDrawer extends StatelessWidget {
  final MyHomePageState myHomePageState;

  const NavDrawer(this.myHomePageState, {Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //TODO: set lighter color on selected one
    return Theme(
      data: Theme.of(context),
      //     .copyWith(
      //   canvasColor: AppTheme.darkColor,
      //   iconTheme: IconThemeData(color: AppTheme.brightColor),
      //   textTheme: TextTheme(
      //     headline2: TextStyle(
      //       color: Color(0xFFF4EDED),
      //     ),
      //   ),
      // ),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.50,
        child: Drawer(
          child: SafeArea(
            bottom: false,
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                ListTile(
                  enabled: false,
                  title: const Text(
                    'Categories',
                    style: TextStyle(
                        color: AppTheme.brightColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  onTap: () => {},
                ),
                ListTile(
                  enabled: false,
                  title:
                      const Divider(color: AppTheme.brightColor, thickness: 2),
                  onTap: () => {},
                ),
                ListTile(
                  leading: Icon(Icons.verified_user,
                      color: myHomePageState.memeType == Type.confirmed
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Confirmed',
                    style: TextStyle(
                        color: myHomePageState.memeType == Type.confirmed
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.unsortableType = null,
                    myHomePageState.memeType = Type.confirmed,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.add_box,
                      color: myHomePageState.memeType == Type.submissions
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Submissions',
                    style: TextStyle(
                        color: myHomePageState.memeType == Type.submissions
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.unsortableType = null,
                    myHomePageState.memeType = Type.submissions,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.delete_forever,
                      color: myHomePageState.memeType == Type.deadpool
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Deadpool',
                    style: TextStyle(
                        color: myHomePageState.memeType == Type.deadpool
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.unsortableType = null,
                    myHomePageState.memeType = Type.deadpool,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.all_inbox,
                      color: myHomePageState.memeType == Type.all
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'All',
                    style: TextStyle(
                        color: myHomePageState.memeType == Type.all
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.unsortableType = null,
                    myHomePageState.memeType = Type.all,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.search,
                      color: myHomePageState.unsortableType ==
                              UnsortableType.researching
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Researching',
                    style: TextStyle(
                        color: myHomePageState.unsortableType ==
                                UnsortableType.researching
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.memeType = null,
                    myHomePageState.unsortableType = UnsortableType.researching,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.new_releases,
                      color: myHomePageState.unsortableType ==
                              UnsortableType.newsworthy
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Newsworthy',
                    style: TextStyle(
                        color: myHomePageState.unsortableType ==
                                UnsortableType.newsworthy
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.memeType = null,
                    myHomePageState.unsortableType = UnsortableType.newsworthy,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
                ListTile(
                  leading: Icon(Icons.vertical_align_top,
                      color: myHomePageState.unsortableType ==
                              UnsortableType.popular
                          ? AppTheme.brightAccent
                          : AppTheme.brightColor),
                  title: Text(
                    'Popular',
                    style: TextStyle(
                        color: myHomePageState.unsortableType ==
                                UnsortableType.popular
                            ? AppTheme.brightAccent
                            : AppTheme.brightColor),
                  ),
                  onTap: () => {
                    myHomePageState.memeType = null,
                    myHomePageState.unsortableType = UnsortableType.popular,
                    myHomePageState.refresh(),
                    Navigator.of(context).pop()
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
