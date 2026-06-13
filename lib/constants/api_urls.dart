import '../model/order_list_model.dart';

class ApiUrls {

  static const String baseUrl = 'https://hoperiseapi.hoprise.com';

  static const String baseUrl2 =
      'https://darjuv9.com/bvcxty/yhupkls/uyty78bbjs/uytyutnnbbs/oiuibhvfdsbcx/bgvsdws/service.asmx';

  ///login - Customer
  static const String sendOtp = '$baseUrl/Register/send_otp';
  static const String registerCustomer = '$baseUrl/Register/user_auth_mobile';
  static const String deleteAccount = '$baseUrl/Dashboard/delete_customer_account';
  static const String getStateList = '$baseUrl/Gallery/GetStateList';
  static const String getDistrictList = '$baseUrl/Gallery/GetDistrictList';

  ///user profile
  static const String uploadProfilePic =
      '$baseUrl/Gallery/upload_profile_image';
  static const String getProfile = '$baseUrl/Register/get_customer_profile';
  static const String updateProfile =
      '$baseUrl/Register/update_customer_profile';

  // static const String changePassword = '$baseUrl/Register/change_passowrd';
  // static const String forgotPassword = '$baseUrl/Register/forgot_password';

  ///shopping
    static const String getCategory = '$baseUrl/Product/GetProductCategory';
  static const String getCategoryProducts = '$baseUrl/Product/GetProductList';
  static const String getHomeData = '$baseUrl/Gallery/GetHomePageAPI';
  static const String getAchieverList = '$baseUrl/Gallery/GetAchieverList';
  static const String getBrandProductList =
      '$baseUrl/Product/GetProductListBrand_wise';
  static const String getProductDetail =
      '$baseUrl/Product/GetProduct_productid';

  ///wishlist
  static const String getWishlist = '$baseUrl/Product/Get_wish_list_product';
  static const String addWishlist = '$baseUrl/Product/wish_list_product_add';

  ///Cart
  static const String getCartItems = '$baseUrl/OrderView/get_cart_item';
  static const String addCartItems = '$baseUrl/OrderView/cart_update';
  static const String removeCartItems = '$baseUrl/OrderView/cart_remove_item';
  static const String shippingCharge = '$baseUrl/OrderView/get_freight_charge';

  //order
  static const String orderId = '$baseUrl/OrderView/getOrder_id_random';
  static const String placeOrder = '$baseUrl/OrderView/addOrder';
  static const String placeGroupOrder = '$baseUrl/OrderView/addOrder_group';

  ///order
  static const String getOrderList = '$baseUrl/OrderView/get_orderList';
  static const String viewOrderdetail ="$baseUrl/OrderView/get_orderDetails";
  static const String getProductReview = '$baseUrl/Product/GetProductRating';
  static const String addProductReview =
      '$baseUrl/Product/product_rating_comment_add';

  ///address
  static const String getAddress = '$baseUrl/OrderView/get_address';
  static const String addAddress = '$baseUrl/OrderView/add_new_address';
  static const String removeAddress = '$baseUrl/OrderView/remove_address';
  static const String updateAddress = '$baseUrl/OrderView/change_address';

  ///DISTRIBUTOR
  static const String disLogin = '$baseUrl/Register/distributor_login';
  static const String disRegister = '$baseUrl/Register/distributor_register';
  static const String forgotPass = '$baseUrl/Register/forgot_password';

  static const String getDisProfile =
      '$baseUrl/Dashboard/get_distributor_profile';
  static const String updateDisProfile = '$baseUrl/Dashboard/update_profile';
  static const String updateNomineeProfile =
      '$baseUrl/Dashboard/nominee_update';
  static const String updateBankProfile = '$baseUrl/Dashboard/account_update';
  static const String getBankName = '$baseUrl/Gallery/GetBankList';
  static const String getOrderViewSaleType =
      '$baseUrl/OrderView/getSale_type_list';

  ///My_Details
  static const String getMyDetails =
      '$baseUrl/Dashboard/get_distributor_dashboard_info';

  static const getNotification =
      "$baseUrl/Dashboard/get_push_notification";


  static const String getNotificationShow =
      '$baseUrl/Dashboard/get_push_notification_msg_id';
  ///Wallet_Details
  static const String getWalletDetails =
      '$baseUrl/Dashboard/get_account_summary';

  ///Payout
  static const String getPayoutDetails = '$baseUrl/Dashboard/get_last_payment';

  ///Order_History
  static const String getOrderHistory = '$baseUrl/OrderView/get_orderHistory';

  ///Distributor_menu

  ///Account_Summary
  static const String getAccountSummary =
      '$baseUrl/Dashboard/get_account_summary';

  ///Loyalty_Program_status
  static const String getLoyaltyProgramStatus =
      '$baseUrl/Dashboard/get_loyalty_program_status';

  ///Payment_mode
  static const String getPaymentMode = '$baseUrl/Dashboard/get_payment_mode';
  static const String updateBankDeposit = '$baseUrl/Dashboard/bank_deposite';

  ///Bank_Deposit_View_Screen
  static const String getBaankDepositView =
      '$baseUrl/Dashboard/bank_deposite_view';
  static const String getAccountSummaryView =
      '$baseUrl/Dashboard/get_accountLedger_view';

