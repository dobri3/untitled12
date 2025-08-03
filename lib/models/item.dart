class Item{
  final String itemImagePath;
  final int itemDate;
  final String itemMonth;
  final String itemTime;
  final String itemDescription;
  final String itemTitle;

  Item({required this.itemImagePath, required this.itemDate, required this.itemMonth, required this.itemTime, required this.itemDescription, required this.itemTitle});

  

}

List<Item> items =[
  Item(itemTitle: 'Чай зеленый', itemDescription:'adasda asdfasdfas sdfasdfasdfasdfasd asd asdfsdfsdf dkhjhj hjhdjf hj hjhjshfjshdfjhs hjdhsfjhdjfh  hjhjhfjshdjfhjashdjfghjdg ghdgfhgd cghgdfhg gdfhg gdhfghdgfjsh gdf gdhfghj gdf gdhfgsjh', itemImagePath: 'assets/images/чай зеленый.jpg', itemDate: 21, itemMonth: 'JAN', itemTime: '21:20'),
  Item(itemTitle: 'Чай красный', itemDescription:'adasda asdfasdfas sdfasdfasdfasdfasd asd asdfsdfsdf dkhjhj hjhdjf hj hjhjshfjshdfjhs hjdhsfjhdjfh  hjhjhfjshdjfhjashdjfghjdg ghdgfhgd cghgdfhg gdfhg gdhfghdgfjsh gdf gdhfghj gdf gdhfgsjh', itemImagePath: 'assets/images/чай красный.jpeg', itemDate: 25, itemMonth: 'JAN', itemTime: '15:45'),
  Item(itemTitle: 'Чай синий', itemDescription:'adasda asdfasdfas sdfasdfasdfasdfasd asd asdfsdfsdf dkhjhj hjhdjf hj hjhjshfjshdfjhs hjdhsfjhdjfh  hjhjhfjshdjfhjashdjfghjdg ghdgfhgd cghgdfhg gdfhg gdhfghdgfjsh gdf gdhfghj gdf gdhfgsjh', itemImagePath: 'assets/images/чай синий.jpg', itemDate: 15, itemMonth: 'JAN', itemTime: "16:00"),
  Item(itemTitle: 'Чай черный', itemDescription:'adasda asdfasdfas sdfasdfasdfasdfasd asd asdfsdfsdf dkhjhj hjhdjf hj hjhjshfjshdfjhs hjdhsfjhdjfh  hjhjhfjshdjfhjashdjfghjdg ghdgfhgd cghgdfhg gdfhg gdhfghdgfjsh gdf gdhfghj gdf gdhfgsjh', itemImagePath: 'assets/images/чай черный.jpg', itemDate: 18, itemMonth: "JAN", itemTime: "19:20"),
];