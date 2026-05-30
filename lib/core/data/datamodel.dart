class examdatamodel {
  User? user;
  List<Categories>? categories;
  List<Exams>? exams;

  examdatamodel({this.user, this.categories, this.exams});

  examdatamodel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    if (json['exams'] != null) {
      exams = <Exams>[];
      json['exams'].forEach((v) {
        exams!.add(Exams.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    if (exams != null) {
      data['exams'] = exams!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  String? id;
  String? name;
  String? avatar;
  DailyProgress? dailyProgress;

  User({this.id, this.name, this.avatar, this.dailyProgress});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    avatar = json['avatar'];
    dailyProgress = json['dailyProgress'] != null
        ? DailyProgress.fromJson(json['dailyProgress'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['avatar'] = avatar;
    if (dailyProgress != null) {
      data['dailyProgress'] = dailyProgress!.toJson();
    }
    return data;
  }
}

class DailyProgress {
  int? percentage;
  String? message;
  String? detail;

  DailyProgress({this.percentage, this.message, this.detail});

  DailyProgress.fromJson(Map<String, dynamic> json) {
    percentage = json['percentage'];
    message = json['message'];
    detail = json['detail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['percentage'] = percentage;
    data['message'] = message;
    data['detail'] = detail;
    return data;
  }
}

class Categories {
  String? id;
  String? name;
  String? icon;

  Categories({this.id, this.name, this.icon});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    icon = json['icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['icon'] = icon;
    return data;
  }
}

class Exams {
  String? id;
  String? title;
  String? course;
  String? category;
  String? thumbnail;
  int? duration;
  int? totalQuestions;
  String? dueDate;
  String? level;
  String? levelColor;
  String? status;
  bool? certified;
  int? passingScore;
  int? passingCorrect;
  String? questionType;
  String? instructions;
  String? warning;
  List<Questions>? questions;

  Exams(
      {this.id,
      this.title,
      this.course,
      this.category,
      this.thumbnail,
      this.duration,
      this.totalQuestions,
      this.dueDate,
      this.level,
      this.levelColor,
      this.status,
      this.certified,
      this.passingScore,
      this.passingCorrect,
      this.questionType,
      this.instructions,
      this.warning,
      this.questions});

  Exams.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    course = json['course'];
    category = json['category'];
    thumbnail = json['thumbnail'];
    duration = json['duration'];
    totalQuestions = json['totalQuestions'];
    dueDate = json['dueDate'];
    level = json['level'];
    levelColor = json['levelColor'];
    status = json['status'];
    certified = json['certified'];
    passingScore = json['passingScore'];
    passingCorrect = json['passingCorrect'];
    questionType = json['questionType'];
    instructions = json['instructions'];
    warning = json['warning'];
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['course'] = course;
    data['category'] = category;
    data['thumbnail'] = thumbnail;
    data['duration'] = duration;
    data['totalQuestions'] = totalQuestions;
    data['dueDate'] = dueDate;
    data['level'] = level;
    data['levelColor'] = levelColor;
    data['status'] = status;
    data['certified'] = certified;
    data['passingScore'] = passingScore;
    data['passingCorrect'] = passingCorrect;
    data['questionType'] = questionType;
    data['instructions'] = instructions;
    data['warning'] = warning;
    if (questions != null) {
      data['questions'] = questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  String? id;
  int? questionNumber;
  int? totalQuestions;
  String? text;
  List<Options>? options;
  String? correctAnswer;

  Questions(
      {this.id,
      this.questionNumber,
      this.totalQuestions,
      this.text,
      this.options,
      this.correctAnswer});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    questionNumber = json['questionNumber'];
    totalQuestions = json['totalQuestions'];
    text = json['text'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
    correctAnswer = json['correctAnswer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['questionNumber'] = questionNumber;
    data['totalQuestions'] = totalQuestions;
    data['text'] = text;
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    data['correctAnswer'] = correctAnswer;
    return data;
  }
}

class Options {
  String? id;
  String? text;

  Options({this.id, this.text});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['text'] = text;
    return data;
  }
}