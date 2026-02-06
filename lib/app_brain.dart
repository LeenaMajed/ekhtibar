import 'questions.dart';
class AppBrain{

 int _questionNumber = 0;

  final List<Question> _questionBank = [
    Question("عدد الكواكب بالمجموعة الشمسية هو ثمانية كواكب", "images/image-1.jpg", true),
    Question("القطط هي حيوانات لاحمة", "images/image-2.jpg", true),
    Question("الصين موجودة في القارة الإفريقية", "images/image-3.jpg", false),
    Question("الأرض مسطحة و ليست كروية", "images/image-4.jpg", false),
    Question("يستطيع الإنسان البقاء على قيد الحياة بدون أكل اللحوم ", "images/image-5.jpg", true),
    Question("الشمس تدور حول الأرض و الأرض تدور حول القمر", "images/image-6.jpg", false),
    Question("الحيوانات لا تشعر بالألم", "images/image-7.jpg", false),
  ];

void nextQuestion(){
  if(_questionNumber < _questionBank.length -1){
    _questionNumber++;
  }
}

String getQuestionText(){
  return _questionBank[_questionNumber].questionText;
}
String getQuestionImage(){
  return _questionBank[_questionNumber].questionImage;

}
bool getQuestionAnswer(){
  return _questionBank[_questionNumber].questionAnswer;
}
bool isFinished(){
  if(_questionNumber >= _questionBank.length -1){
    return true;
  }else{
    return false;
  }
}
void reset(){
  _questionNumber=0;  
}
}




/*String getQuestionImage(int questionNumber){
  return _questionBank[questionNumber].questionImage;
}
*/