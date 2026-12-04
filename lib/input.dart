import 'dart:collection';

import 'package:json_annotation/json_annotation.dart';
import 'package:web3auth_flutter/enums.dart';
import 'package:web3auth_flutter/web3auth_flutter.dart';

class LoginParams {
  /// [authConnection] sets the oAuth login method to be used. You can use any of the
  /// valid [AuthConnection] from the supported list.
  final AuthConnection authConnection;

  /// The auth connection id to be used for login.
  final String? authConnectionId;

  /// The grouped auth connection id to be used for login.
  final String? groupedAuthConnectionId;

  final String? appState;

  /// Customize the MFA screen shown during OAuth authentication.
  ///
  /// For custom JWT / SFA `connectTo` (`idToken` set): omit this (or leave null)
  /// so native SDKs use **Auth-first** `/start` (required for MFA). Set
  /// [MFALevel.NONE] only for known non-MFA users to force silent local SFA.
  final MFALevel? mfaLevel;

  /// [extraLoginOptions] can be used to set the OAuth login options for corresponding [AuthConnection].
  ///
  /// For instance, you'll need to pass user's email address as `login_hint` for [AuthConnection.email_passwordless].
  final ExtraLoginOptions? extraLoginOptions;

  /// Custom verifier logins can get a dapp share returned to them post successful login.
  /// This is useful if the dapps want to use this share to allow users to login seamlessly.
  final String? dappShare;

  /// [curve] will be used to determine the public key encoded in the jwt token which returned in
  /// `getUserInfo` function after user login.
  ///
  /// This parameter won't change format of private key returned by We3Auth. Private key returned
  /// by [Web3AuthFlutter.getPrivKey] is always secp256k1. To get the ed25519 key
  /// you can use [Web3AuthFlutter.getEd25519PrivKey] method.
  ///
  /// The default value is [Curve.secp256k1].
  final Curve? curve;

  final String? dappUrl;

  String? loginHint;
  final String? idToken;

  /// Optional audit record id for `/start`. When null, native SDKs generate a UUID.
  final String? recordId;

  /// Audit login source sent on `/start`. Defaults to [loginSourceFlutter] when unset.
  final String? loginSource;

  LoginParams({
    required this.authConnection,
    this.authConnectionId,
    this.groupedAuthConnectionId,
    this.appState,
    this.mfaLevel,
    this.extraLoginOptions,
    this.dappShare,
    this.curve = Curve.secp256k1,
    this.dappUrl,
    this.loginHint,
    this.idToken,
    this.recordId,
    this.loginSource,
  });

  Map<String, dynamic> toJson() {
    return {
      'authConnection': authConnection.name,
      'authConnectionId': authConnectionId,
      'groupedAuthConnectionId': groupedAuthConnectionId,
      'appState': appState,
      'mfaLevel': mfaLevel?.type,
      'extraLoginOptions': extraLoginOptions?.toJson(),
      'dappShare': dappShare,
      'curve': curve?.name,
      'dappUrl': dappUrl,
      'loginHint': loginHint,
      'idToken': idToken,
      'recordId': recordId,
      'loginSource': loginSource ?? loginSourceFlutter,
    };
  }
}

/// Default `loginSource` for Flutter `/start` audit events.
const String loginSourceFlutter = 'web3auth-flutter';

class AuthConnectionConfig {

  /// The type of login for custom verifier.
  final AuthConnection authConnection;

  /// Custom verifier name given in the developer dashboard.
  final String authConnectionId;

  /// Client id provided by your login provider used for custom verifier.
  final String clientId;

  /// Display name for the verifier. If null, the default name is used.
  final String? name;

  /// Description for the button. If provided, it renders as a full length button. else, icon button.
  final String? description;

  ///  The grouped auth connection id.
  ///  If provided, authConnectionId will become a sub identifier for the groupedAuthConnectionId.
  final String? groupedAuthConnectionId;

  /// Logo to be shown on mouse hover.
  final String? logoHover;

  /// Light logo for the dark theme.
  final String? logoLight;

  /// Dark logo for the light theme.
  final String? logoDark;

  /// Show login button on the main list.
  final bool? mainOption;

  /// Whether to show the login button on Modal.
  final bool? showOnModal;

  /// Whether to show the login button on the Desktop.
  final bool? showOnDesktop;

  /// Whether to show the login button on Mobile.
  final bool? showOnMobile;

  final ExtraLoginOptions? jwtParameters;

