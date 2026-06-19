# Phase 3: Create Registration Page

## Objective
Build a complete registration page with all required user fields, connecting to the existing `AuthCubit.register()` method.

## Current State
- No registration page exists
- AuthCubit already has `register()` method implemented
- RegisterRequest model exists with: email, password, firstName, lastName, phoneNumber

## Tasks

### 1. Create RegisterPage Structure

**File:** `lib/features/authentication/presentation/pages/register_page.dart`

**Page Structure (Top to Bottom):**

1. **AppBar**
   - Leading: Back button (IconButton with Icons.arrow_back)
   - Title: "Create Account" or empty
   - Background: Transparent or AppColors.surface
   - Elevation: 0

2. **Heading Section**
   - "Get Started" - 28.sp, Poppins SemiBold (w600)
   - "Create your account to continue" - 14.sp, AppColors.textSecondary
   - Spacing: 24.h from AppBar

3. **Form Section** (starts ~32.h below heading)
   - First Name TextField
     - Label: "First Name"
     - Hint: "Enter your first name"
     - Keyboard: TextInputType.name
     - Prefix icon: Icons.person_outlined
     - Validator: Required, min 2 chars, letters only

   - Last Name TextField (16.h spacing)
     - Label: "Last Name"
     - Hint: "Enter your last name"
     - Prefix icon: Icons.person_outlined
     - Validator: Required, min 2 chars, letters only

   - Email TextField (16.h spacing)
     - Label: "Email"
     - Hint: "Enter your email"
     - Keyboard: TextInputType.emailAddress
     - Prefix icon: Icons.email_outlined
     - Validator: Email format check

   - Phone Number TextField (16.h spacing)
     - Label: "Phone Number"
     - Hint: "Enter your phone number"
     - Keyboard: TextInputType.phone
     - Prefix icon: Icons.phone_outlined
     - Validator: Required, digits only

   - Password TextField (16.h spacing)
     - Label: "Password"
     - Hint: "Enter your password"
     - Prefix icon: Icons.lock_outlined
     - Obscure text with visibility toggle
     - Validator: Min 6 characters

   - Confirm Password TextField (16.h spacing)
     - Label: "Confirm Password"
     - Hint: "Re-enter your password"
     - Prefix icon: Icons.lock_outlined
     - Obscure text with visibility toggle
     - Validator: Matches password field

4. **Action Buttons** (32.h spacing)
   - Primary "Sign Up" Button
     - Full width
     - Text: "Sign Up"
     - Loading state when AuthState.loading
     - Calls: `context.read<AuthCubit>().register(...)`

   - Sign In Row (20.h spacing below button)
     - Text: "Already have an account? "
     - TextButton: "Sign In"
     - Color: AppColors.primary
     - Action: Navigator.pop() to return to login

5. **Error Display**
   - FormErrorDisplay widget at top of form
   - Displays AuthState.error message

### 2. Implement Form Logic

**Controllers:**
```dart
final _formKey = GlobalKey<FormState>();
final _firstNameController = TextEditingController();
final _lastNameController = TextEditingController();
final _emailController = TextEditingController();
final _phoneController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmPasswordController = TextEditingController();
```

**Validation Method:**
```dart
String? _validateConfirmPassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }
  if (value != _passwordController.text) {
    return 'Passwords do not match';
  }
  return null;
}
```

**Submit Handler:**
```dart
void _handleRegister(BuildContext context) {
  if (_formKey.currentState!.validate()) {
    context.read<AuthCubit>().register(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
    );
  }
}
```

**Dispose:**
```dart
@override
void dispose() {
  _firstNameController.dispose();
  _lastNameController.dispose();
  _emailController.dispose();
  _phoneController.dispose();
  _passwordController.dispose();
  _confirmPasswordController.dispose();
  super.dispose();
}
```

### 3. BLoC Integration

**Use BlocConsumer:**
```dart
BlocConsumer<AuthCubit, AuthState>(
  listener: (context, state) {
    state.maybeWhen(
      error: (message) {
        // Show error via FormErrorDisplay or SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: AppColors.error,
          ),
        );
      },
      authenticated: (user) {
        // AuthWrapper will handle navigation
        // Optionally show success message and pop
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account created successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
        // Navigator.pop if needed, or let AuthWrapper handle it
      },
      orElse: () {},
    );
  },
  builder: (context, state) {
    final isLoading = state.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    return Scaffold(
      appBar: AppBar(/* ... */),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: _formKey,
              child: // form fields
            ),
          ),
        ),
      ),
    );
  },
)
```

