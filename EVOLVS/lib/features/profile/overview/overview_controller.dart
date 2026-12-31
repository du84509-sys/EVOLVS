import 'package:get/get.dart';

class OverviewController extends GetxController {
  // Placeholder values until daily profile analytics are connected.
  final postsToday = 0;
  final reactions = const [
    (label: 'Appreciation', growthLabel: 'Appreciation', count: 0, percent: 0),
    (label: 'Learning', growthLabel: 'Learned', count: 0, percent: 0),
    (label: 'Helpful', growthLabel: 'Helpful', count: 0, percent: 0),
  ];
}
