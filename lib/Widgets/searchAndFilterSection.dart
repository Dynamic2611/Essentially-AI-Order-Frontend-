import 'package:flutter/material.dart';

class SearchAndFilterSection extends StatefulWidget {
  const SearchAndFilterSection({super.key});

  @override
  State<SearchAndFilterSection> createState() => _SearchAndFilterSectionState();
}

class _SearchAndFilterSectionState extends State<SearchAndFilterSection> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> _allFilters = [
    'AAA002',
    'Lalit',
    'RELIANCE',
    'ASIANPAINT',
    'INFY',
    'TCS',
    'HDFCBANK',
  ];

  final List<String> _selectedFilters = [];

  bool _isFilterVisible = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilters.contains(label);

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (selected) {
            _selectedFilters.add(label);
          } else {
            _selectedFilters.remove(label);
          }
        });
      },
      selectedColor: Colors.blue[400],
      checkmarkColor: Colors.white,
      backgroundColor: Colors.grey[200],
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontWeight: FontWeight.w500,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 360;

    return Card(
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      prefixIcon: const Icon(Icons.search, color: Colors.blue),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          width: 0.5,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                if (_selectedFilters.isNotEmpty)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _selectedFilters.clear();
                        _isFilterVisible = false;
                      });
                    },
                    icon: const Icon(Icons.close, color: Colors.red),
                    tooltip: "Clear filters",
                  ),
                Tooltip(
                  message: "Show/Hide Filters",
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        _isFilterVisible = !_isFilterVisible;
                      });
                    },
                    icon: Icon(
                      Icons.filter_list,
                      color: Colors.blue,
                      size: isSmallScreen ? 28 : 34,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _isFilterVisible ? 
                SizedBox(
                  width: double.infinity,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      children: _allFilters
                          .map((filter) => _buildFilterChip(filter))
                          .toList(),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