  ///View_order
  static const String getViewOrderTable = '$baseUrl/OrderView/get_orderList';
  static const String getPackageList = '$baseUrl/OrderView/getPackage_list';
  static const String getProductList = '$baseUrl/OrderView/getProduct_list';
  static const String getPurchaseListTable =
      '$baseUrl/OrderView/get_distributor_purchaseList';
  static const String getPriceList = '$baseUrl/OrderView/Get_PriceList';
  static const String getMatchingIncomeReportTable =
      '$baseUrl/Income/GetMatchingIncome';
  static const String getMonthlyCombinedIncomeTable =
      '$baseUrl/Income/GetCombinedIncome';
  static const String getRewardIncomeTable =
      '$baseUrl/Income/GetAnnualReward_income';
  static const String getSponsorTeamReportTable =
      '$baseUrl/MyTeam/Get_sponsor_team_report';
  static const String getDirectSponsorIdTable =
      '$baseUrl/MyTeam/GetDirectSponsorIDS';
  static const String postChangeOldPassword =
      '$baseUrl/Register/change_passowrd';
  static const String getKycDocument =
      '$baseUrl/Dashboard/get_kyc_documents';
  static const String getNewTicketSupport =
      '$baseUrl/other/GetFeedbackDropdown';
  static const String postNewTicketSupport =
      '$baseUrl/other/feedback_add';
  static const String getLatestUpdate =
      '$baseUrl/Gallery/Get_latest_update';
  static const String getGstRegistration=
      '$baseUrl/other/get_gst_info';
  static const String getMenuIcon=
      '$baseUrl/Dashboard/get_dashboard_menu';
  static const String idCardVerification = '$baseUrl/Get_IDCardVisibility';
  static const String gstUpdate = '$baseUrl/other/gstn_update';
  static const String getShoppingVoucherTable = '$baseUrl/Dashboard/get_shopping_voucher';
  static const String getRepurchaseIncomeTable = '$baseUrl/Income/GetRepurchaseIncome';
  static const String getIntroducerIdTable = '$baseUrl/MyTeam/GetDirectIntroducerIDs';
  static const String getDivaClubMemberIdTable = '$baseUrl/MyTeam/get_diva_club_member';
  static const String getWebViewUrl = '$baseUrl/Dashboard/get_quickLink_status';
  static const String getCurrentMonthBusiness = '$baseUrl/Dashboard/get_cur_month_business_status';
  static const String getDownlineAll = '$baseUrl/MyTeam/Get_All_downline';
  static const String getMeetingView = '$baseUrl/other/training_req_view';
  static const String getMyOffers = '$baseUrl/Dashboard/get_offer_status';
  static const String updateKycDocument = '$baseUrl/Dashboard/documents_update';
  static const String matchingTeamReport = '$baseUrl/MyTeam/Get_matching_team_report';
  static const String getIncentiveTable = '$baseUrl/Income/GetMentorshipIncome';
  static const String getMatchingIncomePrint = '$baseUrl/Income/GetMatchingIncome_print';
  static const String getMonthlyBusinessIncomePrint = '$baseUrl/Income/GetRepurchaseIncomePrint_New';
  static const String getCombinedIncomePrint = '$baseUrl/Income/GetCombinedIncome_details';
  static const String getMatchingTeamReportTable = '$baseUrl/MyTeam/Get_matching_team_report';
  static const String getFranchiseListTable = '$baseUrl/OrderView/getfranchise_list';
  static const String getQuickBuyShowListTable = '$baseUrl/OrderView/getProduct_list';
  static const String todaybusinessUrl = '$baseUrl/Dashboard/get_today_cur_business_status';
  static const String traningrequrl = '$baseUrl/other/training_req_view';
  static const String getintroducerteamUrl ="$baseUrl/MyTeam/Get_introducer_team_report";
  static const String getrankcertificateurl = "$baseUrl/Dashboard/get_distributor_dashboard_info";
  static const String getGenerateQrCode = '$baseUrl/Dashboard/generate_dynamic_qr_code';
 // static const String updateMeetingRequestModel = '$baseUrl/other/training_req_add';
  static const String updatemeetingviewUrl ="$baseUrl/other/training_req_add";
  static  const String getmatchingteamUrl = "$baseUrl/MyTeam/Get_matching_team_report";
  static const String getSupportTableurl = "$baseUrl/other/GetFeedbackList";
  static const String getUpiFundStatusCheck = "$baseUrl/Dashboard/get_dynamic_qr_paymentStatus";
  static const String getweburl = "$baseUrl/Dashboard/get_quickLink_status";
  static const String getPriceListUrl = "$baseUrl/OrderView/Get_PriceList";
  static const String getdistnoUrl = "$baseUrl/Dashboard/get_distno_username_wise";
  static const String getPlacementjoinUrl = "$baseUrl/Register/get_placement_status";
  static const String updatedRegisterUrl = "$baseUrl/Register/distributor_register";
  static const String updatedloginverify ="$baseUrl/Register/accept_policy_update";
  static const String cartstockCheck ="$baseUrl/OrderView/check_stock";
  static const String orderOfferSectionQuickBuy ="$baseUrl/OrderView/get_offer_item";
  static const String placementTree ="$baseUrl/MyTeam/Get_placementTree";
  static const String searchPlacementTreeId ="$baseUrl/MyTeam/search_placement_tree_id";
  static const String directTree ="$baseUrl/MyTeam/Get_directTree";
  static const String searchDirectDistno ="$baseUrl/MyTeam/search_direct_downtree_id";
}
