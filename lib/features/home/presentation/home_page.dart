import 'package:fancy_bottom_navigation_plus/fancy_bottom_navigation_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/app_cubit/app_state.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_app_bar.dart';
import 'package:my_order/features/home/presentation/pages/settings_page.dart';

import 'pages/cart_page.dart';
import 'pages/orders_page.dart';
import 'pages/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int pageIndex;

  @override
  void initState() {
    pageIndex = 1;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<TabData> tabs = [
      TabData(
        icon: Icon(Iconsax.note_text, color: Colors.white),
        title: STR.orders(),
      ),
      TabData(
        icon: Icon(Iconsax.home, color: Colors.white),
        title: STR.home(),
      ),
      TabData(
        icon: Badge(
          alignment: AlignmentDirectional.topCenter,
          label: BlocBuilder<AppCubit, AppState>(
            buildWhen: (previous, current) =>
                previous.cart.length != current.cart.length,
            builder: (context, state) {
              return state.cart.isEmpty
                  ? SizedBox()
                  : Text(state.cart.length.toString());
            },
          ),
          padding: EdgeInsets.zero,
          largeSize: 0,
          child: Center(child: Icon(Iconsax.shopping_bag, color: Colors.white)),
        ),
        title: STR.cart(),
      ),
    ];

    List<Widget> pages = [OrdersPage(), Services(), CartPage()];

    return Scaffold(
      appBar: myAppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsPage()),
              );
            },
            icon: Icon(Iconsax.setting_2),
          ),
        ],
      ),

      body: SafeArea(
        child: IndexedStack(index: pageIndex, children: pages),
      ),
      bottomNavigationBar: FancyBottomNavigationPlus(
        barBackgroundColor: Color(0xFF5E1ECB),
        circleColor: Color(0xFF7DDF64),
        titleStyle: TextStyle(color: Colors.white),
        tabs: tabs,
        initialSelection: 1,
        onTabChangedListener: (position) {
          setState(() => pageIndex = position);
        },
      ),
    );
  }
}
