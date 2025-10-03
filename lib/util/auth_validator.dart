class AuthValidator{
    //Email validation function
    static String? emailValidator(String? value) {
        if (value == null || value.isEmpty) {
            return 'Please enter your email';
        }

        //Email regex for validation
        final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
        if (!emailRegex.hasMatch(value)) {
            return 'Please enter a valid email address';
        }

        return null;
    }

    //Password validation function
    static String? passwordValidator(String? value) {
        if (value == null || value.isEmpty) {
            return 'Please enter your password';
        }

        if (value.length < 6) {
            return 'Password must be at least 6 characters long';
        }

        //Check for at least one uppercase letter, one lowercase letter, and one number
        final passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$');
        if (!passwordRegex.hasMatch(value)) {
            return 'Password must contain at least one uppercase letter, one lowercase letter, and one number';
        }

        return null;
    }

    //Second password validation function
    static String? confirmPasswordValidator(String? value1, String? value2) {
        if (value1 == null || value1.isEmpty) {
            return 'Please confirm your password';
        }

        if (value1 != value2) {
            return 'Passwords do not match';
        }

        return null;
    }
}