import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../globals.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _showResult = false;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'ما هي المدينة الأردنية الساحلية الوحيدة التي تطل على البحر الأحمر؟',
      'questionEn': 'What is the only coastal Jordanian city overlooking the Red Sea?',
      'answers': ['عمان', 'السلط', 'العقبة', 'إربد'],
      'answersEn': ['Amman', 'Salt', 'Aqaba', 'Irbid'],
      'correctAnswerIndex': 2,
    },
    {
      'question': 'ما هو أطول نهر يمر في الأردن؟',
      'questionEn': 'What is the longest river passing through Jordan?',
      'answers': ['نهر اليرموك', 'نهر الأردن', 'نهر الزرقاء', 'نهر النيل'],
      'answersEn': ['Yarmouk River', 'Jordan River', 'Zarqa River', 'Nile River'],
      'correctAnswerIndex': 1,
    },
    {
      'question': 'أين تقع مدينة جرش الأثرية الشهيرة بأعمدتها الرومانية؟',
      'questionEn': 'Where is the ancient city of Jerash, famous for its Roman columns, located?',
      'answers': ['جنوب الأردن', 'شرق الأردن', 'شمال الأردن', 'غرب الأردن'],
      'answersEn': ['South Jordan', 'East Jordan', 'North Jordan', 'West Jordan'],
      'correctAnswerIndex': 2,
    },
    {
      'question': 'ما هو الاسم القديم لمدينة عمان؟',
      'questionEn': 'What is the ancient name of the city of Amman?',
      'answers': ['فيلادلفيا', 'جدارا', 'بيلا', 'جراسا'],
      'answersEn': ['Philadelphia', 'Gadara', 'Pella', 'Gerasa'],
      'correctAnswerIndex': 0,
    },
    {
      'question': 'أي من هذه المحميات الطبيعية تعتبر الأكبر في الأردن وتشتهر بتنوعها الحيوي والجغرافي؟',
      'questionEn': 'Which of these nature reserves is considered the largest in Jordan and is famous for its biological and geographical diversity?',
      'answers': ['محمية الشومري', 'محمية الموجب', 'محمية غابات عجلون', 'محمية ضانا'],
      'answersEn': ['Shaumari Reserve', 'Mujib Reserve', 'Ajloun Forest Reserve', 'Dana Reserve'],
      'correctAnswerIndex': 3,
    },
  ];


  final AudioPlayer _audioPlayer = AudioPlayer();

  void _answerQuestion(int selectedIndex) async {
    if (_isAnswered) return;

    bool isCorrect = selectedIndex == _questions[_currentQuestionIndex]['correctAnswerIndex'];

    if (isCorrect) {
      await _audioPlayer.play(AssetSource('audio/correct.mp3'));
    } else {
      await _audioPlayer.play(AssetSource('audio/wrong.mp3'));
      // إيقاف الصوت بعد 700 جزء من الثانية حتى لا يتكرر
      Future.delayed(const Duration(milliseconds: 700), () {
        _audioPlayer.stop();
      });
    }

    setState(() {
      _selectedAnswerIndex = selectedIndex;
      _isAnswered = true;
      if (isCorrect) {
        _score++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (_currentQuestionIndex < _questions.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _isAnswered = false;
          _selectedAnswerIndex = null;
        });
      } else {
        setState(() {
          _showResult = true;
        });
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _showResult = false;
      _isAnswered = false;
      _selectedAnswerIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEnglish ? 'Test your knowledge' : 'اختبر معلوماتك',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          backgroundColor: Theme.of(context).colorScheme.primary,
          iconTheme: const IconThemeData(color: Colors.white),
          centerTitle: true,
        ),
        body: _showResult
            ? _buildResultScreen()
            : _buildQuizScreen(),
      ),
    );
  }

  Widget _buildQuizScreen() {
    final currentQuestion = _questions[_currentQuestionIndex];
    final answers = (isEnglish ? currentQuestion['answersEn'] : currentQuestion['answers']) as List<String>;
    final correctAnswerIndex = currentQuestion['correctAnswerIndex'] as int;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isEnglish 
                ? 'Question ${_currentQuestionIndex + 1} of ${_questions.length}' 
                : 'السؤال ${_currentQuestionIndex + 1} من ${_questions.length}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / _questions.length,
            backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 40),
          Text(
            (isEnglish ? currentQuestion['questionEn'] : currentQuestion['question']) as String,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ...List.generate(answers.length, (index) {
            bool isSelected = _selectedAnswerIndex == index;
            bool isCorrect = index == correctAnswerIndex;
            Color buttonColor = Colors.white;
            Color textColor = Colors.black87;

            if (_isAnswered) {
              if (isCorrect) {
                buttonColor = Colors.green;
                textColor = Colors.white;
              } else if (isSelected) {
                buttonColor = Colors.red;
                textColor = Colors.white;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ElevatedButton(
                onPressed: () => _answerQuestion(index),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: textColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(
                      color: _isAnswered && (isCorrect || isSelected)
                          ? Colors.transparent
                          : Colors.grey.shade300,
                    ),
                  ),
                  elevation: 2,
                ),
                child: Text(
                  answers[index],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    String getFeedback() {
      if (_score == 5) return isEnglish ? 'Excellent! Your knowledge is great 🌟' : 'ممتاز! معلوماتك رائعة 🌟';
      if (_score >= 3) return isEnglish ? 'Very good! You have good knowledge of Jordan\'s landmarks 👍' : 'جيد جداً! لديك معرفة جيدة بمعالم الأردن 👍';
      return isEnglish ? 'Try again to learn more about Jordan\'s landmarks 🤔' : 'حاول مرة أخرى لتتعرف أكثر على معالم الأردن 🤔';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _score >= 3 ? Icons.emoji_events : Icons.sentiment_dissatisfied,
              size: 100,
              color: _score >= 3 ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 30),
            Text(
              isEnglish ? 'Quiz Evaluation' : 'تقييم الكويز',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 20),
            Text(
              isEnglish ? 'You got $_score out of ${_questions.length}' : 'حصلت على $_score من ${_questions.length}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              getFeedback(),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.black54),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _restartQuiz,
              icon: const Icon(Icons.refresh),
              label: Text(isEnglish ? 'Restart Quiz' : 'إعادة الكويز'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.home),
              label: Text(isEnglish ? 'Return to Home' : 'العودة للرئيسية'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Theme.of(context).colorScheme.primary,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: BorderSide(color: Theme.of(context).colorScheme.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
