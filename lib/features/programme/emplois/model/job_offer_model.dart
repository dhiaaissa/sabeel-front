class JobOffer {
  final String id;
  final String? title;
  final String description;
  final String? date;
  final String? place;
  final String source;
  final String? nbPosts;
  final String? contact;
  final String? postDate;
  final String? sendResumeLink;

  JobOffer({
    required this.id,
    this.title,
    required this.description,
    this.date,
    this.place,
    required this.source,
    this.nbPosts,
    this.contact,
    this.postDate,
    this.sendResumeLink,
  });

  factory JobOffer.fromJson(Map<String, dynamic> json) {
    return JobOffer(
      id: json['id'] as String,
      title: json['title'] as String?,
      description: json['description'] as String,
      date: json['date'] as String?,
      place: json['place'] as String?,
      source: json['source'] as String,
      nbPosts: json['nb_posts'] as String?,
      contact: json['contact'] as String?,
      postDate: json['post_date'] as String?,
      sendResumeLink: json['send_resume_link'] as String?,
    );
  }
}
