class TopicModal {
  String? message;
  List<TopicList>? topicList;

  TopicModal({this.message, this.topicList});

  TopicModal.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['topicList'] != null) {
      topicList = <TopicList>[];
      json['topicList'].forEach((v) {
        topicList!.add(TopicList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (topicList != null) {
      data['topicList'] = topicList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TopicList {
  String? sId;
  String? topicId;
  String? topicName;
  String? details;
  List<String>? youtubeLinks;
  // List<YoutubeUrl>? youtube;
  List<UploadedFiles>? uploadedFiles;
  String? subjectId;
  String? medium;


  TopicList(
      {this.sId,
        this.topicId,
        this.topicName,
        this.details,
        this.youtubeLinks,
        // this.youtube,
        this.uploadedFiles,
        this.subjectId,
        this.medium,
      });

  TopicList.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    topicId = json['topic_id'];
    topicName = json['topic_name'];
    details = json['details'];
    youtubeLinks = json['youtube_links'].cast<String>();

    // if (json['youtube_links'] != null) {
    //   youtube = <YoutubeUrl>[];
    //   json['youtube_links'].forEach((v) {
    //     youtube!.add(YoutubeUrl.fromJson(v));
    //   });
    // }

    if (json['uploaded_files'] != null) {
      uploadedFiles = <UploadedFiles>[];
      json['uploaded_files'].forEach((v) {
        uploadedFiles!.add(UploadedFiles.fromJson(v));
      });
    }
    subjectId = json['subject_id'];
    medium = json['medium'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['topic_id'] = topicId;
    data['topic_name'] = topicName;
    data['details'] = details;
    data['youtube_links'] = youtubeLinks;
    if (uploadedFiles != null) {
      data['uploaded_files'] = uploadedFiles!.map((v) => v.toJson()).toList();
    }
    data['subject_id'] = subjectId;
    data['medium'] = medium;
    return data;
  }
}

class UploadedFiles {
  String? name;
  int? size;
  String? url;

  UploadedFiles({this.name, this.size, this.url});

  UploadedFiles.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    size = json['size'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['size'] = size;
    data['url'] = url;
    return data;
  }
}

// class YoutubeUrl {
//   YoutubePlayerController? controller;
//   String? url;
//
//   YoutubeUrl({required this.controller, this.url});
//
//   YoutubeUrl.fromJson(Map<String, dynamic> json) {
//     url = json['youtube_links'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['youtube_links'] = url;
//     return data;
//   }
// }
