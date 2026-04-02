import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import '../core/utils/theme.dart';
import '../core/constants/app_strings.dart';
import '../services/islamic_knowledge.dart';
import '../services/dua_service.dart';
import '../services/hadith_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final List<String>? sources;
  ChatMessage({required this.text, required this.isUser, this.sources});
}

class AIChatScreen extends StatefulWidget {
  final String? initialAyahContext;
  const AIChatScreen({super.key, this.initialAyahContext});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final _ctrl = TextEditingController();
  final _messages = <ChatMessage>[];
  final _scroll = ScrollController();
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialAyahContext != null && widget.initialAyahContext!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _sendMessage(text: 'Explain this ayah in tafsir:\n\n${widget.initialAyahContext!}');
      });
    }
  }

  void _sendMessage({String? text}) {
    final msg = text ?? _ctrl.text;
    if (msg.trim().isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: msg, isUser: true));
      _ctrl.clear();
    });
    _scrollToBottom();

    setState(() => _sending = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      final knowledgeResponse = IslamicKnowledge.getResponse(msg);
      final responseText = knowledgeResponse?.formatFullResponse() ?? _defaultResponse(msg);
      final sources = knowledgeResponse != null
          ? knowledgeResponse.quranRefs.map((r) => 'Quran ${r.surah}:${r.ayah}').toList()
          : <String>[];
      setState(() {
        _messages.add(ChatMessage(
          text: responseText,
          isUser: false,
          sources: sources.isEmpty ? null : sources,
        ));
        _sending = false;
      });
      _scrollToBottom();
    });
  }

  String _defaultResponse(String msg) {
    final lower = msg.toLowerCase();
    if (lower.contains('ayah') || lower.contains('verse') || lower.contains('tafsir') || lower.contains('explain')) {
      return '**Tafsir Response**\n\n'
          'Thank you for your question about Surah ${_extractSurahName(msg)}. '
          'Here is a detailed explanation:\n\n'
          '**Context:**\n'
          'This ayah was revealed as part of divine guidance for humanity. For a comprehensive understanding with classical tafsir '
          '(Ibn Kathir, Al-Jalalayn, Al-Tabari), consider the following:\n\n'
          '**Meaning:**\n'
          'The verse carries profound spiritual and practical guidance. The Arabic wording is precise and carries multiple layers of meaning.\n\n'
          '**Application:**\n'
          'This ayah teaches us about the relationship between faith and action, and serves as a reminder of divine wisdom.\n\n'
          '*For detailed scholarly tafsir with classical references, please consult a qualified scholar.*';
    }
    return "That's a great question. Here's what I can share:\n\n"
        "**General Islamic Guidance:**\n"
        "Islam encourages seeking knowledge and consulting qualified scholars for specific religious rulings.\n\n"
        "**Sources to Consult:**\n"
        "• The Quran - Allah's direct revelation\n"
        "• Sahih Hadith collections (Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasa'i, Ibn Majah)\n"
        "• Works of classical scholars from all four madhhabs\n"
        "• Contemporary fatwa councils for modern issues\n\n"
        "For a comprehensive answer covering all schools of thought (Hanafi, Maliki, Shafi'i, Hanbali), I'd recommend consulting a qualified Islamic scholar who can provide detailed guidance based on primary sources from Quran and Sunnah.\n\n"
        "*Note: This response is informational. For religious rulings, please consult a qualified scholar.*";
  }

  String _extractSurahName(String msg) {
    final surahNames = [
      'Fatiha', 'Baqarah', 'Imran', 'Nisa', 'Maidah', 'Anam', 'Araf', 'Anfal',
      'Tawbah', 'Yunus', 'Hud', 'Yusuf', 'Rad', 'Ibrahim', 'Hijr', 'Nahl',
      'Isra', 'Kahf', 'Maryam', 'Taha', 'Anbya', 'Hajj', 'Muminun', 'Nur',
      'Furqan', 'Shuara', 'Naml', 'Qasas', 'Ankabut', 'Rum', 'Luqman', 'Sajdah',
      'Ahzab', 'Saba', 'Fatir', 'Yasin', 'Saffat', 'Sad', 'Zumar', 'Ghafir',
      'Fussilat', 'Shuraa', 'Zukhruf', 'Dukhan', 'Jathiyah', 'Ahqaf', 'Muhammad',
      'Fath', 'Hujurat', 'Qaf', 'Dhariyat', 'Tur', 'Najm', 'Qamar', 'Rahman',
      'Waqiah', 'Hadid', 'Mujadilah', 'Hashr', 'Mumtahanah', 'Saf', 'Jummah',
      'Munafiqun', 'Taghabun', 'Talaq', 'Tahrim', 'Mulk', 'Qalam', 'Haqqah',
      'Maarij', 'Nuh', 'Jinn', 'Muzzammil', 'Muddaththir', 'Qiyamah', 'Insan',
      'Mursalat', 'Naba', 'Naziat', 'Abasa', 'Takwir', 'Infitar', 'Mutaffifin',
      'Inshiqaq', 'Buruj', 'Tariq', 'Ala', 'Ghashiyah', 'Fajr', 'Balad', 'Shams',
      'Layl', 'Duha', 'Sharh', 'Tin', 'Alaq', 'Qadr', 'Bayyinah', 'Zalzalah',
      'Adiyat', 'Qariah', 'Takathur', 'Asr', 'Humazah', 'Fil', 'Quraysh', 'Maun',
      'Kawthar', 'Kafirun', 'Nasr', 'Masad', 'Ikhlas', 'Falaq', 'Nas',
    ];
    for (final name in surahNames) {
      if (msg.toLowerCase().contains(name.toLowerCase())) return name;
    }
    return 'the requested';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(top: -60, right: -80, child: _orb(AppTheme.glowGold, 200)),
          Positioned(bottom: 120, left: -40, child: _orb(const Color(0x226366F1), 130)),
          Column(
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.primaryGold.withOpacity(0.15),
                          border: Border.all(color: AppTheme.primaryGold.withOpacity(0.3)),
                        ),
                        child: const Icon(Icons.auto_awesome, color: AppTheme.primaryGold, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.initialAyahContext != null ? 'Tafsir Mode' : AppStrings.aiTitle,
                                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (widget.initialAyahContext != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppTheme.accentGreen.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      'TAFSIR',
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        color: AppTheme.accentGreen,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              AppStrings.aiSubtitle,
                              style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: _messages.isNotEmpty
                    ? ListView.builder(
                        controller: _scroll,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        itemCount: _messages.length + (_sending ? 1 : 0),
                        itemBuilder: (ctx, i) {
                          if (i == _messages.length) return _typingIndicator();
                          return _bubble(_messages[i]);
                        },
                      )
                    : _welcomeView(),
              ),
              _inputBar(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _welcomeView() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppTheme.primaryGold.withOpacity(0.1),
                border: Border.all(color: AppTheme.primaryGold.withOpacity(0.2)),
              ),
              child: const Icon(Icons.auto_awesome, color: AppTheme.primaryGold, size: 40),
            ),
            const SizedBox(height: 24),
            const Text(
              'How can I help you today?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.aiSubtitle,
              style: TextStyle(fontSize: 14, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 32),
            Text(
              AppStrings.suggestedTitle,
              style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textSecondaryVal, fontSize: 14),
            ),
            const SizedBox(height: 12),
            ...AppStrings.suggestedQuestions.map((q) => _suggestedQ(q)),
          ],
        ),
      ),
    );
  }

  Widget _suggestedQ(String q) {
    return GestureDetector(
      onTap: () => _sendMessage(text: q),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.textMuted.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            const Icon(Icons.help_outline, size: 16, color: AppTheme.primaryGold),
            const SizedBox(width: 12),
            Expanded(child: Text(q, style: TextStyle(color: AppTheme.textSecondary, fontSize: 13))),
            Icon(Icons.arrow_forward_ios, size: 12, color: AppTheme.textMuted.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }

  // --- Premium AI Response Rendering ---

  Widget _bubble(ChatMessage m) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: m.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!m.isUser) ...[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppTheme.primaryGold.withOpacity(0.3), AppTheme.primaryGold.withOpacity(0.1)],
                ),
              ),
              margin: const EdgeInsets.only(right: 10, top: 6),
              child: const Center(
                child: Icon(Icons.auto_awesome, size: 14, color: AppTheme.primaryGold),
              ),
            ),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: m.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!m.isUser) ...[
                  // AI response with header bar + copy
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20).copyWith(
                        topRight: const Radius.circular(6),
                      ),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1A1C2E),
                          Color(0xFF161828),
                        ],
                      ),
                      border: Border.all(
                        color: AppTheme.primaryGold.withOpacity(0.12),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryGold.withOpacity(0.04),
                          blurRadius: 16,
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Mini header row
                        Padding(
                          padding: const EdgeInsets.only(left: 2, right: 4, top: 8),
                          child: Row(
                            children: [
                              const Icon(Icons.auto_awesome, color: Color(0xFFB8942E), size: 11),
                              const SizedBox(width: 4),
                              Text(
                                'Noor AI',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.primaryGold.withOpacity(0.7),
                                  letterSpacing: 0.5,
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () {
                                  Clipboard.setData(ClipboardData(text: m.text));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Copied to clipboard'),
                                      duration: Duration(seconds: 1),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryGold.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.copy_outlined,
                                    size: 12,
                                    color: AppTheme.primaryGold.withOpacity(0.6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1, color: Color(0x15FFFFFF)),
                        // Rendered content
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: _renderMarkdown(m.text),
                        ),
                      ],
                    ),
                  ),
                  // Source tags
                  if (m.sources != null) ...[
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Wrap(
                        spacing: 6,
                        children: m.sources!.map((s) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F766E).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: const Color(0xFF0F766E).withOpacity(0.25)),
                            ),
                            child: Text(
                              s,
                              style: TextStyle(
                                color: const Color(0xFF2DD4BF),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ] else ...[
                  // User message bubble
                  Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.primaryGold.withOpacity(0.15),
                          AppTheme.primaryGold.withOpacity(0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(18).copyWith(
                        bottomLeft: const Radius.circular(18),
                        bottomRight: const Radius.circular(4),
                      ),
                      border: Border.all(
                        color: AppTheme.primaryGold.withOpacity(0.25),
                      ),
                    ),
                    child: Text(
                      m.text,
                      style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, height: 1.5),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (m.isUser) const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _renderMarkdown(String text) {
    final lines = text.split('\n');
    final widgets = <Widget>[];
    bool inCodeBlock = false;
    final codeLines = <String>[];

    for (var i = 0; i < lines.length; i++) {
      var line = lines[i];

      // Handle code blocks (``` markers)
      if (line.trim().startsWith('```')) {
        if (inCodeBlock) {
          // End of code block
          widgets.add(_codeBlock(codeLines.join('\n')));
          codeLines.clear();
          inCodeBlock = false;
        } else {
          inCodeBlock = true;
        }
        continue;
      }
      if (inCodeBlock) {
        codeLines.add(line);
        continue;
      }

      if (line.isEmpty) {
        widgets.add(const SizedBox(height: 8));
        continue;
      }

      // Headers
      if (line.startsWith('### ')) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text.rich(_inlineFormat(line.replaceFirst('### ', '')),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primaryGold),
          ),
        ));
        continue;
      }
      if (line.startsWith('## ')) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text.rich(_inlineFormat(line.replaceFirst('## ', '')),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.primaryGold),
          ),
        ));
        continue;
      }
      if (line.startsWith('# ')) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 6),
          child: Text.rich(_inlineFormat(line.replaceFirst('# ', '')),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.primaryGold, letterSpacing: 0.3),
          ),
        ));
        continue;
      }

      // Bullet points
      if (line.trim().startsWith('• ') || line.trim().startsWith('- ') || line.trim().startsWith('* ')) {
        final bulletChar = line.trim()[0];
        final content = line.trim().substring(bulletChar.toString().length + 1);
        widgets.add(Padding(
          padding: const EdgeInsets.only(left: 8, top: 4, bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 7, right: 8),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGold.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Expanded(
                child: Text.rich(
                  _inlineFormat(content),
                  style: TextStyle(color: AppTheme.textPrimary.withOpacity(0.9), fontSize: 13.5, height: 1.6),
                ),
              ),
            ],
          ),
        ));
        continue;
      }

      // Numbered lists
      final numberedMatch = RegExp(r'^(\d+)\.\s+(.*)').firstMatch(line.trim());
      if (numberedMatch != null) {
        widgets.add(Padding(
          padding: const EdgeInsets.only(left: 8, top: 4, bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGold.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  numberedMatch.group(1)!,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryGold.withOpacity(0.8),
                  ),
                ),
              ),
              Expanded(
                child: Text.rich(
                  _inlineFormat(numberedMatch.group(2)!),
                  style: TextStyle(color: AppTheme.textPrimary.withOpacity(0.9), fontSize: 13.5, height: 1.6),
                ),
              ),
            ],
          ),
        ));
        continue;
      }

      // Divider lines
      if (line == '---' || line == '***') {
        widgets.add(Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Container(
            height: 1,
            color: AppTheme.primaryGold.withOpacity(0.1),
          ),
        ));
        continue;
      }

      // Regular paragraph
      widgets.add(Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Text.rich(
          _inlineFormat(line),
          style: TextStyle(color: AppTheme.textPrimary.withOpacity(0.9), fontSize: 13.5, height: 1.6),
        ),
      ));
    }

    // Close unclosed code block
    if (inCodeBlock && codeLines.isNotEmpty) {
      widgets.add(_codeBlock(codeLines.join('\n')));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _codeBlock(String code) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6, bottom: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.primaryGold.withOpacity(0.1)),
      ),
      child: SelectableText(
        code,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 12.5,
          color: Color(0xFFE2E8F0),
          height: 1.5,
        ),
      ),
    );
  }

  TextSpan _inlineFormat(String text) {
    // Simple inline markdown processor
    // **bold** -> bold text
    // *italic* -> italic text
    final segments = <InlineSpan>[];
    final regex = RegExp(r'(\*\*|\*)(.*?)(\*\*|\*)');
    var currentIndex = 0;

    for (final match in regex.allMatches(text)) {
      // Add plain text before match
      if (match.start > currentIndex) {
        final plainText = text.substring(currentIndex, match.start);
        if (plainText.isNotEmpty) {
          segments.add(_span(plainText, bold: false, italic: false));
        }
      }

      final marker = match.group(1)!;
      final content = match.group(2)!;
      final isBold = marker == '**';
      final isItalic = marker == '*';

      segments.add(_span(content, bold: isBold, italic: isItalic));
      currentIndex = match.end;
    }

    // Add remaining plain text
    if (currentIndex < text.length) {
      segments.add(_span(text.substring(currentIndex), bold: false, italic: false));
    }

    if (segments.isEmpty) return TextSpan(text: text);
    return TextSpan(children: segments);
  }

  TextSpan _span(String text, {required bool bold, required bool italic}) {
    final color = bold ? const Color(0xFFF0D060) : AppTheme.textPrimary;
    return TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontWeight: bold ? FontWeight.w700 : (italic ? FontWeight.w400 : null),
        fontStyle: italic ? FontStyle.italic : null,
        fontSize: 13.5,
      ),
    );
  }

  Widget _typingIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppTheme.primaryGold.withOpacity(0.3), AppTheme.primaryGold.withOpacity(0.1)],
              ),
            ),
            margin: const EdgeInsets.only(right: 10),
            child: const Center(
              child: Icon(Icons.auto_awesome, size: 14, color: AppTheme.primaryGold),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                return TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.2, end: 1.0),
                  duration: Duration(milliseconds: 600 + i * 200),
                  builder: (ctx, value, _) {
                    return Container(
                      width: 7,
                      height: 7,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.textMuted.withOpacity(value),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceDark.withOpacity(0.95),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.06))),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Disclaimer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.15)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 12, color: Color(0xFFF59E0B)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'AI may contain mistakes — always verify with a qualified scholar',
                      style: TextStyle(
                        fontSize: 10,
                        color: const Color(0xFFF59E0B).withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.08)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _ctrl,
                            style: const TextStyle(color: AppTheme.textPrimary),
                            maxLines: 5,
                            minLines: 1,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: const InputDecoration(
                              hintText: AppStrings.aiPlaceholder,
                              hintStyle: TextStyle(color: AppTheme.textMuted, fontSize: 14),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.mic_none, color: AppTheme.primaryGold, size: 22),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _sendMessage(),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.primaryGold,
                      boxShadow: const [BoxShadow(color: AppTheme.glowGold, blurRadius: 12)],
                    ),
                    child: const Icon(Icons.arrow_upward, color: AppTheme.backgroundDark, size: 22),
                  ),
                ),
              ],
            ),
            // Credits footer
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Created by ',
                    style: TextStyle(fontSize: 10, color: AppTheme.textMuted.withOpacity(0.6)),
                  ),
                  Text(
                    'Aadil Manzoor Rather',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryGold.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _orb(Color color, double size) {
    return Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
  }
}

class AppColors {
  static const textSecondaryVal = Color(0xFF94A3B8);
}
