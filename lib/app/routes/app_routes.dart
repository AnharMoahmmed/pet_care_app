abstract class Routes {
  Routes._();
  static const onboarding = Paths.onboarding;
  static const home = Paths.home;
  static const login = Paths.login;
  static const petDetails = Paths.petDetails;
}

abstract class Paths {
  Paths._();
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const login = '/login';
  static const petDetails = '/pet-details';
}
