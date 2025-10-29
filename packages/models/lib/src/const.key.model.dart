class ConstKeyModel {
  static const clientIdGoogle =
      "77986096705-uqkd40rqnl8bft1vrsa2c5a6lmntbtja.apps.googleusercontent.com";
  static const apiKeyTwitter = "TCX7KwpGCULjcFzWFi90IugER";
  static const apiSecretKeyTwitter =
      "fgLyXfdoeEdzlNLaNJV3BcSqtq0kbB4LyCPxRnLg5cErF3San7";
  static const redirectURITwitter = "luminaAiimpluse://";
  static const redirectURITwitterDeeplink = "twitterkit-$apiKeyTwitter";
  static const channelIDLine = "2002897908";
  static const timeAddPointLiveStrem = 600;
  static const keySecureDeeplink =
      '672e72df5ef1acb64525ad9e016c7d76ec7010daa5b6bd6f4eb3998f959ced4e';
    static const ivSecureDeeplink =
      '288d46c4447c7b4fb54bd0e354f8557b';
  static String urlOpenAppTwitter =
      "twitterauth://authorize?consumer_key=$apiKeyTwitter&consumer_secret=$apiSecretKeyTwitter&oauth_callback=$redirectURITwitterDeeplink";
}
