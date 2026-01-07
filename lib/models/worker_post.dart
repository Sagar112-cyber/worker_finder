class WorkerPost {
  final String postId;
  final String workerId;
  final String workTitle;
  final String description;
  final String experience;
  final String phone;
  final String location;
  final String imageUrl;
  final DateTime createdAt;

  WorkerPost({
    required this.postId,
    required this.workerId,
    required this.workTitle,
    required this.description,
    required this.experience,
    required this.phone,
    required this.location,
    required this.imageUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'postId': postId,
      'workerId': workerId,
      'workTitle': workTitle,
      'description': description,
      'experience': experience,
      'phone': phone,
      'location': location,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory WorkerPost.fromMap(Map<String, dynamic> map) {
    return WorkerPost(
      postId: map['postId'],
      workerId: map['workerId'],
      workTitle: map['workTitle'],
      description: map['description'],
      experience: map['experience'],
      phone: map['phone'],
      location: map['location'],
      imageUrl: map['imageUrl'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
