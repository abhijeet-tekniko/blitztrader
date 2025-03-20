// ignore_for_file: depend_on_referenced_packages
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/instance_manager.dart';
import 'package:intl/intl.dart';
import 'package:blitz_trader/Networking/Models/LoggedInDevice.dart';
import 'package:blitz_trader/Networking/Models/about_us_modal.dart';
import 'package:blitz_trader/Networking/Models/all_results_modal.dart';
import 'package:blitz_trader/Networking/Models/blog_data_modal.dart';
import 'package:blitz_trader/Networking/Models/blog_detail_modal.dart';
import 'package:blitz_trader/Networking/Models/cart_modal.dart';
import 'package:blitz_trader/Networking/Models/class_modal.dart';
import 'package:blitz_trader/Networking/Models/coordinator_data_modal.dart';
import 'package:blitz_trader/Networking/Models/district_modal.dart';
import 'package:blitz_trader/Networking/Models/faq_category_modal.dart';
import 'package:blitz_trader/Networking/Models/faq_modal.dart';
import 'package:blitz_trader/Networking/Models/faq_new_modal.dart';
import 'package:blitz_trader/Networking/Models/mock_data_modal.dart';
import 'package:blitz_trader/Networking/Models/mock_question_modal.dart';
import 'package:blitz_trader/Networking/Models/modules_modal.dart';
import 'package:blitz_trader/Networking/Models/order_data_modal.dart';
import 'package:blitz_trader/Networking/Models/order_history_modal.dart';
import 'package:blitz_trader/Networking/Models/package_detail_modal.dart';
import 'package:blitz_trader/Networking/Models/package_modal.dart';
import 'package:blitz_trader/Networking/Models/pin_code_modal.dart';
import 'package:blitz_trader/Networking/Models/privacy_policy_modal.dart';
import 'package:blitz_trader/Networking/Models/refund_cancellation_modal.dart';
import 'package:blitz_trader/Networking/Models/single_result_modal.dart';
import 'package:blitz_trader/Networking/Models/state_modal.dart';
import 'package:blitz_trader/Networking/Models/subject_modal.dart';
import 'package:blitz_trader/Networking/Models/taluka_modal.dart';
import 'package:blitz_trader/Networking/Models/terms_and_conditions_modal.dart';
import 'package:blitz_trader/Networking/Models/topic_modal.dart';
import 'package:blitz_trader/Networking/Models/user_data_modal.dart';
import '../Utility/DataBase/DataBaseConstant.dart';
import '../Utility/DataBase/DataBaseHelper.dart';
import '../Utility/Utils.dart';
import 'ApiParameters.dart';
import 'APIClient.dart';

class Apis {
  static Future<String> userToken() async {
    final userDataFromLocalDataBase = ''.obs;
    UserDataModal? userData;
    final token = ''.obs;

    userDataFromLocalDataBase.value = await DataBaseHelper().getParticularData(
        key: DataBaseConstant.userDetail,
        tableName: DataBaseConstant.tableNameForUserDetail);

    userData =
        UserDataModal.fromJson(jsonDecode(userDataFromLocalDataBase.value));

    token.value = '${ApiParameters.bearer} ${userData.token}';

    //
    return token.value;
  }

  /*
  static Future<UserDataModal?> getUserDataApi() async {
    UserDataModal? userDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.getUserDetailApi,
        DioMethod.get,
        contentType: 'application/json',
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );

      // Extract server date from headers
      String? serverDate = response.headers['date']?.first; // From headers
      print('serverDate: $serverDate');

      try {
        if (serverDate != null) {
          // Define a DateFormat for RFC 1123
          final DateFormat rfc1123Format = DateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'", 'en_US');

          // Parse the date and convert to UTC
          DateTime parsedDate = rfc1123Format.parseUTC(serverDate).toLocal();
          print("Parsed Server Date in UTC: $parsedDate");
        }
      } catch (e) {
        print("Error in Parsed Server Date in UTC: $e");
      }

      userDataModal = UserDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return userDataModal;
      }
    } catch (e) {
      print("Network error occurred: $e");
    }
    return null;
  }
  * */

  static Future<UserDataModal?> getUserDataApi() async {
    UserDataModal? userDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.getUserDetailApi,
        DioMethod.get,
        contentType: 'application/json',
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );

      // Extract server date from headers

      userDataModal = UserDataModal.fromJson(response.data);

