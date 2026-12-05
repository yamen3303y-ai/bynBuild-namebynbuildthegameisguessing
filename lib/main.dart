import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const GuessItApp());

class GuessItApp extends StatelessWidget {
  const GuessItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خمّنها',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF536DFE)),
        scaffoldBackgroundColor: const Color(0xFFF5F7FC),
        fontFamily: null,
      ),
      home: const Directionality(textDirection: TextDirection.rtl, child: GamePage()),
    );
  }
}

class Entry {
  final String name;
  final String category;
  final Map<String, bool> traits;
  const Entry(this.name, this.category, this.traits);
}

const categories = <String>[
  'أي شيء', 'حيوانات', 'أشياء وأدوات', 'لاعبون ورياضيون',
  'يوتيوبرز', 'مشاهير', 'سيارات ومركبات', 'أطعمة ومشروبات',
  'بلدان ومدن', 'ألعاب وشخصيات كرتونية', 'أفلام ومسلسلات',
  'مهن ووظائف', 'طبيعة ونباتات', 'أجهزة إلكترونية',
];

const entries = <Entry>[
  Entry('أسد', 'حيوانات', {'حيوان':true,'يعيش في البرية':true,'يطير':false,'يعيش في الماء':false,'أليف غالباً':false,'كبير الحجم':true}),
  Entry('قطة', 'حيوانات', {'حيوان':true,'يعيش في البرية':false,'يطير':false,'يعيش في الماء':false,'أليف غالباً':true,'كبير الحجم':false}),
  Entry('كلب', 'حيوانات', {'حيوان':true,'يعيش في البرية':false,'يطير':false,'يعيش في الماء':false,'أليف غالباً':true,'كبير الحجم':false}),
  Entry('دلفين', 'حيوانات', {'حيوان':true,'يعيش في البرية':true,'يطير':false,'يعيش في الماء':true,'أليف غالباً':false,'كبير الحجم':true}),
  Entry('نسر', 'حيوانات', {'حيوان':true,'يعيش في البرية':true,'يطير':true,'يعيش في الماء':false,'أليف غالباً':false,'كبير الحجم':true}),
  Entry('فيل', 'حيوانات', {'حيوان':true,'يعيش في البرية':true,'يطير':false,'يعيش في الماء':false,'أليف غالباً':false,'كبير الحجم':true}),
  Entry('كرة قدم', 'أشياء وأدوات', {'حيوان':false,'يستخدم للعب':true,'يعمل بالكهرباء':false,'يوجد في البيت':true,'يمكن حمله':true,'له عجلات':false}),
  Entry('هاتف', 'أشياء وأدوات', {'حيوان':false,'يستخدم للعب':false,'يعمل بالكهرباء':true,'يوجد في البيت':true,'يمكن حمله':true,'له عجلات':false}),
  Entry('كرسي', 'أشياء وأدوات', {'حيوان':false,'يستخدم للعب':false,'يعمل بالكهرباء':false,'يوجد في البيت':true,'يمكن حمله':true,'له عجلات':false}),
  Entry('دراجة', 'أشياء وأدوات', {'حيوان':false,'يستخدم للعب':true,'يعمل بالكهرباء':false,'يوجد في البيت':false,'يمكن حمله':false,'له عجلات':true}),
  Entry('ميسي', 'لاعبون ورياضيون', {'شخص':true,'لاعب كرة قدم':true,'يلعب في أوروبا':false,'من الأرجنتين':true,'مهاجم':true}),
  Entry('كريستيانو رونالدو', 'لاعبون ورياضيون', {'شخص':true,'لاعب كرة قدم':true,'يلعب في أوروبا':false,'من البرتغال':true,'مهاجم':true}),
  Entry('نيمار', 'لاعبون ورياضيون', {'شخص':true,'لاعب كرة قدم':true,'يلعب في أوروبا':false,'من البرازيل':true,'مهاجم':true}),
  Entry('مبابي', 'لاعبون ورياضيون', {'شخص':true,'لاعب كرة قدم':true,'يلعب في أوروبا':true,'من فرنسا':true,'مهاجم':true}),
  Entry('محمد صلاح', 'لاعبون ورياضيون', {'شخص':true,'لاعب كرة قدم':true,'يلعب في أوروبا':true,'من مصر':true,'مهاجم':true}),
  Entry('بندريتا', 'يوتيوبرز', {'شخص':true,'صانع محتوى':true,'محتواه ألعاب':true,'عربي':true}),
  Entry('أبو فلة', 'يوتيوبرز', {'شخص':true,'صانع محتوى':true,'محتواه ألعاب':true,'عربي':true}),
  Entry('مستر بيست', 'يوتيوبرز', {'شخص':true,'صانع محتوى':true,'محتواه ألعاب':false,'عربي':false}),
  Entry('سيارة كهربائية', 'سيارات ومركبات', {'مركبة':true,'تعمل بالكهرباء':true,'لها أربع عجلات':true,'تطير':false}),
  Entry('دراجة نارية', 'سيارات ومركبات', {'مركبة':true,'تعمل بالكهرباء':false,'لها أربع عجلات':false,'تطير':false}),
  Entry('بيتزا', 'أطعمة ومشروبات', {'طعام':true,'حلو':false,'يؤكل ساخناً غالباً':true}),
  Entry('شوكولاتة', 'أطعمة ومشروبات', {'طعام':true,'حلو':true,'يؤكل ساخناً غالباً':false}),
  Entry('مصر', 'بلدان ومدن', {'بلد':true,'في آسيا':false,'في أوروبا':false,'في أفريقيا':true}),
  Entry('اليابان', 'بلدان ومدن', {'بلد':true,'في آسيا':true,'في أوروبا':false,'في أفريقيا':false}),
  Entry('ماينكرافت', 'ألعاب وشخصيات كرتونية', {'لعبة':true,'شخصية كرتونية':false,'تُلعب على الهاتف':true}),
  Entry('سبونج بوب', 'ألعاب وشخصيات كرتونية', {'لعبة':false,'شخصية كرتونية':true,'تُلعب على الهاتف':false}),
  Entry('طبيب', 'مهن ووظائف', {'مهنة':true,'يعمل في مستشفى':true,'يستخدم الحاسوب دائماً':false}),
  Entry('شجرة', 'طبيعة ونباتات', {'نبات':true,'يتحرك':false,'ينمو في الأرض':true}),
  Entry('حاسوب', 'أجهزة إلكترونية', {'جهاز إلكتروني':true,'يعمل بالكهرباء':true,'يمكن حمله':true}),
];

