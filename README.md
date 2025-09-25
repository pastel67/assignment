**과제 소개

assignment에 main 함수를 넣고 
필수 과제 1번과 2번은 값을 바꿔도 함수에 맞게 출력 할 수 있도록 했고
도전 과제는 함수 내에서 변수를 랜덤으로 생성하므로 
변수값을 입력하지 않았습니다. 




task1 에는 1번 과제 코드를 작성했습니다. 

if - else if - else 를 이용해서
받은 점수에 따라 등급을 매기고 점수와 등급을 출력해 보여주는 코드를 만들었습니다.



task2 에는 2번 과제 코드를 작성했습니다. 

물품에 따른 가격을 Map에 입력해 물품을 호출하면 가격 값이 나올 수 있게 만들었고
for와 if를 이용해서 입력된 List<String> cart의 요소를 맵의 목록과 비교해서
List<String> cart의 요소에 맞는 가격을 Map<String, int> cost에서 찾아와서 
int totalPrice에 더하도록 했습니다.
그리고 int totalPrice을 기반으로 if를 이용해 총액이 20000을 넘으면
int discount 에 할인금액을 넣어주고 출력했고
최종 결제 금액은 totalPrice - discount로 계산해 출력 되도록 했습니다.



challengeTask 에는 도전 과제 코드를 작성 했습니다.

while문으로 List<int> rotto 의 length가 5가 될 때까지 
Random().nextInt(45)를 반복 시켜 1 ~ 45 사이의 숫자를 6개 뽑을 수 있게 했고
Random().nextInt()는 0부터 nextInt()에 지정한 숫자를 뽑는 것이기 때문에
0이 나올 수 있어서 1부터 45까지의 숫자를 담을 수 있게
Random().nextInt(45) 뒤에 +1 을 해 줬습니다.

그 다음 Random().nextInt(45) +1 을 사용해 나온 값을 int random에 저장하고 
int random이 List<int> rotto에 들어가 있는지 여부를 if문을 이용해 검사해서
이미 포함된 숫자면 반복문을 다시 돌게 하고, 포함되지 않았다면 List<int> rotto에 포함되도록 했습니다.

그리고 for와 if를 이용해 List<int> winNumber에 있는 당첨 번호와 
List<int> rotto의 번호를 비교해서 일치하면 int metch가 1씩 증가시켜
일치한 번호의 수를 카운팅 했고, 일치한 숫자는 List<int> metchedNumber에 
따로 저장해서 일치하는 번호를 표시해줄 수 있게 만들었습니다.

마지막으로 switch문으로 int metch에 카운팅해서 넣은 일치한 숫자 수를 기반으로한 
등급을 매길 수 있는 조건문을 만들고, 해당 등급을 String win에 저장해서
출력하게 한 뒤 rotto.clear()로 발급 받았던 번호를 초기화 했습니다. 




**트러블 슈팅

과제 2번을 작성했봤는데 맵을 이용하면 좋을 것 같아 사용해 봤는데

Map<String , int > cost = {
  '티셔츠': 10000, 
  '바지': 8000, 
  '모자': 4000
};

List<String> cart = ['티셔츠', '바지', '모자', '티셔츠', '바지'];


void main() {
  int price = 0;
  
  for(int i =0;i<cart.length;i++){
    price += cost[cart[i]];
  }
  print('장바구니에 $price 어치를 담으셨네요!');
}

쇼핑한 물품 총 금액을 구하는 코드를 작성하는 과정에서 물품에 따른 가격을 맵으로 작성했더니
cart에서 null이 들어올 수도 있는 상황이 생겨 for문이 동작하지 않았다.

  for(int i =0;i<cart.length;i++){
    price += cost[cart[i]]! ;
  }

그래서 price += cost[cart[i]] 뒤에! 를 붙여 널이 안들어 오는 것으로 만들었는데
실제로는 진짜 들어 올지 않들어 올지 알 수 없는 문제가 발생했다.

그래서 이런 현상이 처음부터 맵에 없는 물품이 들어 올 수 있는 상황에서 온다는 것을 인지하고
cart로 입력된 물품이 맵에 일치하는지 아닌지 확인하고
일치한다면 코드를 계속 진행하고 
일치하지 않는다면 알림메세지를 출력하고 코드를 중단하는 방법으로 해결했습니다.  

 for (int i = 0; i < cart.length; i++) { 
    if (cost.containsKey(cart[i]) == false) {
      print(cart[i] + '의 가격을 등록해 주세요.');
      return;
    } else {
      totalPrice += cost[cart[i]]! ; 
    } 
 }

 그래서 이제 cart에 맵에 없는 물품이 담긴다면 작업이 루프에 빠지지않고
 코드를 중단해 맵에 없는 물품을 뺀다거나 가격을 넣어 줄 수 있는 상태로 만들어 주도록 할 수 있었습니다. 
