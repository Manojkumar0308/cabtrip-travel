import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/core/extensions/style_extension.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'drawer_bloc.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  Widget _buildListTile({
    required String title,
    required String leadingImage,
    required String trailingImage,
    required BuildContext context,
  }) {
    return ListTile(
      trailing: CircleAvatar(
        backgroundImage: AssetImage(trailingImage),
      ),
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: Colors.transparent,
        backgroundImage: AssetImage(leadingImage),
      ),
      title: Text(
        title,
        style: context.bodyTxtStyle.copyWith(
          color: const Color(0xff000000),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listItems = [
      {
        'title': 'Bookings',
        'leading': 'assets/images/Group1.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'Enquiry',
        'leading': 'assets/images/Group1.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'Add Party',
        'leading': 'assets/images/Group1.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'Setting',
        'leading': 'assets/images/Group1.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'Help & Support',
        'leading': 'assets/images/Group1.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'About Us',
        'leading': 'assets/images/Group9.png',
        'trailing': 'assets/images/Chevron.png'
      },
      {
        'title': 'Logout',
        'leading': 'assets/images/Group8.png',
        'trailing': 'assets/images/Chevron.png'
      },
    ];

    return BlocProvider(
      create: (context) => DrawerBloc(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          title: Text(
            'Menu',
            style: context.bodyTxtStyle.copyWith(
              color: const Color(0xff3B3B3B),
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
          backgroundColor: ColorsRes.offWhite,
        ),
        body: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: listItems.map((item) {
              return _buildListTile(
                title: item['title']!,
                leadingImage: item['leading']!,
                trailingImage: item['trailing']!,
                context: context,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
