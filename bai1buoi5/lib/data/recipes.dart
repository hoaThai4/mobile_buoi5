import '../models/recipe.dart';

const demoRecipes = <Recipe>[
  Recipe(
    title: 'Phở bò Hà Nội',
    imageUrl: 'assets/images/pho.png',
    shortDescription: 'Nước dùng thơm, bánh phở mềm, thịt bò tái chín.',
    servings: 2,
    duration: '2 giờ',
    difficulty: 'Trung bình',
    ingredients: [
      '1kg xương bò',
      '400g thịt bò',
      '500g bánh phở',
      'Hành, gừng, quế, hồi, thảo quả',
      'Nước mắm, muối, đường phèn'
    ],
    steps: [
      'Nướng gừng hành, rang quế hồi cho thơm.',
      'Hầm xương 2–3h, cho gia vị vào nồi.',
      'Chần bánh phở, thái thịt bò mỏng.',
      'Chan nước dùng nóng, nêm nếm vừa ăn.'
    ],
  ),
  Recipe(
    title: 'Bánh mì thịt nướng',
    imageUrl: 'assets/images/banhmi.png',
    shortDescription: 'Ổ bánh mì giòn với thịt nướng & đồ chua.',
    servings: 1,
    duration: '25 phút',
    difficulty: 'Dễ',
    ingredients: [
      '3 ổ bánh mì',
      '300g thịt heo',
      'Dưa leo, đồ chua, rau thơm',
      'Nước mắm, tỏi, sả, đường'
    ],
    steps: [
      'Ướp thịt với tỏi sả, nướng chín vàng.',
      'Rạch bánh mì, cho nhân vào.',
      'Rưới nước mắm pha, dùng nóng.'
    ],
  ),
  Recipe(
    title: 'Gỏi cuốn tôm thịt',
    imageUrl: 'assets/images/goicuon.png',
    shortDescription: 'Thanh mát, chấm mắm nêm hoặc tương hột.',
    servings: 4,
    duration: '20 phút',
    difficulty: 'Dễ',
    ingredients: [
      'Bánh tráng, bún tươi',
      '200g tôm, 200g thịt ba rọi',
      'Rau sống, hẹ',
      'Tương đậu, đậu phộng, mắm nêm'
    ],
    steps: [
      'Luộc tôm thịt, thái mỏng.',
      'Cuốn cùng bún và rau.',
      'Pha nước chấm, thưởng thức.'
    ],
  ),
  Recipe(
    title: 'Cơm tấm sườn nướng',
    imageUrl: 'assets/images/comtam.png',
    shortDescription: 'Cơm tấm giòn, sườn nướng vàng ươm, trứng mắt cá.',
    servings: 1,
    duration: '35 phút',
    difficulty: 'Trung bình',
    ingredients: [
      '200g cơm tấm',
      '150g sườn lợn',
      'Trứng gà',
      'Nước mắm, tỏi, sả',
      'Rau sống, dưa leo, cà chua'
    ],
    steps: [
      'Ướp sườn với tỏi sả nước mắm.',
      'Nướng sườn đến khi chín vàng.',
      'Rán trứng mắt cá.',
      'Dọn cơm tấm, xếp sườn, trứng lên trên.'
    ],
  ),
  Recipe(
    title: 'Bún chả Hà Nội',
    imageUrl: 'assets/images/buncha.png',
    shortDescription: 'Bún mềm, thịt nướng thơm, nước chấm đậm đà.',
    servings: 2,
    duration: '30 phút',
    difficulty: 'Trung bình',
    ingredients: [
      '300g thịt heo',
      '200g bún tươi',
      'Giá đỗ, rau thơm',
      'Nước mắm, đường, chanh, tỏi'
    ],
    steps: [
      'Ướp thịt với tỏi, sả, nước mắm.',
      'Nướng thịt trên than hoa.',
      'Pha nước chấm từ nước mắm, đường, chanh.',
      'Dựng bún, xếp thịt, rau, rưới nước chấm.'
    ],
  ),
  Recipe(
    title: 'Chả cá Hà Nội',
    imageUrl: 'assets/images/chaca.png',
    shortDescription: 'Cá nướng vàng, ăn kèm nước mắm dấm, bún, rau cung.',
    servings: 4,
    duration: '45 phút',
    difficulty: 'Khó',
    ingredients: [
      '500g cá (loại thịt trắng)',
      'Nghệ, hành, sả',
      'Nước mắm, dấm, đường',
      'Rau cung, thơm, bún'
    ],
    steps: [
      'Ướp cá với nghệ, hành, sả.',
      'Nướng cá đến khi chín vàng.',
      'Pha nước mắm dấm.',
      'Dọn bún, xếp cá, rau cung, rưới nước.'
    ],
  ),
  Recipe(
    title: 'Canh chua cá',
    imageUrl: 'assets/images/canhchua.png',
    shortDescription: 'Nước canh chuẩn vị chua cay, thịt cá tan.',
    servings: 4,
    duration: '25 phút',
    difficulty: 'Dễ',
    ingredients: [
      '300g cá (cá tra, cá basa)',
      '150g chuối tây',
      'Dưa chuối, cà chua, hành',
      'Nước mắm, ớt, tỏi'
    ],
    steps: [
      'Đun sôi nước nùi đậu.',
      'Cho cá vào, thêm gia vị.',
      'Nấu 10-15 phút.',
      'Thêm rau, nêm nếm vừa ăn.'
    ],
  ),
  Recipe(
    title: 'Mì xào Hoa quỳ',
    imageUrl: 'assets/images/mixao.png',
    shortDescription: 'Mì giòn, ngon vị Hoa, ăn kèm trứng chiên.',
    servings: 2,
    duration: '20 phút',
    difficulty: 'Dễ',
    ingredients: [
      '300g mì chiên',
      '200g thịt heo (hoặc tôm)',
      'Trứng gà, hành, tỏi',
      'Sô-i, nước mắm, dầu ăn'
    ],
    steps: [
      'Chiên mì vàng, đặt sang.',
      'Xào thịt với hành tỏi.',
      'Trút nước sốt vào, tráng mì.',
      'Xào nhanh, thêm trứng, dọn ra.'
    ],
  ),
  Recipe(
    title: 'Cơm chiên dương châu',
    imageUrl: 'assets/images/comchien.png',
    shortDescription: 'Cơm chiên lạ miệng, ăn kèm tôm, trứng, rau các loại.',
    servings: 2,
    duration: '15 phút',
    difficulty: 'Dễ',
    ingredients: [
      '2 chén cơm nguội',
      '100g tôm',
      '1 trứng',
      'Hành, tỏi, đậu hòa, cà rốt',
      'Nước mắm, dầu ăn'
    ],
    steps: [
      'Nóng chảo dầu, xào tôm chín.',
      'Thêm cơm, khuấy nhanh.',
      'Đổ trứng, rau các loại.',
      'Nêm nếm với nước mắm, dọn ra.'
    ],
  ),
  Recipe(
    title: 'Nem rán',
    imageUrl: 'assets/images/nemran.png',
    shortDescription: 'Lạp xưởng, tôm, mộc nhĩ, cuốn bánh tráng, rán giòn.',
    servings: 4,
    duration: '30 phút',
    difficulty: 'Trung bình',
    ingredients: [
      '100g lạp xưởng',
      '100g tôm',
      '50g mộc nhĩ',
      '20 cái bánh tráng',
      'Nước mắm chua ngọt'
    ],
    steps: [
      'Băm nhuyễn lạp xưởng, tôm, mộc nhĩ.',
      'Trộn gia vị, cuốn bánh tráng.',
      'Rán vàng giòn trong dầu nóng.',
      'Ăn kèm nước mắm chua ngọt.'
    ],
  ),
];

