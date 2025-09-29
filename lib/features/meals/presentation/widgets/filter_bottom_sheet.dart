import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/UI/styles/colors.dart';
import '../../domain/models/meal_model.dart';

class FilterBottomSheet extends StatefulWidget {
  final MealFilters? currentFilters;
  final Function(MealFilters) onFiltersApplied;

  const FilterBottomSheet({
    super.key,
    this.currentFilters,
    required this.onFiltersApplied,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late MealFilters _filters;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _minPriceController = TextEditingController();
  final TextEditingController _maxPriceController = TextEditingController();

  final List<String> _cuisineOptions = [
    'Italian',
    'Chinese',
    'Mexican',
    'Indian',
    'Japanese',
    'Thai',
    'Mediterranean',
    'American',
    'French',
    'Korean',
  ];

  final List<String> _spiceLevels = [
    'None',
    'Mild',
    'Medium',
    'Hot',
    'Extra Hot',
  ];

  final List<String> _sortOptions = [
    'name',
    'price',
    'rating',
    'created_at',
  ];

  @override
  void initState() {
    super.initState();
    _filters = widget.currentFilters ?? const MealFilters();
    _searchController.text = _filters.searchTerm ?? '';
    _minPriceController.text = _filters.minPrice?.toString() ?? '';
    _maxPriceController.text = _filters.maxPrice?.toString() ?? '';
  }

  @override
  void dispose() {
    _searchController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.neutral300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 20.h),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter Meals',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: _clearFilters,
                child: Text(
                  'Clear All',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search
                  _buildSectionTitle('Search'),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search meals...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(color: AppColors.neutral300),
                      ),
                      filled: true,
                      fillColor: AppColors.background,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _filters = _filters.copyWith(searchTerm: value.isEmpty ? null : value);
                      });
                    },
                  ),
                  SizedBox(height: 24.h),

                  // Cuisine
                  _buildSectionTitle('Cuisine'),
                  _buildCuisineChips(),
                  SizedBox(height: 24.h),

                  // Price Range
                  _buildSectionTitle('Price Range'),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _minPriceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Min \$',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(color: AppColors.neutral300),
                            ),
                            filled: true,
                            fillColor: AppColors.background,
                          ),
                          onChanged: (value) {
                            final price = double.tryParse(value);
                            setState(() {
                              _filters = _filters.copyWith(minPrice: price);
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: TextField(
                          controller: _maxPriceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'Max \$',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(color: AppColors.neutral300),
                            ),
                            filled: true,
                            fillColor: AppColors.background,
                          ),
                          onChanged: (value) {
                            final price = double.tryParse(value);
                            setState(() {
                              _filters = _filters.copyWith(maxPrice: price);
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),

                  // Spice Level
                  _buildSectionTitle('Spice Level'),
                  _buildSpiceLevelChips(),
                  SizedBox(height: 24.h),

                  // Sort By
                  _buildSectionTitle('Sort By'),
                  _buildSortOptions(),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          ),

          // Apply Button
          SizedBox(
            width: double.infinity,
            height: 50.h,
            child: ElevatedButton(
              onPressed: _applyFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'Apply Filters',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildCuisineChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: _cuisineOptions.map((cuisine) {
        final isSelected = _filters.cuisine == cuisine;
        return GestureDetector(
          onTap: () {
            setState(() {
              _filters = _filters.copyWith(
                cuisine: isSelected ? null : cuisine,
              );
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.neutral300,
              ),
            ),
            child: Text(
              cuisine,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSpiceLevelChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: _spiceLevels.map((level) {
        final isSelected = _filters.spiceLevel == level;
        return GestureDetector(
          onTap: () {
            setState(() {
              _filters = _filters.copyWith(
                spiceLevel: isSelected ? null : level,
              );
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.warning : AppColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: isSelected ? AppColors.warning : AppColors.neutral300,
              ),
            ),
            child: Text(
              level,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSortOptions() {
    return Column(
      children: [
        // Sort By
        DropdownButtonFormField<String>(
          value: _filters.sortBy,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.neutral300),
            ),
            filled: true,
            fillColor: AppColors.background,
          ),
          hint: const Text('Select sort option'),
          items: _sortOptions.map((option) {
            return DropdownMenuItem(
              value: option,
              child: Text(option.toUpperCase()),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _filters = _filters.copyWith(sortBy: value);
              });
            }
          },
        ),
        SizedBox(height: 12.h),

        // Sort Order
        DropdownButtonFormField<String>(
          value: _filters.sortOrder,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.neutral300),
            ),
            filled: true,
            fillColor: AppColors.background,
          ),
          hint: const Text('Select sort order'),
          items: const [
            DropdownMenuItem(value: 'asc', child: Text('ASCENDING')),
            DropdownMenuItem(value: 'desc', child: Text('DESCENDING')),
          ],
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _filters = _filters.copyWith(sortOrder: value);
              });
            }
          },
        ),
      ],
    );
  }

  void _clearFilters() {
    setState(() {
      _filters = const MealFilters();
      _searchController.clear();
      _minPriceController.clear();
      _maxPriceController.clear();
    });
  }

  void _applyFilters() {
    widget.onFiltersApplied(_filters);
    Navigator.pop(context);
  }
}