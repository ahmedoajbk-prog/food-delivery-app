import '../models/food_item.dart';

final List<String> categories = [
  'الكل',
  'برغر',
  'بيتزا',
  'سushi',
  'سلطات',
  'مشروبات',
];

final List<FoodItem> sampleFoods = [
  FoodItem(
    id: '1',
    name: 'برغر كلاسيك',
    description: 'برغر لحم بقري طازج مع جبن شيدر وخس وطماطم',
    price: 35.0,
    imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
    category: 'برغر',
  ),
  FoodItem(
    id: '2',
    name: 'بيتزا مارغريتا',
    description: 'بيتزا إيطالية بصلصة الطماطم والجبن الموزاريلا والريحان',
    price: 55.0,
    imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400',
    category: 'بيتزا',
  ),
  FoodItem(
    id: '3',
    name: 'سوشي رول',
    description: 'رول سوشي بالسلمون والأفوكادو',
    price: 65.0,
    imageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400',
    category: 'سushi',
  ),
  FoodItem(
    id: '4',
    name: 'سلطة سيزر',
    description: 'خس روماني مع صلصة سيزر وقطع الخبز المحمص',
    price: 28.0,
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
    category: 'سلطات',
  ),
  FoodItem(
    id: '5',
    name: 'برغر دجاج',
    description: 'برغر دجاج مقرمش مع صوص خاص',
    price: 30.0,
    imageUrl: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=400',
    category: 'برغر',
  ),
  FoodItem(
    id: '6',
    name: 'عصير برتقال',
    description: 'عصير برتقال طازج 100%',
    price: 15.0,
    imageUrl: 'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=400',
    category: 'مشروبات',
  ),
];
