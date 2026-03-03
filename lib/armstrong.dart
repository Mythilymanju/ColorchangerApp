void main(){
  int number=153;
  int OriginalNumber=number;
  int result=0;
  while(number>0){
    int digit=number%10;
    result=digit*digit*digit;
    number~/=10;

  }
  if(result==OriginalNumber){
    print("$OriginalNumber is an armstrong number");
  }else{
    print("$OriginalNumber is not an armstrong number");
  }
}