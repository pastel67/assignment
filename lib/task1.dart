void Task1(int score){

  String grade = '';
  
  //점수에 따른 등급 책정
  if(90 <= score && score <=100){
    grade='A등급';
  }else if(80 <= score && score <= 89){
    grade='B등급';
  }else if(71 <= score && score < 80){
    grade='C등급';
  }else{
    grade='F등급';
  }
  
  print('이 학생의 점수는 $score 이며, 등급은 $grade 입니다! ');
}