  AuthConnectionConfig({
    required this.authConnection,
    required this.authConnectionId,
    required this.clientId,
    this.name,
    this.description,
    this.groupedAuthConnectionId,
    this.logoHover,
    this.logoLight,
    this.logoDark,
    this.mainOption,
    this.showOnModal,
    this.showOnDesktop,
    this.showOnMobile,
    this.jwtParameters,
  });

  Map<String, dynamic> toJson() {
    return {
      'authConnection': authConnection.name,
      'authConnectionId': authConnectionId,
      'clientId': clientId,
      'name': name,
      'description': description,
      'groupedAuthConnectionId': groupedAuthConnectionId,
      'logoHover': logoHover,
      'logoLight': logoLight,
      'logoDark': logoDark,
      'mainOption': mainOption,
      'showOnModal': showOnModal,
      'showOnDesktop': showOnDesktop,
      'showOnMobile': showOnMobile,
      'jwtParameters': jwtParameters?.toJson()
    };
  }
}

class ExtraLoginOptions {
  final Map? additionalParams;

  /// Your custom authentication domain. For example, if you are using Auth0,
  /// it can be example.au.auth0.com.
  final String? domain;

  /// Client id provided by your login provider used for custom verifier
  final String? client_id;

  /// The value used to account for clock skew in JWT expirations. The value is
  /// in the seconds, and ideally should no more than 60 seconds or 120 seconds at max.
  final String? leeway;

  /// The field in JWT token which maps to verifier id. Please make sure you selected
  /// correct JWT verifier id in the developer dashboard.
  final String? userIdField;

  /// Whether the verifier id field is case sensitive or not.
  final bool? isUserIdCaseSensitive;

  final String? access_token;

  /// Allows developers the configure the display of UI. Checkout [Display] for more
  /// details.
  final Display? display;

  /// Prompt shown to the user during authentication process. Checkout [Prompt] for more
  /// details.
  final Prompt? prompt;

  /// Max time allowed without reauthentication. If the last time user authenticated
  /// is greater than this value, then user must reauthenticate.
  final String? max_age;

  /// The space separated list of language tags, ordered by preference. For instance
  /// `fr-CA fr en`.
  final String? ui_locales;

  /// [id_token_hint] denotes the previously issued ID token.
  final String? id_token_hint;

  final String? id_token;

  /// [login_hint] is used to send the user's email address during [AuthConnection.email_passwordless].
  final String? login_hint;

  final String? acr_values;

  /// The default scope to be used on authentication requests. The defaultScope
  /// defined in the Auth0Client is included along with this scope.
  final String? scope;

  /// The audience, presented as the aud claim in the access token,
  /// defines the intended consumer of the token.
  final String? audience;

  /// The name of the connection configured for your application. If null, it will redirect to
  /// the Auth0 Login Page and show the Login Widget.
  final String? connection;

  final String? state;

  /// Defines which grant to execute for the authorization server.
  final String? response_type;
  final String? nonce;

  /// [redirectUrl] can be used to specify the default url, where your custom jwt verifier can redirect
  /// your browser to with the result. If you are using Auth0, it must be whitelisted in the Allowed
  /// Callback URLs in your Auth0's application.
  final String? redirect_uri;

  ExtraLoginOptions({
    this.additionalParams = const {},
    this.domain,
    this.client_id,
    this.leeway,
    this.userIdField,
    this.isUserIdCaseSensitive,
    this.access_token,
    this.display,
    this.prompt,
    this.max_age,
    this.ui_locales,
    this.id_token_hint,
    this.id_token,
    this.login_hint,
    this.acr_values,
    this.scope,
    this.audience,
    this.connection,
    this.state,
    this.response_type,
    this.nonce,
    this.redirect_uri,
  });

  Map<String, dynamic> toJson() => {
        "additionalParams": additionalParams,
        "domain": domain,
        "client_id": client_id,
        "leeway": leeway,
        "userIdField": userIdField,
        "isUserIdCaseSensitive": isUserIdCaseSensitive,
        "access_token": access_token,
        // Auth v12.1+: email magic-link (`link`) is unsupported — always send code/OTP.
        "flow_type": "code",
        "display": display?.name,
        "prompt": prompt?.name,
        "max_age": max_age,
        "ui_locales": ui_locales,
        "id_token_hint": id_token_hint,
        "id_token": id_token,
        "login_hint": login_hint,
        "acr_values": acr_values,
        "scope": scope,
        "audience": audience,
        "connection": connection,
        "state": state,
        "response_type": response_type,
        "nonce": nonce,
        "redirect_uri": redirect_uri,
      };
}

class WhiteLabelData {
  /// Display name for the app in the UI.
  final String? appName;

  /// App logo to be used in dark mode.
  final String? logoLight;

  /// App logo to be used in light mode.
  final String? logoDark;

