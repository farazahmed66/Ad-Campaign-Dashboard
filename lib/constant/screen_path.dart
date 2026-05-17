class ScreenPath {
  static const splashScreenPath = "/splash-screen";
  static const campaignListScreenPath = "/campaign-list-screen";
  static const spendSummaryScreenPath = "/spend-summary-screen";
  static const alertScreenPath = "/alert-screen";
  static const campaignDetailsScreenPath = "/campaign-details-screen/:campaignId";

  static const profileScreenPath = "/profile-screen";

  static String campaignDetails(String campaignId) =>
      "/campaign-details-screen/$campaignId";
}