class Config {
  static final Config _instance = Config._internal();

  Config._internal();

  factory Config() => _instance;

  String env='' ;

  String get apiBaseUrl {
    // final env =
    // String.fromEnvironment('ENV', defaultValue: 'DEV').toUpperCase();

    switch (env) {
      case 'PROD':
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/prod/';

      case 'UAT':
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/uat/';

      case 'DEMO':
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/demo/';

      case 'DEV':
      default:
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/';
    }
  }
}