  /// Language which will be used by Web3Auth, app will use browser language if not specified.
  ///
  /// Default language is [Language.en]. Checkout [Language] for supported languages.
  final Language? defaultLanguage;

  /// Theme mode for the login modal
  ///
  /// Default value is [ThemeModes.auto].
  final ThemeModes? mode;

  /// Used to customize the theme of the login modal.
  final HashMap? theme;

  /// Url to be used in the Modal
  final String? appUrl;

  /// Use logo loader.
  ///
  /// If [logoDark] and [logoLight] are null, the default Web3Auth logo
  /// will be used for the loader.
  final bool? useLogoLoader;

  /// Terms & conditions URL shown in consent UI.
  ///
  /// Plain string URL — matches Auth / Android (`String?`) / iOS (`String?`).
  /// Not a language-keyed map.
  final String? tncLink;

  /// Privacy policy URL shown in consent UI.
  ///
  /// Plain string URL — matches Auth / Android (`String?`) / iOS (`String?`).
  /// Not a language-keyed map.
  final String? privacyPolicy;

  WhiteLabelData({
    this.appName,
    this.logoLight,
    this.logoDark,
    this.defaultLanguage = Language.en,
    this.mode = ThemeModes.auto,
    this.theme,
    this.appUrl,
    this.useLogoLoader = false,
    this.tncLink,
    this.privacyPolicy,
  });

  Map<String, dynamic> toJson() {
    return {
      'appName': appName,
      'logoLight': logoLight,
      'logoDark': logoDark,
      'defaultLanguage': defaultLanguage?.name,
      'mode': mode?.name,
      'theme': theme,
      'appUrl': appUrl,
      'useLogoLoader': useLogoLoader,
      'tncLink': tncLink,
      'privacyPolicy': privacyPolicy,
    };
  }
}

class MfaSetting {
  /// Whether the factor is enabled or not.
  final bool enable;

  /// Priority of the factor over other factors.
  final int? priority;

  /// Whether the factor is mandaotry or not for prove
  /// the owenership.
  final bool? mandatory;

  MfaSetting({required this.enable, this.priority, this.mandatory});

  Map<String, dynamic> toJson() {
    return {'enable': enable, 'priority': priority, 'mandatory': mandatory};
  }
}

class MfaSettings {
  /// Define the settings for device share factor.
  final MfaSetting? deviceShareFactor;

  /// Define the settings for backup share factor.
  final MfaSetting? backUpShareFactor;

  /// Define the settings for social backup factor.
  final MfaSetting? socialBackupFactor;

  /// Define the settings for password factor.
  final MfaSetting? passwordFactor;
  final MfaSetting? passkeysFactor;
  final MfaSetting? authenticatorFactor;

  MfaSettings({
    this.deviceShareFactor,
    this.backUpShareFactor,
    this.socialBackupFactor,
    this.passwordFactor,
    this.passkeysFactor,
    this.authenticatorFactor,
  });

  Map<String, dynamic> toJson() {
    return {
      'deviceShareFactor': deviceShareFactor,
      'backUpShareFactor': backUpShareFactor,
      'socialBackupFactor': socialBackupFactor,
      'passwordFactor': passwordFactor,
      'passkeysFactor': passkeysFactor,
      'authenticatorFactor': authenticatorFactor
    };
  }
}

class Chains {
  final ChainNamespace chainNamespace;
  final int? decimals;
  final String? blockExplorerUrl;
  final String chainId;
  final String? displayName;
  final String? logo;
  final String rpcTarget;
  final String? ticker;
  final String? tickerName;

  Chains({
    this.chainNamespace = ChainNamespace.eip155,
    this.decimals = 18,
    this.blockExplorerUrl,
    required this.chainId,
    this.displayName,
    this.logo,
    required this.rpcTarget,
    this.ticker,
    this.tickerName,
  });

  Map<String, dynamic> toJson() {
    return {
      'chainNamespace': chainNamespace.name,
      'decimals': decimals,
      'blockExplorerUrl': blockExplorerUrl,
      'chainId': chainId,
      'displayName': displayName,
      'logo': logo,
      'rpcTarget': rpcTarget,
      'ticker': ticker,
      'tickerName': tickerName
    };
  }
}

class Web3AuthOptions {
  /// Client id for web3auth.
  ///
  /// You can obtain your client id from the web3auth [developer dashboard](https://dashboard.web3auth.io/).
  final String clientId;

