/// Lightweight icon shim.
///
/// The existing screens import `lucide_icons.dart`, which was missing from the
/// project (so it would not compile). Rather than adding a new paid/third-party
/// dependency, this maps the commonly-used Lucide names onto Flutter's built-in
/// Material Icons — free, OSS, and always available.
///
/// Feel free to replace these with the official `lucide_icons` package later.
library lucide_icons;

import 'package:flutter/material.dart';

class LucideIcons {
  static const IconData chair = Icons.chair;
  static const IconData church = Icons.church;
  static const IconData receipt = Icons.receipt;
  static const IconData creditCard = Icons.credit_card;
  static const IconData plusCircle = Icons.add_circle;
  static const IconData users = Icons.people;
  static const IconData settings = Icons.settings;
  static const IconData barChart3 = Icons.bar_chart;
  static const IconData dashboard = Icons.dashboard;
  static const IconData tables2 = Icons.table_view;
  static const IconData search = Icons.search;
  static const IconData refreshCw = Icons.refresh;
  static const IconData bell = Icons.notifications;
  static const IconData user = Icons.person;
  static const IconData smile = Icons.sentiment_satisfied;
  static const IconData restaurantMenu = Icons.restaurant_menu;
}
