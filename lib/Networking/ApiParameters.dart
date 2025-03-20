// ignore_for_file: non_constant_identifier_names

class ApiParameters {
  static const message = "message";
  static const success = "Success";
  static const authorization = "Authorization";
  static const bearer = "Bearer";

  static const token = "token";
  static const email = "email";
  static const classId = "classId";
  static const password = "password";
  static const currentPassword = "currentPassword";
  static const name = "name";
  static const firstName = "firstName";
  static const middleName = "middleName";
  static const lastName = "lastName";
  static const dateOfBirth = "dateOfBirth";
  static const qualification = "qualification";
  static const gender = "gender";
  static const mobile = "mobile";
  static const notifyEmail = "notifyEmail";
  static const addressLine1 = "addressLineOne";
  static const addressLine2 = "addressLineTwo";
  static const schoolName = "schoolName";
  static const tClass = "class";
  static const medium = "medium";
  static const state = "state";
  static const district = "district";
  static const taluka = "taluka";
  static const pinCode = "pinCode";
  static const registerBy = "registerBy";
  static const inRegisterBy = "inregisterBy";
  static const referralCode = "referralCode";
  static const otp = "otp";
  static const newPassword = "newPassword";
  static const confirmPassword = "confirmPassword";
  static const forgotPassword = "forgot-password";
  static const deleteUser = "delete-user";

  /* Type :- login, forgot-password */
  static const type = "type";

  static const stateId = "state_id";
  static const districtId = "district_id";
  static const talukaId = "taluka_id";

  static const categoryId = "categoryId";
  static const limit = "limit";
  static const offset = "offset";

  static const faqCategoryId = "faq_Category_id";
  static const subjectId = "subject_id";
  static const bharatSatExamId = "bharatSatExamId";
  static const eHallTicketId = "eHallTicketId";

  static const mockTestSubmissionsId = "mockTestSubmissions_id";

  static const orderId = "order_id";
  static const mockTestId = "mockTest_id";
  static const moduleId = "module_id";
  static const submittedAnswers = "submittedAnswers";
  static const submittedTime = "submittedTime";
  static const numberOfQuestionsData = "numberOfQuestionsData";
  static const startTime = "startTime";
  static const endTime = "endTime";
  static const submittedDateTime = "submitted_date";


  static const packageId = "package_id";

  static const amount = "amount";
  static const currency = "currency";
  static const blogCategoryId = "blog_Category_id";
  static const blogId = "blog_id";

  static const razorpayOrderId = "razorpay_order_id";
  static const razorpayPaymentId = "razorpay_payment_id";
  static const razorpaySignature = "razorpay_signature";

}

class UriConstant {

  // BASEURL
  // static const baseUrl = "http://192.168.1.45:5003/";
  // static const baseUrlForImage = "http://192.168.1.45:5003/uploads/";

  // static const baseUrlForImage = "https://api.learnandachieve.in/uploads/";
  // static const baseUrl = "https://api.learnandachieve.in/";

  static const baseUrlForImage = "https://stage-api.learnandachieve.in/uploads/";
  static const baseUrl = "https://stage-api.learnandachieve.in/";

  // static const baseUrlForImage = "https://learn-and-achieve-node-1.onrender.com/uploads/";
  // static const baseUrl = "https://learn-and-achieve-node-1.onrender.com/";

  static const addCoordinatorApi = "coordinator/add-coordinator";

  static const loginApi = "user/login";
  static const logoutApi = "user/logout";
  static const registerApi = "user/register";
  static const classApi = "class/getAllClasses";
  static const stateApi = "state/all";
  static const districtApi = "district/all";
  static const talukaApi = "taluka/all";
  static const pinCodeApi = "pincode/all";
  static const verifyUniqueCodeApi = "coordinator/verify-unique-code";
  static const verifyOtpApiForRegistration = "user/verify-otp-registration";
  static const verifyOtpApi = "user/verifyOtp";

  static const getUserDetailApi = "user/details";
  static const updateUserProfileApi = "user/updateProfile";
  static const deleteUserProfileApi = "user/deleteprofilePicture";

  static const forgetPasswordApi = "user/forgetPassword";
  static const changePasswordApi = "user/changePassword";
  static const resetPasswordApi = "user/resetPassword";
  static const deleteUserApi = "user/deleteUser";

  static const getAllPackageApi = "getAllPackageApi";

  static const termsConditionsApi = "termsConditions/get-terms-condition";
  static const privacyPolicyApi = "privacyPolicy/get-privacy-policy";
  static const faqApi = "faqCategory/list-all-faq-category";
  static const faqCategoryApi = "faq/list-all-faq";
  static const faqNew = "faq/getAll";
  static const aboutUsApi = "user/getAboutUsPageContent";

  static const subjectsApi = "studyMaterials/getAll";
  static const moduleApi = "studyMaterials/getAllModuleBySubject";
  static const topicApi = "studyMaterials/getAllTopics";

  static const packageApi = "package/getAll";
  static const packageDetailApi = "package/getDetailById";

  static const addPackageDetailApi = "package/addToCart";
  static const cartApi = "package/getAllCart";
  static const deleteCartApi = "package/deleteCart";
  static const checkReferralCodeApi = "package/checkReferralCode";
  static const createOrderApi = "package/createOrder";
  static const verifyPaymentApi = "package/verifyPayment";

  static const orderHistoryApi = "order/getAll";