class GamePage extends StatefulWidget {
  const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final _secretController = TextEditingController();
  final _questionController = TextEditingController();
  final _guessController = TextEditingController();
  final _random = Random();
  String _category = 'أي شيء';
  String _difficulty = 'متوسط';
  Entry? _aiSecret;
  List<Entry> _candidates = [];
  final List<String> _history = [];
  String? _currentQuestion;
  bool _aiTurn = true;
  bool _finished = false;
  String? _result;
  int _userQuestions = 0;
  int _aiQuestions = 0;
  int _round = 1;

  List<Entry> get _pool => entries.where((e) => _category == 'أي شيء' || e.category == _category).toList();

  @override
  void dispose() {
    _secretController.dispose();
    _questionController.dispose();
    _guessController.dispose();
    super.dispose();
  }

  void _startRound() {
    final pool = _pool;
    if (pool.isEmpty) return;
    setState(() {
      _aiSecret = pool[_random.nextInt(pool.length)];
      _candidates = List<Entry>.from(pool);
      _history.clear();
      _currentQuestion = _makeAiQuestion();
      _aiTurn = true;
      _finished = false;
      _result = null;
      _userQuestions = 0;
      _aiQuestions = 0;
      _secretController.clear();
      _questionController.clear();
      _guessController.clear();
    });
  }

  String _makeAiQuestion() {
    if (_candidates.length <= 1) {
      return _candidates.isEmpty ? 'هل يمكنك إعطائي تلميحاً؟' : 'هل الشيء الذي اخترته هو ${_candidates.first.name}؟';
    }
    final traitCounts = <String, int>{};
    for (final e in _candidates) {
      for (final t in e.traits.keys) {
        traitCounts[t] = (traitCounts[t] ?? 0) + (e.traits[t]! ? 1 : 0);
      }
    }
    final traits = traitCounts.entries.where((x) => x.value > 0 && x.value < _candidates.length).toList()
      ..sort((a,b) => (a.value - _candidates.length / 2).abs().compareTo((b.value - _candidates.length / 2).abs()));
    if (traits.isEmpty) return 'هل هو مشهور أو معروف؟';
    return 'هل ${traits.first.key}؟';
  }

