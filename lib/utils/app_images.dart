class AppImages {
  // Dzięki zmiennej statycznej nie będzie potrzebne utworzenie obiektu klasy `AppImages`,
  // aby odwołać się do zmiennej `logo`
  static const _assetsFolder = 'assets/images';
  static const logo = '$_assetsFolder/logo.svg';
}