  // static const blogCategoryApi = "blogCategory/list-all-blog-category";
  // static const blogApi = "blog/getAll";
  static const blogApi = "blog/getAllBlogApp";
  // static const blogApi = "blog/list-all-blog";
  // static const blogApiForHome = "blog/getAllBlogsData";
  static const blogApiForHome = "blog/getAllBlogApp";
  static const getBlogDetailsApi = "blog/getBlogDetailsById";
  static const orderInvoiceApi = "order/invoice";


  static const mockDataApi = "mockTest/getAll";
  static const mockQuestionApi = "mockTest/getAllQuestionById";
  static const bharatSatExamApi = "bharatSatExam/getAllQuestion";
  static const submitBharatSatExamApi = "bharatSatExam/submitbharatSatExam";

  static const submitMockTestApi = "mockTest/submitMockTest";
  static const getShowResultsApi = "mockTest/getShowResults";
  static const getViewResultApi = "mockTest/viewResult";
  static const refundAndCancellationApi = "cancellationPolicy/get-cancellation-Condition";

}

class StatusCodeConstant {
  /// Note: Only the widely used HTTP status codes are documented

  /// Informational
  static int CONTINUE = 100;
  static int SWITCHING_PROTOCOLS = 101;
  static int PROCESSING = 102; // RFC2518

  /// Success

  /// The request has succeeded
  static int OK = 200;

  /// The server successfully created a new resource
  static int CREATED = 201;
  static int ACCEPTED = 202;
  static int NON_AUTHORITATIVE_INFORMATION = 203;

  /// The server successfully processed the request, though no content is returned
  static int NO_CONTENT = 204;
  static int RESET_CONTENT = 205;
  static int PARTIAL_CONTENT = 206;
  static int MULTI_STATUS = 207; // RFC4918
  static int ALREADY_REPORTED = 208; // RFC5842
  static int IM_USED = 226; // RFC3229

  /// Redirection
  static int MULTIPLE_CHOICES = 300;
  static int MOVED_PERMANENTLY = 301;
  static int FOUND = 302;
  static int SEE_OTHER = 303;

  /// The resource has not been modified since the last request
  static int NOT_MODIFIED = 304;
  static int USE_PROXY = 305;
  static int RESERVED = 306;
  static int TEMPORARY_REDIRECT = 307;
  static int PERMANENTLY_REDIRECT = 308; // RFC7238

  /// Client Error

  /// The request cannot be fulfilled due to multiple errors
  static int BAD_REQUEST = 400;

  /// The user is unauthorized to access the requested resource
  static int UNAUTHORIZED = 401;
  static int PAYMENT_REQUIRED = 402;

  /// The requested resource is unavailable at this present time
  static int FORBIDDEN = 403;

  /// The requested resource could not be found
  /// Note: This is sometimes used to mask if there was an UNAUTHORIZED (401) or
  /// FORBIDDEN (403) error, for security reasons

  static int NOT_FOUND = 404;

  /// The request method is not supported by the following resource
  static int METHOD_NOT_ALLOWED = 405;

  /// The request was not acceptable
  static int NOT_ACCEPTABLE = 406;
  static int PROXY_AUTHENTICATION_REQUIRED = 407;
  static int REQUEST_TIMEOUT = 408;

  /// The request could not be completed due to a conflict with the current state
  /// of the resource
  static int CONFLICT = 409;
  static int GONE = 410;
  static int LENGTH_REQUIRED = 411;
  static int PRECONDITION_FAILED = 412;
  static int REQUEST_ENTITY_TOO_LARGE = 413;
  static int REQUEST_URI_TOO_LONG = 414;
  static int UNSUPPORTED_MEDIA_TYPE = 415;
  static int REQUESTED_RANGE_NOT_SATISFIABLE = 416;
  static int EXPECTATION_FAILED = 417;
  static int I_AM_A_TEAPOT = 418; // RFC2324
  static int UNPROCESSABLE_ENTITY = 422; // RFC4918
  static int LOCKED = 423; // RFC4918
  static int FAILED_DEPENDENCY = 424; // RFC4918
  static int RESERVED_FOR_WEBDAV_ADVANCED_COLLECTIONS_EXPIRED_PROPOSAL =
      425; // RFC2817
  static int UPGRADE_REQUIRED = 426; // RFC2817
  static int PRECONDITION_REQUIRED = 428; // RFC6585
  static int TOO_MANY_REQUESTS = 429; // RFC6585
  static int REQUEST_HEADER_FIELDS_TOO_LARGE = 431; // RFC6585

  /// Server Error

  /// The server encountered an unexpected error

  /// Note: This is a generic error message when no specific message
  /// is suitable
  static int INTERNAL_SERVER_ERROR = 500;

  /// The server does not recognise the request method
  static int NOT_IMPLEMENTED = 501;
  static int BAD_GATEWAY = 502;
  static int SERVICE_UNAVAILABLE = 503;
  static int GATEWAY_TIMEOUT = 504;
  static int VERSION_NOT_SUPPORTED = 505;
  static int VARIANT_ALSO_NEGOTIATES_EXPERIMENTAL = 506; // RFC2295
  static int INSUFFICIENT_STORAGE = 507; // RFC4918
  static int LOOP_DETECTED = 508; // RFC5842
  static int NOT_EXTENDED = 510; // RFC2774
  static int NETWORK_AUTHENTICATION_REQUIRED = 511;
}
