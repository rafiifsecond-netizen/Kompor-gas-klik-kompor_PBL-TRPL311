class AppRoutes {
  // Splash & Auth
  static const String splash = '/';
  static const String landing = '/landing';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Customer Routes
  static const String customerHome = '/customer/home';
  static const String customerCatalog = '/customer/catalog';
  static const String customerServiceDetail = '/customer/service-detail';
  static const String customerSelectAddress = '/customer/select-address';
  static const String customerSelectSchedule = '/customer/select-schedule';
  static const String customerSelectTechnician = '/customer/select-technician';
  static const String customerBookingSummary = '/customer/booking-summary';
  static const String customerPayment = '/customer/payment';
  static const String customerOrderTracking = '/customer/order-tracking';
  static const String customerOrderHistory = '/customer/order-history';
  static const String customerChat = '/customer/chat';
  static const String customerChatDetail = '/customer/chat/detail';
  static const String customerReview = '/customer/review';
  static const String customerProfile = '/customer/profile';
  static const String customerNotification = '/customer/notification';
  static const String customerHelpCenter = '/customer/help-center';
  static const String customerEditAddress = '/customer/edit-address';

  // Technician Routes
  static const String technicianPending = '/technician/pending';
  static const String technicianDashboard = '/technician/dashboard';
  static const String technicianIncomingOrders = '/technician/incoming-orders';
  static const String technicianOrderDetail = '/technician/order-detail';
  static const String technicianCustomerLocation =
      '/technician/customer-location';
  static const String technicianUpdateStatus = '/technician/update-status';
  static const String technicianAdditionalCost = '/technician/additional-cost';
  static const String technicianChat = '/technician/chat';
  static const String technicianServiceHistory = '/technician/service-history';
  static const String technicianProfile = '/technician/profile';
  static const String technicianRatingHistory = '/technician/rating-history';
  static const String technicianPerformance = '/technician/performance';
}
