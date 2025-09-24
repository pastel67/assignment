
import 'dart:math';

void challengeTask() {

  
  List<int> rotto = [];
  
  int random = 0;
  
  //로또 번호 6개 발급
  while (rotto.length < 6) {
    random = Random().nextInt(45) + 1; 

    //중복 숫자가 나올 때 스킵하는 if문
    if (rotto.contains(random) == true) {
    } else {
      rotto.add(random);
    }
    
  }
  print('발급한 로또 번호 : $rotto');

  //발급 받은 숫자와 당첨 숫자 비교
  List<int> winNumber = [9, 19, 29, 35, 37, 38];
  
  int metch = 0;

  List<int> metchedNumber = [];
  
  for (int i = 0; i < 6; i++) {
    if(winNumber.contains(rotto[i]) == true){
      metchedNumber.add(rotto[i]);
      metch += 1;
    } 
  }
  // 나만의 기능 => 발급받은 로또번호와 당첨번호가 일치하는 것이 있으면 출력해주기
  if(metchedNumber.length > 0){
    print('맞춘 번호 : $metchedNumber');
  }

  //등수 매기기 및 당첨여부
  String win = '';

  switch (metch){
    case >= 5 :
      win = '1등';
      break;
    case 4 :
      win = '2등';
      break;
    case 3 :
      win = '3등';
      break;
    default :
      win = '당첨 실패!';
      break;
  }
  print('당첨 여부 : $win');

  //번호 초기화
  rotto.clear();
  print('현재 발급한 로또 번호 : $rotto');
}