  void _answerAiQuestion(String answer) {
    if (_finished || !_aiTurn || _aiSecret == null) return;
    final q = _currentQuestion ?? '';
    final trait = q.replaceFirst('هل ', '').replaceAll('؟', '').trim();
    setState(() {
      _history.add('الذكاء الاصطناعي: $q\\nأنت: $answer');
      if (answer == 'نعم' || answer == 'لا') {
        final wanted = answer == 'نعم';
        _candidates = _candidates.where((e) => e.traits[trait] == wanted).toList();
      }
      _aiQuestions++;
      if (_candidates.length == 1 && _aiQuestions >= 2) {
        _currentQuestion = 'هل الشيء الذي اخترته هو ${_candidates.first.name}؟';
      } else {
        _currentQuestion = _makeAiQuestion();
      }
      _aiTurn = false;
    });
  }

  bool _answerForQuestion(String question) {
    final target = _aiSecret!;
    final q = question.toLowerCase();
    for (final trait in target.traits.keys) {
      if (q.contains(trait.toLowerCase())) return target.traits[trait]!;
    }
    if (q.contains('حيوان')) return target.category == 'حيوانات';
    if (q.contains('شخص') || q.contains('إنسان')) return target.traits['شخص'] ?? false;
    if (q.contains('كرة قدم') || q.contains('لاعب')) return target.traits['لاعب كرة قدم'] ?? false;
    if (q.contains('سيارة') || q.contains('مركبة')) return target.category == 'سيارات ومركبات';
    if (q.contains('يوتيوب') || q.contains('يوتيوبر')) return target.category == 'يوتيوبرز';
    if (q.contains('بلد')) return target.category == 'بلدان ومدن';
    if (q.contains('لعبة')) return target.category == 'ألعاب وشخصيات كرتونية';
    return false;
  }

  void _sendUserQuestion() {
    final q = _questionController.text.trim();
    if (q.isEmpty || _finished || _aiTurn || _aiSecret == null) return;
    final answer = _answerForQuestion(q) ? 'نعم' : 'لا';
    setState(() {
      _history.add('أنت: $q\\nالذكاء الاصطناعي: $answer');
      _userQuestions++;
      _questionController.clear();
      _currentQuestion = _makeAiQuestion();
      _aiTurn = true;
    });
  }

  void _submitGuess({required bool userGuess}) {
    if (_finished) return;
    if (userGuess) {
      final guess = _guessController.text.trim();
      if (guess.isEmpty) return;
      final correct = _normalize(guess) == _normalize(_aiSecret?.name ?? '');
      setState(() {
        _history.add('تخمينك: $guess — ${correct ? "صحيح!" : "غير صحيح"}');
        if (correct) {
          _finished = true;
          _result = 'مبروك! لقد فزت 🎉';
        } else {
          _guessController.clear();
          _aiTurn = true;
          _currentQuestion = _makeAiQuestion();
        }
      });
    } else {
      final secret = _secretController.text.trim();
      if (secret.isEmpty) return;
      final candidate = _candidates.isEmpty ? null : _candidates.first;
      final correct = candidate != null && _normalize(secret) == _normalize(candidate.name);
      setState(() {
        _history.add('تخمين الذكاء الاصطناعي: ${candidate?.name ?? "لا أعرف"} — ${correct ? "صحيح!" : "غير صحيح"}');
        if (correct) {
          _finished = true;
          _result = 'فاز الذكاء الاصطناعي هذه الجولة 🤖';
        } else {
          _aiTurn = false;
          _currentQuestion = 'لم أصل للإجابة بعد. اسألني سؤالاً جديداً!';
        }
      });
    }
  }

  String _normalize(String value) => value.toLowerCase().replaceAll('أ','ا').replaceAll('إ','ا').replaceAll('آ','ا').replaceAll('ة','ه').replaceAll('ى','ي').replaceAll(' ', '');

