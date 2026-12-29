import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_shared.dart';

class DiscoverController extends GetxController {
  final searchController = TextEditingController();
  final curiosities = <CuriosityTopic>[].obs;
  final learners = <LearnerProfile>[].obs;
  final isLoading = true.obs;
  final selectedFilterTab = 0.obs;

  int _searchRequest = 0;

  @override
  void onInit() {
    super.onInit();
    loadDiscoverData();
  }

  Future<void> loadDiscoverData() async {
    isLoading.value = true;
    try {
      final topics = await DiscoverApiService.fetchCuriosities();
      if (isClosed) return;
      curiosities.assignAll(topics);
      await search(searchController.text);
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  Future<void> search(String query) async {
    final request = ++_searchRequest;
    final people = await DiscoverApiService.fetchPeople(query: query);
    if (!isClosed && request == _searchRequest) {
      learners.assignAll(people);
    }
  }

  void clearSearch() {
    searchController.clear();
    search('');
  }

  void selectFilterTab(int index) => selectedFilterTab.value = index;

  Future<void> toggleConnection(LearnerProfile user) async {
    user.isConnected = !user.isConnected;
    learners.refresh();
    await DiscoverApiService.toggleConnect(user.id);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
