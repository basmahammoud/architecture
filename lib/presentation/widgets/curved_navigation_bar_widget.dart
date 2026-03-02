import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/core/constants/constants.dart';

import '../blocs/profile/profile_bloc/user_profile_bloc.dart';
import '../blocs/profile/profile_bloc/user_profile_event.dart';
import '../views/profile/profile_view.dart';

class BottomNavBar extends StatefulWidget {
  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  final List<Widget> _screens = [
    Center(child: Text('صفحة 1', style: TextStyle(fontSize: 22))),
    Center(child: Text('صفحة 2', style: TextStyle(fontSize: 22))),
    Center(child: Text('صفحة 3', style: TextStyle(fontSize: 22))),
    Center(child: Text('صفحة 4', style: TextStyle(fontSize: 22))),
    ProfileScreen(), // صفحة البروفايل
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_page],
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _page,
        items: <Widget>[
          Icon(Icons.add, size: 30),
          Icon(Icons.list, size: 30),
          Icon(Icons.compare_arrows, size: 30),
          Icon(Icons.call_split, size: 30),
          Icon(Icons.perm_identity, size: 30),
        ],
        color: Constants.primaryGradientEnd,
        buttonBackgroundColor: Colors.lightBlueAccent,
        backgroundColor: Constants.primaryGradientStart,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            _page = index;
            // نحدث البيانات عند فتح البروفايل
            if (index == 4) {
              context.read<UserProfileBloc>().add(GetMyProfileEvent());
            }
          });
        },
        letIndexChange: (index) => true,
      ),
    );
  }
}

// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:flutter/material.dart';
//
// class BottomNavBar extends StatefulWidget {
//   @override
//   _BottomNavBarState createState() => _BottomNavBarState();
// }
//
// class _BottomNavBarState extends State<BottomNavBar> {
//   int _page = 0;
//   GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         bottomNavigationBar: CurvedNavigationBar(
//           key: _bottomNavigationKey,
//           index: 0,
//           items: <Widget>[
//             Icon(Icons.add, size: 30),
//             Icon(Icons.list, size: 30),
//             Icon(Icons.compare_arrows, size: 30),
//             Icon(Icons.call_split, size: 30),
//             Icon(Icons.perm_identity, size: 30),
//           ],
//           color: Colors.white,
//           buttonBackgroundColor: Colors.white,
//           backgroundColor: Colors.purpleAccent,
//           animationCurve: Curves.easeInOut,
//           animationDuration: Duration(milliseconds: 600),
//           onTap: (index) {
//             setState(() {
//               _page = index;
//             });
//           },
//           letIndexChange: (index) => true,
//         ),
//         body: Container(
//           color: Colors.purpleAccent,
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 //  Text(_page.toString(), style: TextStyle(fontSize: 160)),
//                 // ElevatedButton(
//                 //   child: Text('Go To Page of index 1'),
//                 //   onPressed: () {
//                 //     final CurvedNavigationBarState? navBarState =
//                 //         _bottomNavigationKey.currentState;
//                 //     navBarState?.setPage(1);
//                 //   },
//                 // )
//               ],
//             ),
//           ),
//         ));
//   }
// }