  void _newRound() {
    setState(() => _round++);
    _startRound();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('خمّنها! 🧠', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _introCard(),
            const SizedBox(height: 14),
            _settingsCard(),
            const SizedBox(height: 14),
            _playersRow(),
            const SizedBox(height: 14),
            if (_aiSecret == null) _startCard() else _gameCard(),
            const SizedBox(height: 14),
            if (_history.isNotEmpty) _historyCard(),
          ],
        ),
      ),
    );
  }

  Widget _introCard() => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFF4057D6), Color(0xFF7889FF)]),
      borderRadius: BorderRadius.circular(22),
    ),
    child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('فكّر بشيء… وخلي الذكاء الاصطناعي يخمّنه!', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('اسأل وأجب بالتناوب. أول من يعرف الإجابة يفوز.', style: TextStyle(color: Colors.white70)),
    ]),
  );

  Widget _settingsCard() => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('إعدادات الجولة', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _category,
          decoration: const InputDecoration(labelText: 'الفئة', border: OutlineInputBorder()),
          items: categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
          onChanged: _aiSecret == null ? (v) => setState(() => _category = v ?? 'أي شيء') : null,
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _difficulty,
          decoration: const InputDecoration(labelText: 'الصعوبة', border: OutlineInputBorder()),
          items: ['سهل', 'متوسط', 'صعب'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
          onChanged: (v) => setState(() => _difficulty = v ?? 'متوسط'),
        ),
      ]),
    ),
  );

  Widget _playersRow() => Row(children: [
    Expanded(child: _playerTile('اللاعب 1', 'أنت', Icons.person, const Color(0xFF2E9D75), _userQuestions)),
    const SizedBox(width: 10),
    Expanded(child: _playerTile('اللاعب 2', 'الذكاء الاصطناعي', Icons.smart_toy, const Color(0xFF536DFE), _aiQuestions)),
  ]);

  Widget _playerTile(String title, String subtitle, IconData icon, Color color, int count) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
    child: Column(children: [
      CircleAvatar(backgroundColor: color.withOpacity(.12), child: Icon(icon, color: color)),
      const SizedBox(height: 6),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      Text('الأسئلة: $count', style: TextStyle(fontSize: 11, color: color)),
    ]),
  );

  Widget _startCard() => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('جاهز تبدأ التحدي؟', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 8),
        const Text('سيختار الذكاء الاصطناعي شيئاً سرياً من الفئة التي اخترتها. فكّر أنت أيضاً بشيء من الفئة نفسها، ولا تكشفه إلا عند تخمين الذكاء الاصطناعي.'),
        const SizedBox(height: 14),
        FilledButton.icon(onPressed: _startRound, icon: const Icon(Icons.play_arrow), label: const Text('ابدأ الجولة')),
      ]),
    ),
  );

  Widget _gameCard() => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const Icon(Icons.question_answer, color: Color(0xFF536DFE)),
          const SizedBox(width: 8),
          Expanded(child: Text(_aiTurn ? 'دور الذكاء الاصطناعي: أجب عن سؤاله' : 'دورك: اسأل الذكاء الاصطناعي', style: const TextStyle(fontWeight: FontWeight.bold))),
          Text('جولة $_round', style: const TextStyle(color: Colors.black54, fontSize: 12)),
        ]),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFFF0F2FF), borderRadius: BorderRadius.circular(14)),
          child: Text(_currentQuestion ?? 'ابدأ بالسؤال الأول', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 14),
        if (_aiTurn) ...[
          const Text('هل إجابة السؤال نعم أم لا؟'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _answerButton('نعم'), _answerButton('لا'), _answerButton('أحياناً'), _answerButton('لا أعرف'),
          ]),
          const SizedBox(height: 12),
          TextField(controller: _secretController, decoration: const InputDecoration(labelText: 'اكتب الشيء الذي في بالك (سري)', hintText: 'مثلاً: سيارة أو لاعب أو حيوان', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          OutlinedButton.icon(onPressed: () => _submitGuess(userGuess: false), icon: const Icon(Icons.psychology), label: const Text('هل تريد أن يخمّن الذكاء الاصطناعي؟')),
        ] else ...[
          TextField(controller: _questionController, onSubmitted: (_) => _sendUserQuestion(), decoration: const InputDecoration(labelText: 'اكتب سؤالك عن الشيء السري للذكاء الاصطناعي', hintText: 'مثلاً: هل هو لاعب كرة قدم؟', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          FilledButton.icon(onPressed: _sendUserQuestion, icon: const Icon(Icons.send), label: const Text('أرسل السؤال')),
          const SizedBox(height: 12),
          TextField(controller: _guessController, onSubmitted: (_) => _submitGuess(userGuess: true), decoration: const InputDecoration(labelText: 'أو اكتب تخمينك النهائي', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          OutlinedButton.icon(onPressed: () => _submitGuess(userGuess: true), icon: const Icon(Icons.lightbulb), label: const Text('خمّن الإجابة')),
        ],
        if (_finished) ...[
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.withOpacity(.1), borderRadius: BorderRadius.circular(12)), child: Text(_result ?? '', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold))),
          FilledButton(onPressed: _newRound, child: const Text('العب جولة جديدة')),
        ],
      ]),
    ),
  );

  Widget _answerButton(String answer) => FilledButton.tonal(
    onPressed: () => _answerAiQuestion(answer),
    child: Text(answer),
  );

  Widget _historyCard() => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('سجل الجولة', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ..._history.reversed.map((item) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Text(item, style: const TextStyle(fontSize: 13, height: 1.4)),
        )),
      ]),
    ),
  );
}
