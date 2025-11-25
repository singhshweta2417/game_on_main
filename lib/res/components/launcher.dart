import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Launcher {
  static void openWhatsapp(context) async {
    var whatsapp = "+919565183872";
    var whatsAppUrlAndroid = "whatsapp://send?phone=$whatsapp&text=hello";
    Uri url = Uri.parse(whatsAppUrlAndroid);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("whatsapp not installed")));
    }
  }

  static void linkUrl() async {
    const urlLink = 'https://www.geeksforgeeks.org/';
    Uri linkUrl = Uri.parse(urlLink);
    if (await canLaunchUrl(linkUrl)) {
      await launchUrl(linkUrl);
    } else {
      throw 'Could not launch $linkUrl';
    }
  }

  String email = "general@rootsgoods.com";
  static void linkUrlNew() async {
    const url = 'https://www.whatsapp.com/';
    Uri linkUrl = Uri.parse(url);
    if (await canLaunchUrl(linkUrl)) {
      await launchUrl(linkUrl);
    } else {
      throw 'Could not launch $linkUrl';
    }
  }
}
