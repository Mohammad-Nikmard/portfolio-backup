final class Sample {
  final String name;
  final String description;
  final String imagePath;
  final String startingDate;
  final String endingDate;
  final List<String> strengthPoints;

  Sample(
    this.name,
    this.description,
    this.imagePath,
    this.startingDate,
    this.endingDate,
    this.strengthPoints,
  ) {
    if (strengthPoints.length >= 3) {
      strengthPoints.length = 3;
    }
  }
}
