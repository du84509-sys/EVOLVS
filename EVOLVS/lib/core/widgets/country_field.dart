import 'package:flutter/material.dart';

import '../country_codes.dart';
import '../theme/app_colors.dart';

String _flag(String name) => String.fromCharCodes(
  countryCodes[name]!.codeUnits.map((unit) => 0x1F1E6 + unit - 65),
);

class CountryField extends StatelessWidget {
  const CountryField({
    super.key,
    required this.controller,
    this.label,
    this.enabled = true,
  });

  final TextEditingController controller;
  final String? label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) => TextField(
        controller: controller,
        readOnly: true,
        enabled: enabled,
        maxLines: 1,
        decoration: InputDecoration(
          labelText: label,
          hintText: 'Select your country',
          prefixIcon: countryCodes.containsKey(value.text)
              ? Center(
                  widthFactor: 1,
                  child: Text(
                    _flag(value.text),
                    style: const TextStyle(fontSize: 22),
                  ),
                )
              : const Icon(Icons.public_rounded),
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.inputBorder),
          ),
        ),
        onTap: () async {
          FocusScope.of(context).unfocus();
          final result = await showModalBottomSheet<String>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            backgroundColor: Colors.white,
            showDragHandle: true,
            builder: (_) => _CountryList(selected: value.text),
          );
          if (context.mounted && result != null) controller.text = result;
        },
      ),
    );
  }
}

class _CountryList extends StatefulWidget {
  const _CountryList({required this.selected});
  final String selected;

  @override
  State<_CountryList> createState() => _CountryListState();
}

class _CountryListState extends State<_CountryList> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final matches = countryCodes.keys
        .where(
          (name) =>
              name.toLowerCase().contains(query) ||
              countryCodes[name]!.toLowerCase() == query,
        )
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: FractionallySizedBox(
        heightFactor: .86,
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: TextField(
                  onChanged: (value) =>
                      setState(() => query = value.trim().toLowerCase()),
                  decoration: InputDecoration(
                    hintText: 'Search countries',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: AppColors.appBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: matches.isEmpty
                    ? const Center(child: Text('No countries found'))
                    : ListView.builder(
                        key: ValueKey(query),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        itemCount: matches.length,
                        itemBuilder: (context, index) {
                          final name = matches[index];
                          return ListTile(
                            leading: Text(
                              _flag(name),
                              style: const TextStyle(fontSize: 24),
                            ),
                            title: Text(name),
                            selected: name == widget.selected,
                            selectedColor: AppColors.accentPurple,
                            trailing: name == widget.selected
                                ? const Icon(Icons.check_rounded)
                                : null,
                            onTap: () => Navigator.pop(context, name),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