### 4. Validation Rules

**First Name / Last Name:**
- Required
- Minimum 2 characters
- Only letters and spaces
- Regex: `^[a-zA-Z ]{2,}$`
- Error: "Please enter a valid name"

**Email:**
- Required
- Valid email format
- Regex: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`
- Error: "Please enter a valid email address"

**Phone Number:**
- Required
- Only digits (and optional +, -, (), spaces)
- Minimum 10 digits
- Error: "Please enter a valid phone number"

**Password:**
- Required
- Minimum 6 characters
- Error: "Password must be at least 6 characters"

**Confirm Password:**
- Required
- Must match password field exactly
- Error: "Passwords do not match"

### 5. Styling & Layout

**Container/Padding:**
- Outer horizontal padding: 24.w
- ScrollView for keyboard handling
- Background: AppColors.surface (white)

**Spacing:**
- AppBar to heading: 24.h
- Heading to form: 32.h
- Between fields: 16.h
- Last field to button: 32.h
- Button to "Sign In" row: 20.h
- Bottom padding: 24.h

**AppBar Styling:**
- Transparent background or white
- Elevation: 0
- Back button color: AppColors.textPrimary
- Optional title: "Create Account" (14.sp medium)

### 6. Keyboard Handling

**Scrollable Form:**
- Wrap in SingleChildScrollView
- KeyboardDismissBehavior.onDrag
- Ensure all fields visible when keyboard shows
- Auto-scroll to focused field if needed

**Text Input Actions:**
- First Name → Last Name: TextInputAction.next
- Last Name → Email: TextInputAction.next
- Email → Phone: TextInputAction.next
- Phone → Password: TextInputAction.next
- Password → Confirm Password: TextInputAction.next
- Confirm Password: TextInputAction.done (submit form)

### 7. User Experience Enhancements

**Real-time Feedback:**
- Password strength indicator (optional)
- Confirm password match indicator (optional)
- Email format check as user types (optional)

**Loading State:**
- Disable form fields when loading
- Show spinner on button
- Prevent multiple submissions

**Success Handling:**
- Show success SnackBar
- Auto-navigate after successful registration
- Or let AuthWrapper handle navigation

### 8. Error Handling

**Display Errors:**
- Field validation errors below each field
- Global auth errors at top (FormErrorDisplay)
- Network errors via SnackBar

**Common Error Cases:**
- Email already exists
- Weak password (if backend enforces)
- Network connectivity issues
- Invalid phone format

## Design Specifications

### Layout Measurements
- Horizontal padding: 24.w
- Heading font: 28.sp semibold
- Subtitle font: 14.sp regular
- Field spacing: 16.h vertical
- Button height: 50.h
- Border radius: 12.r

### Color Usage
- Background: AppColors.surface (white)
- Primary action: AppColors.primary (orange)
- Text: AppColors.textPrimary
- Secondary text: AppColors.textSecondary
- Field borders: AppColors.neutral300
- Error: AppColors.error
- Success: AppColors.success

### Typography
- Heading: 28.sp, w600
- Subtitle: 14.sp, w400
- Field labels: 14.sp, w500
- Field input: 14.sp, w400
- Button: 16.sp, w500
- Helper text: 13.sp, w400

## Testing Checklist
- [ ] All fields validate correctly
- [ ] Password confirmation matches password
- [ ] Form submits only when valid
- [ ] Loading state disables form and shows spinner
- [ ] Error state displays error message
- [ ] Success registration navigates to home (via AuthWrapper)
- [ ] Back button returns to login page
- [ ] "Already have account" link returns to login
- [ ] Keyboard navigation works (tab between fields)
- [ ] Keyboard dismisses on scroll
- [ ] Form scrolls properly when keyboard appears
- [ ] All controllers disposed properly
- [ ] UI responsive on different screen sizes
- [ ] Phone number accepts various formats
- [ ] Email validation works correctly

## File to Create
- **New:** `lib/features/authentication/presentation/pages/register_page.dart`

## Dependencies
- CustomTextField (from Phase 1)
- AuthButton (from Phase 1)
- FormErrorDisplay (from Phase 1)
- Existing AuthCubit.register() method
- Existing RegisterRequest model

## Notes
- Keep page StatelessWidget (or StatefulWidget if needed for form state)
- Use BlocConsumer for AuthState management
- Match design style with login page (modern minimalist)
- Consider adding password strength indicator in future iteration
- Backend should handle duplicate email checking
