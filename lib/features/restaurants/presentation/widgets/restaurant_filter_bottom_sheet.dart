import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/UI/styles/colors.dart';
import '../../../meals/domain/models/meal_model.dart';

class RestaurantFilterBottomSheet extends StatefulWidget {
  final RestaurantFilters? currentFilters;
  final Function(RestaurantFilters) onFiltersApplied;

  const RestaurantFilterBottomSheet({
    super.key,
    this.currentFilters,
    required this.onFiltersApplied,
  });

  @override
  State<RestaurantFilterBottomSheet> createState() => _RestaurantFilterBottomSheetState();
}

class _RestaurantFilterBottomSheetState extends State<RestaurantFilterBottomSheet> {
  late RestaurantFilters _filters;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _maxDeliveryFeeController = TextEditingController();
  final TextEditingController _minMinimumOrderController = TextEditingController();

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
    'Fast Food',
    'Pizza',
    'Burger',
    'Sushi',
    'BBQ',
  ];

  final List<double> _ratingOptions = [
    4.5,
    4.0,
    3.5,
    3.0,
    2.5,
  ];

  final List<String> _sortOptions = [
    'name',
    'rating',
    'deliveryFee',
    'deliveryTime',
  ];

  @override
  void initState() {
    super.initState();
    _filters = widget.currentFilters ?? const RestaurantFilters();
    _searchController.text = _filters.search ?? '';
    _maxDeliveryFeeController.text = _filters.maxDeliveryFee?.toString() ?? '';
    _minMinimumOrderController.text = _filters.minMinimumOrder?.toString() ?? '';
  }

  @override
  void dispose() {
    _searchController.dispose();
    _maxDeliveryFeeController.dispose();
    _minMinimumOrderController.dispose();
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
                'Filter Restaurants',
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
                      hintText: 'Search restaurants...',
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
                        _filters = _filters.copyWith(search: value.isEmpty ? null : value);
                      });
                    },
                  ),
                  SizedBox(height: 24.h),

                  // Cuisine
                  _buildSectionTitle('Cuisine'),
                  _buildCuisineChips(),
                  SizedBox(height: 24.h),

                  // Minimum Rating
                  _buildSectionTitle('Minimum Rating'),
                  _buildRatingChips(),
                  SizedBox(height: 24.h),

                  // Delivery Settings
                  _buildSectionTitle('Delivery Settings'),
                  Column(
                    children: [
                      // Max Delivery Fee
                      TextField(
                        controller: _maxDeliveryFeeController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Max delivery fee \$',
                          prefixIcon: const Icon(Icons.delivery_dining),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: AppColors.neutral300),
                          ),
                          filled: true,
                          fillColor: AppColors.background,
                        ),
                        onChanged: (value) {
                          final fee = double.tryParse(value);
                          setState(() {
                            _filters = _filters.copyWith(maxDeliveryFee: fee);
                          });
                        },
                      ),
                      SizedBox(height: 12.h),

                      // Min Minimum Order
                      TextField(
                        controller: _minMinimumOrderController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Min order amount \$',
                          prefixIcon: const Icon(Icons.shopping_cart),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(color: AppColors.neutral300),
                          ),
                          filled: true,
                          fillColor: AppColors.background,
                        ),
                        onChanged: (value) {
                          final amount = double.tryParse(value);
                          setState(() {
                            _filters = _filters.copyWith(minMinimumOrder: amount);
                          });
                        },
                      ),
                    ],
                  ),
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

  Widget _buildRatingChips() {
    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: _ratingOptions.map((rating) {
        final isSelected = _filters.minRating == rating;
        return GestureDetector(
          onTap: () {
            setState(() {
              _filters = _filters.copyWith(
                minRating: isSelected ? null : rating,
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
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.star,
                  size: 16.w,
                  color: isSelected ? Colors.white : AppColors.warning,
                ),
                SizedBox(width: 4.w),
                Text(
                  '$rating+',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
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
            String displayName = option;
            switch (option) {
              case 'deliveryFee':
                displayName = 'Delivery Fee';
                break;
              case 'deliveryTime':
                displayName = 'Delivery Time';
                break;
              default:
                displayName = option.toUpperCase();
            }
            return DropdownMenuItem(
              value: option,
              child: Text(displayName),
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
      _filters = const RestaurantFilters();
      _searchController.clear();
      _maxDeliveryFeeController.clear();
      _minMinimumOrderController.clear();
    });
  }

  void _applyFilters() {
    widget.onFiltersApplied(_filters);
    Navigator.pop(context);
  }
}