  /// Deeplinking for the application where user will be redirected after login.
  /// Ideally, it should be bundleId and package name for iOS and Android respectively.
  ///
  /// While using redirectUrl, please make sure you have whitelisted it
  /// developer dashboard. Checkout [SDK reference](https://web3auth.io/docs/sdk/pnp/flutter/install#configuration-1) more details.
  final String redirectUrl;
  final Map<String, String>? originData;

  /// [authBuildEnv] is used for internal testing purposes. This buildEnv
  /// signifies the enviroment for Web3Auth, and doesn't signifies
  /// the enviorment of the application.
  @JsonKey(name: 'buildEnv')
  final BuildEnv? authBuildEnv;

  /// Define the desired Web3Auth service url.
  final String? sdkUrl;

  String? storageServerUrl;
  String? sessionSocketUrl;

  /// Citadel auth-session base URL. When null, native SDKs pick env defaults.
  String? citadelServerUrl;

  /// Login config for the custom verifiers.
  List<AuthConnectionConfig>? authConnectionConfig;

  /// WhiteLabel options for web3auth. It helps you define
  /// custom UI, branding, and translations for your brand app
  final WhiteLabelData? whiteLabel;

  final String? dashboardUrl;
  String? accountAbstractionConfig;
  final String? walletSdkUrl;
  String? sessionNamespace;

  /// [includeUserDataInToken] allows developers to include user data in the token.
  bool? includeUserDataInToken;

  List<Chains>? chains;
  String? defaultChainId = '0x1';
  bool enableLogging;

  /// Session lifetime in seconds. When null, native SDKs hydrate from project config
  /// (otherwise native default is [defaultSessionTime]). Max 30 days.
  final int? sessionTime;

  /// Web3Auth Network to use for the session & the issued idToken.
  ///
  /// User [Web3AuthNetwork.sapphire_mainnet] for production build.
  @JsonKey(name: 'network')
  final Web3AuthNetwork web3AuthNetwork;

  final bool? useSFAKey;

  /// WhiteLabel options for web3auth. It helps you define
  /// custom UI, branding, and translations for your brand app.
  ///
  /// Checkout [WalletServicesConfig] for more details.
  final WalletServicesConfig? walletServicesConfig;

  /// Allows developers to configure the [MfaSettings] for authentication.
  ///
  /// Checkout [MFA SDK Reference](https://web3auth.io/docs/sdk/pnp/flutter/mfa) for more details.
  final MfaSettings? mfaSettings;

  /// Optional dapp client id for wallet-services embed.
  final String? wsEmbedDappClientId;

  /// When true, use AA with external wallets (hydrated from project config when unset).
  final bool? useAAWithExternalWallet;

  /// Indicates if this is a Flutter SDK session
  bool isFlutterAnalytics;

  /// SDK version (used mainly for Flutter SDK analytics `sdk_version`).
  String? sdkVersion;

  Web3AuthOptions({
    required this.clientId,
    required this.redirectUrl,
    this.originData,
    this.authBuildEnv = BuildEnv.production,
    String? sdkUrl,
    this.storageServerUrl,
    this.sessionSocketUrl,
    this.citadelServerUrl,
    this.authConnectionConfig = const [],
    this.whiteLabel,
    String? dashboardUrl,
    this.accountAbstractionConfig,
    String? walletSdkUrl,
    this.sessionNamespace,
    this.includeUserDataInToken = true,
    this.chains,
    this.defaultChainId,
    this.enableLogging = false,
    this.sessionTime,
    required this.web3AuthNetwork,
    this.useSFAKey = false,
    this.walletServicesConfig,
    this.mfaSettings,
    this.wsEmbedDappClientId,
    this.useAAWithExternalWallet,
    this.isFlutterAnalytics = true,
    this.sdkVersion,
  })  : sdkUrl = sdkUrl ?? getSdkUrl(authBuildEnv),
        dashboardUrl = dashboardUrl ?? getDashboardUrl(authBuildEnv),
        walletSdkUrl = walletSdkUrl ?? getWalletSdkUrl(authBuildEnv);

