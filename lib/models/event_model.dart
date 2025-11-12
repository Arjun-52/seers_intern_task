class Event {
  final String title;
  final String location;
  final String date;
  final int price;
  final String image;

  Event({
    required this.title,
    required this.location,
    required this.date,
    required this.price,
    required this.image,
  });

  static List<Event> sampleData = [
    Event(
      title: "Casa Bacardi on Tour",
      location: "Lucknow",
      date: "Sun, 21 Sept, 5:00 PM",
      price: 699,
      image: "assets/event1.png",
    ),
    Event(
      title: "Nephong Band Live",
      location: "Delhi",
      date: "Sat, 18 Sept, 7:00 PM",
      price: 499,
      image: "assets/event2.png",
    ),
  ];
}
