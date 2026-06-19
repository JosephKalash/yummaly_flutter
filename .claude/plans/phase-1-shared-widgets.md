# Phase 1: Shared Widgets & Form Components

## Objective
Create reusable, modern minimalist form components that will be used across login and registration pages.

## Tasks

### 1. Create CustomTextField Widget
**File:** `lib/features/authentication/presentation/widgets/custom_text_field.dart`

**Requirements:**
- StatefulWidget with TextEditingController support
- Props:
  - `label` (String)
  - `hint` (String)
  - `controller` (TextEditingController)
  - `obscureText` (bool, default: false)
  - `keyboardType` (TextInputType)
  - `validator` (String? Function(String?)?)
  - `prefixIcon` (IconData?)
  - `onChanged` (Function(String)?)
- Features:
  - Password visibility toggle (show/hide icon) when `obscureText = true`
  - Focus state color change (neutral → primary orange)
  - Error state display (red border + error text below field)
  - Modern styling:
    - Border: 1px solid neutral300, 12.r radius
    - Focus: 1.5px solid primary, subtle shadow
    - Error: 1.5px solid error red
    - Padding: 16.w horizontal, 14.h vertical
    - Font: 14.sp Poppins
- Validation:
  - Show error only after field loses focus or form submit
  - Email validation regex for email fields
  - Min length validation for password fields

### 2. Create AuthButton Widget
**File:** `lib/features/authentication/presentation/widgets/auth_button.dart`

**Requirements:**
- StatelessWidget
- Props:
  - `text` (String)
  - `onPressed` (VoidCallback?)
  - `isLoading` (bool, default: false)
  - `variant` (enum: primary, outlined)
- Styling:
  - Height: 50.h minimum
  - Border radius: 12.r
  - Font: 16.sp Poppins medium (w500)
  - Primary variant:
    - Background: AppColors.primary (orange)
    - Text: white
    - Disabled: neutral400 background
  - Outlined variant:
    - Background: transparent
    - Border: 1.5px AppColors.primary
    - Text: AppColors.primary
- Loading state:
  - Show CircularProgressIndicator (16.r size)
  - Disable button interaction
  - Keep button height consistent

### 3. Create FormErrorDisplay Widget
**File:** `lib/features/authentication/presentation/widgets/form_error_display.dart`

**Requirements:**
- StatelessWidget for displaying auth errors
- Props:
  - `errorMessage` (String?)
- Styling:
  - Container with error red background (light opacity)
  - Error icon + message text
  - Border radius: 8.r
  - Padding: 12.w horizontal, 10.h vertical
  - Font: 13.sp Poppins
  - Only visible when errorMessage is not null/empty
- Animation:
  - Fade in with slide down animation
  - Use AnimatedContainer or similar

## Design Specifications

### Colors
- Primary: `#FF6B35` (AppColors.primary)
- Surface: `#FFFFFF` (AppColors.surface)
- Text Primary: `#212121` (AppColors.textPrimary)
- Text Secondary: `#757575` (AppColors.textSecondary)
- Neutral 300: `#D1D5DB` (borders)
- Error: `#F44336` (AppColors.error)

### Typography
- Input text: 14.sp regular
- Labels: 14.sp medium
- Button text: 16.sp medium
- Error text: 13.sp regular
- Font family: Poppins (already set in theme)

### Spacing
- Field padding: 16.w horizontal, 14.h vertical
- Between fields: 16.h vertical
- Label to field: 8.h
- Error text margin: 4.h top

### Responsive (ScreenUtil)
- All sizes use `.w` (width), `.h` (height), `.sp` (font), `.r` (radius)

## Validation Rules

### Email
- Required field
- Valid email format: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`
- Error message: "Please enter a valid email address"

### Password
- Required field
- Minimum 6 characters
- Error message: "Password must be at least 6 characters"

### Name Fields
- Required field
- Minimum 2 characters
- Only letters and spaces
- Error message: "Please enter a valid name"

### Phone Number
- Required field
- Valid phone format (flexible, just check for digits)
- Error message: "Please enter a valid phone number"

## Dependencies
- Existing: `flutter_screenutil` for responsive sizing
- Existing: `core/UI/styles/colors.dart` for color constants
- No new packages needed

## Testing Checklist
- [ ] TextField focuses and shows primary color border
- [ ] Password visibility toggle works
- [ ] Validation errors display correctly
- [ ] Button loading state shows spinner
- [ ] Button disabled state prevents interaction
- [ ] All components responsive across different screen sizes
- [ ] Error display animates in smoothly
