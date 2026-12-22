import 'package:material_ui/material_ui.dart';
import 'package:gharmanager_advance/widgets/signup_widget.dart';
import 'package:gharmanager_advance/pages/role_home.dart';
import 'package:gharmanager_advance/models/user.dart';
import 'package:gharmanager_advance/models/login_model.dart';
import 'package:gharmanager_advance/theme/app_colors.dart';
import 'package:gharmanager_advance/theme/app_sizes.dart';
import 'package:gharmanager_advance/theme/app_text_styles.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final loginModel = LoginModel();

  // true = password shows as dots, false = password is visible
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Login and go to dashboard
  void login() {
    if (!formKey.currentState!.validate()) return;

    User? user = loginModel.login(
      emailController.text,
      passwordController.text,
    );

    if (user == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Wrong email or password")));
      return;
    }

    openHomeForRole(context, user);
  }

  // Go to signup page
  void goToSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignupPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.pagePadding),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // App logo
                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: context.colors.primary,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AppSizes.cardShadow,
                    ),
                    child: Icon(
                      Icons.home_rounded,
                      size: 40,
                      color: context.colors.onPrimary,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Center(
                  child: Text(
                    "Ghar Manager",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Text("Welcome back", style: context.text.heading),
                const SizedBox(height: 4),
                Text(
                  "Please login to continue",
                  style: context.text.body.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),

                const SizedBox(height: 28),

                // Email
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                  validator: loginModel.validateEmail,
                ),

                const SizedBox(height: 16),

                // Password with a show/hide eye button
                TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: "Password",
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),
                  validator: loginModel.validateInput,
                ),

                const SizedBox(height: 28),

                // Login button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    child: const Text("Login"),
                  ),
                ),

                const SizedBox(height: 16),

                // Go to signup
                // Wrap goes to a new line if the screen is too narrow
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(color: context.colors.textSecondary),
                      ),
                      TextButton(
                        onPressed: goToSignup,
                        child: const Text(
                          "Sign up",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
