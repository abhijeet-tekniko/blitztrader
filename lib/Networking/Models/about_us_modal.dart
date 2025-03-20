class AboutUsModal {
  String? message;
  AboutUs? aboutUs;

  AboutUsModal({this.message, this.aboutUs});

  AboutUsModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    aboutUs =
    json['data'] != null ? AboutUs.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (aboutUs != null) {
      data['data'] = aboutUs!.toJson();
    }
    return data;
  }
}

class AboutUs {
  String? sId;
  String? cardOneTitle;
  String? cardOneDescription;
  String? cardTwoTitle;
  String? cardTwoDescription;
  String? cardThreeTitle;
  String? cardThreeDescription;
  String? cardFourTitle;
  String? cardFourDescription;

  AboutUs(
      {this.sId,
        this.cardOneTitle,
        this.cardOneDescription,
        this.cardTwoTitle,
        this.cardTwoDescription,
        this.cardThreeTitle,
        this.cardThreeDescription,
        this.cardFourTitle,
        this.cardFourDescription});

  AboutUs.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    cardOneTitle = json['cardOneTitle'];
    cardOneDescription = json['cardOneDescription'];
    cardTwoTitle = json['cardTwoTitle'];
    cardTwoDescription = json['cardTwoDescription'];
    cardThreeTitle = json['cardThreeTitle'];
    cardThreeDescription = json['cardThreeDescription'];
    cardFourTitle = json['cardFourTitle'];
    cardFourDescription = json['cardFourDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['cardOneTitle'] = cardOneTitle;
    data['cardOneDescription'] = cardOneDescription;
    data['cardTwoTitle'] = cardTwoTitle;
    data['cardTwoDescription'] = cardTwoDescription;
    data['cardThreeTitle'] = cardThreeTitle;
    data['cardThreeDescription'] = cardThreeDescription;
    data['cardFourTitle'] = cardFourTitle;
    data['cardFourDescription'] = cardFourDescription;
    return data;
  }
}