      String? serverDate =  response.headers['date']?.first; // From headers
      try {
        if (serverDate != null) {
          // Define a DateFormat for RFC 1123

          final DateFormat rfc1123Format =
              DateFormat("EEE, dd MMM yyyy HH:mm:ss 'GMT'", 'en_US');

          // Parse the date and convert to UTC
          DateTime parsedDate = rfc1123Format.parseUTC(serverDate).toLocal();
          userDataModal.serverDateTIme = parsedDate;

          print("Parsed Server Date in UTC: $parsedDate");
        }
      } catch (e) {
        print("Error in Parsed Server Date in UTC: $e");
      }
      if (await Utils.checkResponses(response: response)) {
        return userDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<UserDataModal?> updateUserProfileApi({File? image}) async {
    UserDataModal? userDataModal;
    try {
      FormData formData = FormData.fromMap({
        'profilePicture': await MultipartFile.fromFile(image?.path ?? ''),
      });

      final response = await APIClient.instance.request(
        UriConstant.updateUserProfileApi,
        DioMethod.post,
        formData: formData,
        contentType: 'application/json',
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      userDataModal = UserDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return userDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> deleteProfileApi() async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.deleteUserProfileApi,
          DioMethod.delete,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<UserDataModal?> loginApi(
      {required Map<String, dynamic> bodyParams}) async {
    UserDataModal? userDataModal;
    LoggedInDevice? loggedInDevice;
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.loginApi,
          DioMethod.post,
          formData: bodyParams,
        );

        userDataModal = UserDataModal.fromJson(response.data);
        if (await Utils.checkResponses(response: response)) {
          return userDataModal;
        } else if (response.statusCode == StatusCodeConstant.CREATED) {
          loggedInDevice = LoggedInDevice.fromJson(response.data);
          // SignInController signInController = Get.find();
          // signInController.logoutDialog(loggedInDevice!.data?[0],loggedInDevice?.token);
        } else {
          Utils.showToast("Something Went Wrong!");
        }
        return null;
      },
    );
  }

  static Future<UserDataModal?> verifyOtpApi(
      {required Map<String, dynamic> bodyParams,
      required String token,
      required String api}) async {
    UserDataModal? userDataModal;
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance
            .request(api, DioMethod.post, formData: bodyParams, headers: {
          ApiParameters.authorization: token,
        });
        userDataModal = UserDataModal.fromJson(response.data);
        if (await Utils.checkResponses(response: response)) {
          return userDataModal;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> logoutApi({required String token}) async {
     return APIClient.executeApi(
      () async {
        Response response = await APIClient.instance
            .request(UriConstant.logoutApi, DioMethod.post, headers: {
          ApiParameters.authorization: token,
        });
        return response;
        //  if (await Utils.checkResponses(response: response)) {
        //   return response.data;
        // } else {
        //   // print('API call failed: \n\n\n ${response.statusMessage}');
        // }
        return null;
      },
    );
  }

  static Future<Response?> verifyOtpForDeleteUserApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.verifyOtpApi,
          DioMethod.post,
          formData: bodyParams,
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> forgetPasswordApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.forgetPasswordApi,
          DioMethod.post,
          formData: bodyParams,
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> verifyUniqueCodeApi(
      {required Object bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.verifyUniqueCodeApi,
          DioMethod.post,
          formData: bodyParams,
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> registerApi({required Object bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.registerApi,
          DioMethod.post,
          formData: bodyParams,
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> resetPasswordApi(
      {required Map<String, dynamic> bodyParams, headers}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
            UriConstant.resetPasswordApi, DioMethod.post,
            formData: bodyParams, headers: headers);
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> deleteUserApi() async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.deleteUserApi,
          DioMethod.post,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<ClassModal?> getClassApi() async {
    ClassModal? classModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.classApi,
        DioMethod.get,
        // contentType: 'application/json',
      );
      classModal = ClassModal.fromJson(response.data);
      //print('classModal:::  ${classModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return classModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<StateModal?> getStateApi() async {
    StateModal? stateModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.stateApi,
        DioMethod.get,
        // contentType: 'application/json',
      );
      stateModal = StateModal.fromJson(response.data);
      //print('stateModal:::  ${stateModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return stateModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<DistrictModal?> getDistrictApi(
      {required Map<String, dynamic> bodyParams}) async {
    DistrictModal? districtModal;
    try {
      final response = await APIClient.instance
          .request(UriConstant.districtApi, DioMethod.get, param: bodyParams
              // contentType: 'application/json',
              );
      districtModal = DistrictModal.fromJson(response.data);
      //print('districtModal:::  ${districtModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return districtModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<TalukaModal?> getTalukaApi(
      {required Map<String, dynamic> bodyParams}) async {
    TalukaModal? talukaModal;
    try {
      final response = await APIClient.instance
          .request(UriConstant.talukaApi, DioMethod.get, param: bodyParams
              // contentType: 'application/json',
              );
      talukaModal = TalukaModal.fromJson(response.data);
      //print('talukaModal:::  ${talukaModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return talukaModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<PinCodeModal?> getPinCodeApi(
      {required Map<String, dynamic> bodyParams}) async {
    PinCodeModal? pinCodeModal;
    try {
      final response = await APIClient.instance
          .request(UriConstant.pinCodeApi, DioMethod.get, param: bodyParams
              // contentType: 'application/json',
              );
      pinCodeModal = PinCodeModal.fromJson(response.data);
      //print('pinCodeModal:::  ${pinCodeModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return pinCodeModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> changePasswordApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.changePasswordApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<TermsAndConditionsModal?> termsAndConditionsApi() async {
    TermsAndConditionsModal? termsAndConditionsModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.termsConditionsApi,
        DioMethod.get,
        contentType: 'application/json',
      );
      termsAndConditionsModal = TermsAndConditionsModal.fromJson(response.data);
      //print('termsAndConditionsModal:::  ${termsAndConditionsModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return termsAndConditionsModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<PrivacyPolicyModal?> privacyPolicyApi() async {
    PrivacyPolicyModal? privacyPolicyModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.privacyPolicyApi,
        DioMethod.get,
        contentType: 'application/json',
      );
      privacyPolicyModal = PrivacyPolicyModal.fromJson(response.data);
      //print('privacyPolicyModal:::  ${privacyPolicyModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return privacyPolicyModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<FAQModal?> faqApi() async {
    FAQModal? faqModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.faqApi,
        DioMethod.get,
        contentType: 'application/json',
      );
      faqModal = FAQModal.fromJson(response.data);
      //print('privacyPolicyModal:::  ${faqModal.availableDataCount}');
      if (await Utils.checkResponses(response: response)) {
        return faqModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<AboutUsModal?> aboutUsApi() async {
    AboutUsModal? aboutUsModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.aboutUsApi,
        DioMethod.get,
        contentType: 'application/json',
      );
      aboutUsModal = AboutUsModal.fromJson(response.data);
      //print('aboutUsModal:::  ${aboutUsModal.message}');
      if (await Utils.checkResponses(response: response)) {
        return aboutUsModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<FAQCategoryModal?> faqCategoryApi(
      {required Map<String, dynamic> bodyParams}) async {
    FAQCategoryModal? faqCategoryModal;
    try {
      final response = await APIClient.instance
          .request(UriConstant.faqCategoryApi, DioMethod.get, param: bodyParams
              // contentType: 'application/json',
              );
      faqCategoryModal = FAQCategoryModal.fromJson(response.data);
      //print('faqCategoryModal:::  ${faqCategoryModal.availableDataCount}');
      if (await Utils.checkResponses(response: response)) {
        return faqCategoryModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<FAQNewModal?> faqNewApi(
      {required Map<String, dynamic> bodyParams}) async {
    FAQNewModal? faqNewModal;
    try {
      final response = await APIClient.instance
          .request(UriConstant.faqNew, DioMethod.get, param: bodyParams
              // contentType: 'application/json',
              );
      faqNewModal = FAQNewModal.fromJson(response.data);
      //print('faqCategoryModal:::  ${faqCategoryModal.availableDataCount}');
      if (await Utils.checkResponses(response: response)) {
        return faqNewModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<SubjectModal?> subjectsApi(
      {required Map<String, dynamic> bodyParams}) async {
    SubjectModal? subjectModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.subjectsApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      subjectModal = SubjectModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return subjectModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<ModulesModal?> modulesApi(
      {required Map<String, dynamic> bodyParams}) async {
    ModulesModal? modulesModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.moduleApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      modulesModal = ModulesModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return modulesModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<TopicModal?> topicApi(
      {required Map<String, dynamic> bodyParams}) async {
    TopicModal? topicModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.topicApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      topicModal = TopicModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return topicModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<PackageModal?> packageApi(
      {required Map<String, dynamic> bodyParams}) async {
    PackageModal? packageModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.packageApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      packageModal = PackageModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return packageModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<PackageDetailModal?> packageDetailApi(
      {required Map<String, dynamic> bodyParams}) async {
    PackageDetailModal? packageDetailModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.packageDetailApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      packageDetailModal = PackageDetailModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return packageDetailModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> addToCartApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.addPackageDetailApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<CartModal?> cartApi() async {
    CartModal? cartModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.cartApi,
        DioMethod.get,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      cartModal = CartModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return cartModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> deleteCartApi({required String cartId}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          '${UriConstant.deleteCartApi}/$cartId',
          DioMethod.delete,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> checkReferralCodeApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.checkReferralCodeApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<OrderDataModal?> createOrderApi(
      {required Map<String, dynamic> bodyParams}) async {
    OrderDataModal? orderDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.createOrderApi,
        DioMethod.post,
        formData: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      orderDataModal = OrderDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return orderDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> verifyPaymentApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.verifyPaymentApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<OrderHistoryModal?> orderHistoryApi(
      {required Map<String, dynamic> bodyParams}) async {
    OrderHistoryModal? orderHistoryModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.orderHistoryApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      orderHistoryModal = OrderHistoryModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return orderHistoryModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<BlogDataModal?> getBlogApi(
      {required Map<String, dynamic> bodyParams}) async {
    BlogDataModal? blogDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.blogApi,
        DioMethod.get,
        param: bodyParams,
        // headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      blogDataModal = BlogDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return blogDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<BlogDataModal?> getBlogForHomeApi(
      {required Map<String, dynamic> bodyParams}) async {
    BlogDataModal? blogDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.blogApiForHome,
        DioMethod.get,
        param: bodyParams,
        // headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      blogDataModal = BlogDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return blogDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<BlogDetailModal?> blogDetailApi(
      {required Map<String, dynamic> bodyParams}) async {
    BlogDetailModal? blogDetailModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.getBlogDetailsApi,
        DioMethod.get,
        param: bodyParams,
      );
      blogDetailModal = BlogDetailModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return blogDetailModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<CoordinatorDataModal?> addCoordinatorApi(
      {required Map<String, dynamic> bodyParams}) async {
    CoordinatorDataModal? coordinatorDataModal;
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.addCoordinatorApi,
          DioMethod.post,
          formData: bodyParams,
        );
        coordinatorDataModal = CoordinatorDataModal.fromJson(response.data);
        if (await Utils.checkResponses(response: response)) {
          return coordinatorDataModal;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> orderInvoiceApi({required String orderId}) async {
    try {
      final response = await APIClient.instance.request(
        '${UriConstant.orderInvoiceApi}/$orderId',
        DioMethod.get,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      if (await Utils.checkResponses(response: response)) {
        return response;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
      return null;
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<MockDataModal?> getMockDataApi(
      {required Map<String, dynamic> bodyParams}) async {
    MockDataModal? mockDataModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.mockDataApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      mockDataModal = MockDataModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return mockDataModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<MockQuestionModal?> getBharatSatExamApi(
      {required Map<String, dynamic> bodyParams}) async {
    MockQuestionModal? mockQuestionModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.bharatSatExamApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      mockQuestionModal = MockQuestionModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return mockQuestionModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<MockQuestionModal?> getMockQuestionApi(
      {required Map<String, dynamic> bodyParams}) async {
    MockQuestionModal? mockQuestionModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.mockQuestionApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      mockQuestionModal = MockQuestionModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return mockQuestionModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<Response?> submitMockTestApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.submitMockTestApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<Response?> submitBharatSATApi(
      {required Map<String, dynamic> bodyParams}) async {
    return APIClient.executeApi(
      () async {
        final response = await APIClient.instance.request(
          UriConstant.submitBharatSatExamApi,
          DioMethod.post,
          formData: bodyParams,
          headers: {HttpHeaders.authorizationHeader: await userToken()},
        );
        if (await Utils.checkResponses(response: response)) {
          return response;
        } else {
          //print('API call failed: \n\n\n ${response.statusMessage}');
        }
        return null;
      },
    );
  }

  static Future<AllResultsModal?> getAllResultsApi(
      {required Map<String, dynamic> bodyParams}) async {
    AllResultsModal? allResultsModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.getShowResultsApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      allResultsModal = AllResultsModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return allResultsModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<SingleResultModal?> getSingleResultsApi(
      {required Map<String, dynamic> bodyParams}) async {
    SingleResultModal? singleResultModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.getViewResultApi,
        DioMethod.get,
        param: bodyParams,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      singleResultModal = SingleResultModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return singleResultModal;
      } else {
        //print('API call failed: \n\n\n ${response.statusMessage}');
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }

  static Future<RefundAndCancellationModal?>
      getRefundAndCancellationApi() async {
    RefundAndCancellationModal? refundAndCancellationModal;
    try {
      final response = await APIClient.instance.request(
        UriConstant.refundAndCancellationApi,
        DioMethod.get,
        headers: {HttpHeaders.authorizationHeader: await userToken()},
      );
      refundAndCancellationModal =
          RefundAndCancellationModal.fromJson(response.data);
      if (await Utils.checkResponses(response: response)) {
        return refundAndCancellationModal;
      }
    } catch (e) {
      //print('Network error occurred:  \n\n\n$e');
    }
    return null;
  }
}
