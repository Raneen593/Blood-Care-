import 'package:flutter/material.dart';

const bloodRed = Color(0xFFFF454F);
const muted = Color(0xFF8B8FA0);

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  const BottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: bloodRed,
      unselectedItemColor: const Color(0xFF777D91),
      selectedFontSize: 11,
      unselectedFontSize: 11,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_rounded),
          label: 'More',
        ),
      ],
    );
  }
}

class BloodGroupButton extends StatelessWidget {
  final String group;
  final VoidCallback onTap;
  const BloodGroupButton({super.key, required this.group, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(7),
    child: Container(
      height: 35,
      decoration: BoxDecoration(
        border: Border.all(color: bloodRed, width: 1),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.water_drop, color: bloodRed, size: 18),
          const SizedBox(width: 3),
          Text(
            group,
            style: const TextStyle(
              color: bloodRed,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  const SearchField({
    super.key,
    required this.hint,
    this.onSubmitted,
    this.controller,
  });

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onSubmitted: onSubmitted,
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9A9DA7), fontSize: 12),
      prefixIcon: const Icon(Icons.search, size: 18, color: muted),
      filled: true,
      fillColor: const Color(0xFFF4F4F7),
      contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

// الكارت اللي اتعدل عشان يستقبل التاريخ الحقيقي
class RequestCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool phone;
  final String? date; // ضفنا التاريخ هنا
  final VoidCallback? onTap;

  const RequestCard({
    super.key,
    required this.title,
    this.subtitle = 'Hospital Name',
    this.phone = false,
    this.date, // ضفناه هنا
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE9E9ED)),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 27,
            height: 27,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: bloodRed),
            ),
            child: const Icon(Icons.water_drop, color: bloodRed, size: 17),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      phone
                          ? Icons.call_outlined
                          : Icons.local_hospital_outlined,
                      size: 12,
                      color: bloodRed,
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        phone ? '+88 01818 121212' : subtitle,
                        style: const TextStyle(fontSize: 9, color: muted),
                      ),
                    ),
                  ],
                ),
                // عرض التاريخ لو متمرر (مش بيظهر مع رقم الموبايل)
                if (!phone && date != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 12, color: bloodRed),
                      const SizedBox(width: 5),
                      Text(
                        date!,
                        style: const TextStyle(fontSize: 9, color: muted),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class ScreenTitle extends StatelessWidget {
  final String title;
  const ScreenTitle(this.title, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(
      title,
      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  );
}