  Map<String, dynamic> toJson() {
    return {
      'clientId': clientId,
      'redirectUrl': redirectUrl,
      'originData': originData,
      'buildEnv': authBuildEnv?.name.toLowerCase(),
      'sdkUrl': sdkUrl,
      'storageServerUrl': storageServerUrl ?? getStorageServerUrl(authBuildEnv),
      'sessionSocketUrl': sessionSocketUrl ?? getSessionSocketUrl(authBuildEnv),
      'citadelServerUrl': citadelServerUrl ?? getCitadelServerUrl(authBuildEnv),
      'authConnectionConfig': authConnectionConfig?.map((config) => config.toJson()).toList(),
      'whiteLabel': whiteLabel?.toJson(),
      'dashboardUrl': dashboardUrl,
      'accountAbstractionConfig': accountAbstractionConfig,
      'walletSdkUrl': walletSdkUrl,
      'sessionNamespace': sessionNamespace,
      'includeUserDataInToken': includeUserDataInToken,
      'chains': chains?.map((chain) => chain.toJson()).toList(),
      'defaultChainId': defaultChainId,
      'enableLogging': enableLogging,
      'sessionTime': sessionTime,
      'network': web3AuthNetwork.name.toLowerCase(),
      'useSFAKey': useSFAKey,
      'walletServicesConfig': walletServicesConfig?.toJson(),
      'mfaSettings': mfaSettings?.toJson(),
      'wsEmbedDappClientId': wsEmbedDappClientId,
      'useAAWithExternalWallet': useAAWithExternalWallet,
      'isFlutterAnalytics': isFlutterAnalytics,
      'sdkVersion': sdkVersion ?? packageVersion,
    };
  }
}

class WalletServicesConfig {
  final ConfirmationStrategy? confirmationStrategy;
  final WhiteLabelData? whiteLabel;
  final bool? enableKeyExport;

  WalletServicesConfig({
    this.confirmationStrategy,
    this.whiteLabel,
    this.enableKeyExport,
  });

  Map<String, dynamic> toJson() => {
    'confirmationStrategy': confirmationStrategy?.serializedName,
    'whiteLabel': whiteLabel?.toJson(),
    'enableKeyExport': enableKeyExport,
  };
}

/// Flutter package version — used as analytics `sdk_version` when unset.
const String packageVersion = '8.1.0';

/// Native default session lifetime (30 days) when project config does not override.
const int defaultSessionTime = 30 * 86400;

class UserCancelledException implements Exception {}

class UnKnownException implements Exception {
  final String? message;

  UnKnownException(this.message);
}

/// Auth service URL major (prod/staging). Keep in sync with native Android/iOS SDKs.
const String authServiceVersion = 'v12';

/// Wallet Services URL major — Auth v12 uses citadel sessionId + accessToken (v7).
const String walletServicesVersion = 'v7';

/// Auth dashboard URL major.
const String authDashboardVersion = 'v12';

String getSdkUrl(BuildEnv? buildEnv) {
  switch (buildEnv) {
    case BuildEnv.staging:
      return "https://staging-auth.web3auth.io/$authServiceVersion";
    case BuildEnv.testing:
      return "https://develop-auth.web3auth.io";
    case BuildEnv.production:
    default:
      return "https://auth.web3auth.io/$authServiceVersion";
  }
}

String getWalletSdkUrl(BuildEnv? buildEnv) {
  switch (buildEnv) {
    case BuildEnv.staging:
      return "https://staging-wallet.web3auth.io/$walletServicesVersion";
    case BuildEnv.testing:
      return "https://develop-wallet.web3auth.io";
    case BuildEnv.production:
    default:
      return "https://wallet.web3auth.io/$walletServicesVersion";
  }
}

String getDashboardUrl(BuildEnv? buildEnv) {
  const String walletAccountConstant = "wallet/account";
  switch (buildEnv) {
    case BuildEnv.staging:
      return "https://staging-account.web3auth.io/$authDashboardVersion/$walletAccountConstant";
    case BuildEnv.testing:
      return "https://develop-account.web3auth.io/$walletAccountConstant";
    case BuildEnv.production:
    default:
      return "https://account.web3auth.io/$authDashboardVersion/$walletAccountConstant";
  }
}

/// Citadel auth-session service base URL (aligned with native `Web3AuthUrls`).
String getCitadelServerUrl(BuildEnv? buildEnv) {
  switch (buildEnv) {
    case BuildEnv.testing:
      return "https://api-develop.web3auth.io/citadel-service";
    case BuildEnv.staging:
    case BuildEnv.production:
    default:
      return "https://api.web3auth.io/citadel-service";
  }
}

/// Ephemeral session-service storage URL.
String getStorageServerUrl(BuildEnv? buildEnv) {
  switch (buildEnv) {
    case BuildEnv.testing:
      return "https://api-develop.web3auth.io/session-service";
    case BuildEnv.staging:
    case BuildEnv.production:
    default:
      return "https://api.web3auth.io/session-service";
  }
}

/// Session websocket URL.
String getSessionSocketUrl(BuildEnv? buildEnv) {
  switch (buildEnv) {
    case BuildEnv.testing:
      return "https://develop-session.web3auth.io";
    case BuildEnv.staging:
    case BuildEnv.production:
    default:
      return "https://session.web3auth.io";
  }
}
