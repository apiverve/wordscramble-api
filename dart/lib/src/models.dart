/// Response models for the Word Scramble Generator API.

/// API Response wrapper.
class WordscrambleResponse {
  final String status;
  final dynamic error;
  final WordscrambleData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordscrambleResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordscrambleResponse.fromJson(Map<String, dynamic> json) => WordscrambleResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordscrambleData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Word Scramble Generator API.

class WordscrambleData {
  List<WordscrambleDataPuzzlesItem>? puzzles;
  num? count;
  String? difficulty;
  String? html;
  WordscrambleDataImage? image;

  WordscrambleData({
    this.puzzles,
    this.count,
    this.difficulty,
    this.html,
    this.image,
  });

  factory WordscrambleData.fromJson(Map<String, dynamic> json) => WordscrambleData(
      puzzles: (json['puzzles'] as List?)?.map((e) => WordscrambleDataPuzzlesItem.fromJson(e)).toList(),
      count: json['count'],
      difficulty: json['difficulty'],
      html: json['html'],
      image: json['image'] != null ? WordscrambleDataImage.fromJson(json['image']) : null,
    );
}

class WordscrambleDataPuzzlesItem {
  String? scrambled;
  String? answer;
  num? letterCount;

  WordscrambleDataPuzzlesItem({
    this.scrambled,
    this.answer,
    this.letterCount,
  });

  factory WordscrambleDataPuzzlesItem.fromJson(Map<String, dynamic> json) => WordscrambleDataPuzzlesItem(
      scrambled: json['scrambled'],
      answer: json['answer'],
      letterCount: json['letterCount'],
    );
}

class WordscrambleDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  WordscrambleDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory WordscrambleDataImage.fromJson(Map<String, dynamic> json) => WordscrambleDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class WordscrambleRequest {
  String? difficulty;
  int? count;
  bool? image;

  WordscrambleRequest({
    this.difficulty,
    this.count,
    this.image,
  });

  Map<String, dynamic> toJson() => {
      if (difficulty != null) 'difficulty': difficulty,
      if (count != null) 'count': count,
      if (image != null) 'image': image,
    };
}
