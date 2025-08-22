
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
class SignUpForm extends StatefulWidget {
  final AuthenticationBloc authenticationBloc;
  final AuthenticationState state;
  SignUpForm({required this.authenticationBloc, required this.state});
  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return buildForm(context);
  }

  Widget buildForm(BuildContext context) {
    return Form(
      key: _key,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          buildEmailTextField(),
          const SizedBox(
            height: 12,
          ),
          buildPasswordTextField(),
          const SizedBox(
            height: 16,
          ),
          buildSignupButton(),
        ],
      ),
    );
  }

  Widget buildEmailTextField() {
    return TextFormField(
      style: GlobalStyles.boldStyle,
      decoration: InputDecoration(
        labelText: 'Email address',
        labelStyle: GlobalStyles.normalStyle,
        filled: true,
        isDense: true,
      ),
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      autocorrect: false,
      validator: validator,
    );
  }

  Widget buildPasswordTextField() {
    return TextFormField(
      decoration: InputDecoration(
        labelText: 'Password',
        labelStyle: GlobalStyles.normalStyle,
        filled: true,
        isDense: true,
      ),
      obscureText: true,
      controller: _passwordController,
      validator: validator,
    );
  }

  String? validator(value) {
    if (value == null || value.isEmpty) {
      return 'Enter a value';
    } else {
      return null;
    }
  }

  Widget buildSignupButton() {
    return ElevatedButton(
      child: widget.state is AuthenticationLoading
          ? CircularProgressIndicator(
              backgroundColor: Theme.of(context).cardColor,
            )
          : Text(
              'Sign Up',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
      onPressed: () {
        if (_key.currentState?.validate() ?? true) {
          // widget.authenticationBloc.add(
          //   UserSignUp(
          //     email: _emailController.text,
          //     password: _passwordController.text)
          //     );
        } else {
          print('Form not validated');
        }
      },
    );
  }
}
