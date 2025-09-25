// 물품과 가격 목록
 Map<String, int> cost = {
    '티셔츠': 10000, 
    '바지': 8000, 
    '모자': 4000
  };

void Task2(List<String> cart) {
  
  int totalPrice = 0;
// 리스트의 물품을 목록과 비교해 가격 합산, 목록에 없는 물품이 들어온 경우 계산 중단
  for (int i = 0; i < cart.length; i++) { 
    if (cost.containsKey(cart[i]) == false) {
      cost[cart[i]] = 0; // 목록에 없는 물품을 자동으로 추가
      print(cost.containsKey(cart[i])); // 추가된 물품확인
      print(cart[i] + '의 가격을 등록해 주세요.');
      return;
    } else {
      totalPrice += cost[cart[i]]?? 0 ; 
    } 
  }
  
  print('장바구니에 $totalPrice 어치를 담으셨네요!');
  
  //계산된 총액에 따른 할인율 산출
  int discount = 0;

  if (totalPrice >= 20000) {
    discount = totalPrice ~/ 10;
    print('할인 금액 : $discount 원');
  }

  // 할인율을 적용한 가격 출력
  print('최종 결제 금액은 ${totalPrice - discount}원입니다!');
}
