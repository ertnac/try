import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const CustomBottomNav({
    Key? key,
    required this.selectedIndex,
    required this.onTabSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Home tab
          _buildNavItem(Icons.home, "Home", 0, context),
          
          // History tab
          _buildNavItem(Icons.history, "History", 1, context),
          
          // Camera tab (not floating, aligned with others)
          Expanded(
            child: GestureDetector(
              onTap: () => onTabSelected(2),
              child: Container(
                height: 60,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: selectedIndex == 2 ? Colors.green[700] : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        size: 24,
                        color: selectedIndex == 2 ? Colors.white : Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Scan",
                      style: TextStyle(
                        fontSize: 12,
                        color: selectedIndex == 2 ? Colors.green[700] : Colors.grey[600],
                        fontWeight: selectedIndex == 2 ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Deals tab
          _buildNavItem(Icons.insert_chart_outlined, "Analysis", 3, context),
          
          // Profile tab
          _buildNavItem(Icons.person, "Profile", 4, context),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, BuildContext context) {
    bool isSelected = selectedIndex == index;
    
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabSelected(index),
        child: Container(
          height: 60,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 24,
                color: isSelected ? Colors.green[700] : Colors.grey[600],
              ),
              SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.green[700] : Colors.grey[600],
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}