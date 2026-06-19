# Phase 2: Redesign Login Page

## Objective
Redesign the existing login page with a modern minimalist style, single-screen form layout, and full authentication functionality.

## Current State
**File:** `lib/features/authentication/presentation/pages/login_page.dart`

**Issues:**
- No actual login form (missing email/password fields)
- Sign Up and Sign In buttons just show "coming soon" messages
- Only demo login button is functional
- Very basic/minimal design

## Tasks

### 1. Redesign Login Page Layout

**Structure (Top to Bottom):**

1. **App Branding (Top Section)**
   - Small restaurant icon or logo (Icons.restaurant_menu or custom)
   - Size: 60.w (smaller than current 80.w)
   - Color: AppColors.primary (orange)
   - Spacing: 60.h from top

2. **Heading Section**
   - "Welcome Back" - 28.sp, Poppins SemiBold (w600)
   - "Sign in to continue" - 14.sp, AppColors.textSecondary
   - Spacing: 16.h between heading and subtitle

3. **Form Section** (starts ~40.h below heading)
   - Email TextField
     - Label: "Email"
     - Hint: "Enter your email"
     - Keyboard: TextInputType.emailAddress
     - Prefix icon: Icons.email_outlined
     - Validator: Email format check

   - Password TextField (16.h spacing)
     - Label: "Password"
     - Hint: "Enter your password"
     - Prefix icon: Icons.lock_outlined
     - Obscure text with visibility toggle
     - Validator: Min 6 characters

   - Forgot Password Link (8.h spacing)
     - Right-aligned TextButton
     - Text: "Forgot Password?"
     - Color: AppColors.primary
     - Font: 13.sp

4. **Action Buttons** (24.h spacing)
   - Primary "Sign In" Button
     - Full width
     - Text: "Sign In"
     - Loading state when AuthState.loading
     - Calls: `context.read<AuthCubit>().login(email, password)`

   - Divider with Text (20.h spacing)
     - Horizontal line with "or" text in center
     - Color: AppColors.neutral300

   - Sign Up Row (16.h spacing)
     - Text: "Don't have an account? "
     - TextButton: "Sign Up"
     - Color: AppColors.primary
     - Navigate to RegisterPage

5. **Error Display**
   - FormErrorDisplay widget shown at top of form
   - Displays AuthState.error message
   - Animated appearance

### 2. Implement Form Logic

**Form Key & Validation:**
```dart
final _formKey = GlobalKey<FormState>();
final _emailController = TextEditingController();
final _passwordController = TextEditingController();

void _handleLogin(BuildContext context) {
  if (_formKey.currentState!.validate()) {
    context.read<AuthCubit>().login(
      _emailController.text.trim(),
      _passwordController.text,
    );
  }
}
```

**Dispose Controllers:**
- Override dispose() to clean up TextEditingControllers

### 3. BLoC Integration

**Use BlocConsumer:**
```dart
BlocConsumer<AuthCubit, AuthState>(
  listener: (context, state) {
    state.maybeWhen(
      error: (message) {
        // Show error via FormErrorDisplay
        // Or use SnackBar
      },
      authenticated: (user) {
        // Navigation handled by AuthWrapper
        // Optionally show success message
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
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: // layout
        ),
      ),
    );
  },
)
```

### 4. Styling & Spacing

**Container/Padding:**
- Outer padding: 24.w horizontal
- ScrollView to handle keyboard appearance
- Background: AppColors.background (light gray) or white

**Visual Hierarchy:**
- Logo section: 60.h top padding
- Heading to form: 40.h spacing
- Between form fields: 16.h
- Form to button: 32.h
- Button to divider: 20.h

**Touch Targets:**
- All buttons: minimum 50.h height
- TextButton tap area: at least 44x44 points

### 5. Responsive Design

**Handle Different Screen Sizes:**
- Use SingleChildScrollView for keyboard handling
- KeyboardDismissBehavior on scroll
- Ensure form doesn't overflow on small screens
- Test on various device sizes (phone, tablet)

**Keyboard Behavior:**
- Auto-scroll to focused field
- Dismiss keyboard on outside tap
- Move "Sign In" button into view when keyboard appears

### 6. Accessibility

- Semantic labels for screen readers
- Sufficient color contrast (already met with design)
- Focus order: Email → Password → Forgot Password → Sign In → Sign Up
- Error announcements for screen readers

### 7. Navigation Setup

**Add Navigation to Register Page:**
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const RegisterPage()),
);
```

**Navigate to Forgot Password:**
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
);
```

## Design Specifications

### Layout Measurements
- Logo size: 60.w
- Logo top margin: 60.h
- Heading font: 28.sp semibold
- Subtitle font: 14.sp regular
- Field height: ~50.h (with padding)
- Button height: 50.h
- Horizontal padding: 24.w
- Border radius: 12.r (fields and buttons)

### Color Usage
- Background: White or AppColors.background
- Primary action: AppColors.primary (orange)
- Text: AppColors.textPrimary (dark gray)
- Secondary text: AppColors.textSecondary (medium gray)
- Field borders: AppColors.neutral300 (light gray)
- Focus: AppColors.primary

### Typography
- Heading: 28.sp, w600 (SemiBold)
- Subtitle: 14.sp, w400 (Regular)
- Field labels: 14.sp, w500 (Medium)
- Field input: 14.sp, w400 (Regular)
- Button: 16.sp, w500 (Medium)
- Links: 13-14.sp, w500 (Medium)

## Testing Checklist
- [ ] Email validation works (format check)
- [ ] Password validation works (min length)
- [ ] Form submits only when valid
- [ ] Loading state shows spinner on button
- [ ] Error state displays error message
- [ ] Forgot Password navigates to forgot password page
- [ ] Sign Up navigates to registration page
- [ ] Keyboard dismisses on scroll
- [ ] Form scrolls when keyboard appears
- [ ] Successful login handled by AuthWrapper (routes to home)
- [ ] Controllers disposed properly (no memory leaks)
- [ ] UI responsive on different screen sizes
- [ ] Focus order logical and accessible

## File Changes
- **Modify:** `lib/features/authentication/presentation/pages/login_page.dart`
- **Dependencies:**
  - CustomTextField (from Phase 1)
  - AuthButton (from Phase 1)
  - FormErrorDisplay (from Phase 1)
  - Existing AuthCubit (already available)

## Notes
- Remove demo login button (was temporary for testing)
- No social login in this phase (modern minimalist focus)
- AuthWrapper already handles navigation after successful auth
- Keep page StatelessWidget, use BlocConsumer for state management
