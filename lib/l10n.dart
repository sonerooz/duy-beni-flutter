import 'game_state.dart';

/// Arayüz metinleri. Dil, seçili kelime paketinin diline göre belirlenir (TR, EN, FR).
const Map<String, Map<String, String>> strings = {
  'TR': {
    'play': 'OYUNA BAŞLA',
    'settings': 'AYARLAR',
    'dictionary': 'SÖZLÜK',
    'language': 'DİL',
    'team': 'TAKIM',
    'duration': 'SÜRE',
    'difficulty': 'ZORLUK',
    'sec': 'sn.',
    'history': 'OYUN GEÇMİŞİ',
    'howTo': 'NASIL OYNANIR',
    'howToLong': '''# Oyunun Amacı
Duy Beni, dudak okuma becerisine dayanan eğlenceli bir parti oyunudur. Bir oyuncu kulaklıkla dış sesleri kapatır, karşısındaki ise kelimeleri sessizce söyler. Amaç, süre bitmeden mümkün olduğunca çok kelimeyi doğru tahmin etmektir.

# Kaç Kişiyle Oynanır?
En az 2 kişiyle oynanır. 4 veya daha fazla kişiyle, 2'şerli takımlar halinde oynandığında çok daha eğlenceli olur.

# Hazırlık
Oyun; Türkçe dili, kolay seviye ve 30 saniye süreyle başlar. Dilerseniz AYARLAR bölümünden oyunu kendinize göre düzenleyebilirsiniz:
• DİL: Türkçe, İngilizce veya Fransızca. Doktor, finansçı, beyaz yaka gibi meslek jargonları da burada.
• TAKIM: Oynayacak takım sayısı.
• SÜRE: 30, 60, 90 veya 120 saniye.
• ZORLUK: Kelimeler seçtiğiniz zorluğa göre gelir.
Hazırsanız OYUNA BAŞLA düğmesine basın.

#@ Reklamla Açılan Özellikler
Sürekli reklamla uğraşmanızı istemiyoruz. Varsayılan ayarlarla oyun baştan sona reklamsızdır. Daha fazlasını isterseniz meslek jargonlarını, farklı süreleri ve zorluk seviyelerini kısa bir reklam izleyerek açabilirsiniz.
• Her özellik için ayrı reklam izlenir.
• Açtığınız özellik, uygulamadan tamamen çıkana kadar açık kalır.
• Uygulamayı kapatıp yeniden açtığınızda oyun varsayılan ayarlara döner.

# Oyun Nasıl Akar?
1. Dinleyen oyuncu kulaklığı takar ve dış sesleri duymaz. Artık tek güvendiği şey gözleridir!
2. Anlatan oyuncu, ekranda çıkan kelimeyi ses çıkarmadan, sadece dudaklarını hareket ettirerek söyler.
3. Dinleyen, dudakları okuyarak kelimeyi tahmin eder.
4. Doğru bilirse anlatan DOĞRU düğmesine basar ve yeni kelimeye geçilir.
5. Kelimenin anlaşılamayacağını düşünürse PAS düğmesiyle yeni kelimeye geçer.
6. Ekranın üstündeki sayı kalan süreyi saniye olarak geriye doğru sayar. Süre bitmeden olabildiğince çok kelime yakalayın!

# Sözlük Düğmesi
Ekrandaki kelimenin anlamını merak ediyorsanız sağ üstteki sözlük simgesine dokunun. Anlamı bir pencerede görürsünüz ve süre kendiliğinden durur. Pencereyi kapattığınızda süre kaldığı yerden devam eder.

# Türkçe Sözlük Olarak Kullanın
Ana menüdeki SÖZLÜK bölümünü oyun dışında da kullanabilirsiniz. Merak ettiğiniz kelimelerin anlamlarına bakarak uygulamayı bir Türkçe sözlük gibi kullanabilir, eğlenirken kelime dağarcığınızı da geliştirebilirsiniz.

# Kim Kazanır?
• Süre bittiğinde, o turda doğru bilinen kelime sayısı sonuç ekranında görünür.
• Takımlar sırayla oynar.
• Sonunda en çok doğru kelimeyi bilen takım kazanır.
• Geçmiş oyunlarınızın sonuçlarına AYARLAR bölümündeki OYUN GEÇMİŞİ kısmından ulaşabilirsiniz.

# İpuçları
• Dudaklarınızı net ve belirgin şekilde hareket ettirin.
• Dinleyen kişi, anlatanın yüzüne ve dudaklarına odaklansın.
• Zor kelimede takılmayın, PAS deyip devam edin.
• Gülmemek zor olacak, hazırlıklı olun!

Kulaklıkları takın, dudaklar hazır olsun. İyi eğlenceler!''',
    'easy': 'KOLAY',
    'normal': 'ORTA',
    'hard': 'ZOR',
    'meaning': 'ANLAMI',
    'pass': 'PAS',
    'correct': 'DOĞRU',
    'roundResult': 'TUR SONUCU',
    'continue': 'DEVAM ET',
    'results': 'SONUÇLAR',
    'ready': 'HAZIR MISINIZ?',
    'start': 'BAŞLA',
    'nextTeam': 'SIRADAKİ TAKIM',
    'newGame': 'YENİ OYUN',
    'mainMenu': 'ANA MENÜ',
    'winner': 'KAZANAN',
    'draw': 'BERABERE',
    'score': 'SKOR',
    'explainer': 'Anlatıcı telefonu alsın, tahmin eden kulaklığını taksın',
    'quitAsk': 'Oyundan çıkılsın mı?',
    'yes': 'EVET',
    'no': 'HAYIR',
    'noMeaning': 'Bu kelimenin sözlükte anlamı bulunmuyor.',
    'timeUp': 'SÜRE BİTTİ!',
    'typeWord': 'Kelime yaz...',
    'enterWord': 'Lütfen bir kelime yazın.',
    'notFound': 'Kelime hiçbir sözlükte bulunamadı.',
    'close': 'X',
    'gotIt': 'ANLADIM',
    'adTitle': 'Reklamla Aç',
    'adMessage': 'Bu ayarı değiştirmek için kısa bir reklam izle. Açılan ayar, uygulamadan çıkana kadar açık kalır.',
    'adWatch': 'REKLAM İZLE',
    'adCancel': 'VAZGEÇ',
    'adNotFinished': 'Reklam bitmeden kapatıldı; ayar açılmadı.',
    'adUnavailable': 'Şu an gösterilecek reklam yok; ayar bu seferlik açıldı.',
    'exitTitle': 'Çıkış',
    'exitMessage': 'Oyunu kapatmak istiyor musun?',
    'exitYes': 'EVET',
    'exitNo': 'HAYIR',
  },
  'EN': {
    'play': 'NEW GAME',
    'settings': 'SETTINGS',
    'dictionary': 'DICTIONARY',
    'language': 'LANGUAGE',
    'team': 'TEAM',
    'duration': 'DURATION',
    'difficulty': 'DIFFICULTY',
    'sec': 'sec.',
    'history': 'GAME HISTORY',
    'howTo': 'HOW TO PLAY',
    'howToLong': '''# Goal of the Game
Duy Beni ("Hear Me") is a fun party game built on lip reading. One player blocks outside sound with headphones while the other silently mouths words. The goal is to guess as many words as possible before time runs out.

# How Many Players?
At least 2 players. It is much more fun with 4 or more, playing in teams of two.

# Getting Ready
The game starts with Turkish, easy level and 30 seconds. You can adjust it in SETTINGS:
• LANGUAGE: Turkish, English or French, plus themed word packs such as medicine, finance and office jargon.
• TEAM: number of teams.
• DURATION: 30, 60, 90 or 120 seconds.
• DIFFICULTY: words come according to the level you pick.
When you are ready, press NEW GAME.

#@ Features Unlocked with an Ad
We do not want to bother you with ads all the time. With the default settings the game is ad-free from start to finish. If you want more, you can unlock word packs, other durations and difficulty levels by watching a short ad.
• A separate ad is watched for each feature.
• An unlocked feature stays open until you fully close the app.
• When you reopen the app, the game returns to the default settings.

# How a Round Goes
1. The listener puts on headphones and cannot hear anything. Only their eyes can help now!
2. The speaker mouths the word on the screen without making any sound.
3. The listener reads the lips and guesses the word.
4. If the guess is right, the speaker taps CORRECT and a new word appears.
5. If the word seems impossible, tap PASS to move on.
6. The number at the top counts down the remaining seconds. Catch as many words as you can!

# Dictionary Button
Curious about the word on the screen? Tap the dictionary icon at the top right. The meaning opens in a window and the timer pauses automatically. Close the window and the timer continues.

# Use It as a Dictionary
You can also use the DICTIONARY section in the main menu outside the game to look up any word and grow your vocabulary while having fun.

# Who Wins?
• When time is up, the number of correctly guessed words is shown on the result screen.
• Teams take turns.
• The team with the most correct words wins.
• Past results are under GAME HISTORY in SETTINGS.

# Tips
• Move your lips clearly.
• The listener should focus on the speaker's face and lips.
• Do not get stuck on a hard word; PASS and keep going.
• Not laughing will be hard, be prepared!

Headphones on, lips ready. Have fun!''',
    'easy': 'EASY',
    'normal': 'NORMAL',
    'hard': 'HARD',
    'meaning': 'DEFINITION',
    'pass': 'PASS',
    'correct': 'CORRECT',
    'roundResult': 'ROUND RESULT',
    'continue': 'CONTINUE',
    'results': 'RESULTS',
    'ready': 'ARE YOU READY?',
    'start': 'START',
    'nextTeam': 'NEXT TEAM',
    'newGame': 'NEW GAME',
    'mainMenu': 'MAIN MENU',
    'winner': 'WINNER',
    'draw': 'DRAW',
    'score': 'SCORE',
    'explainer': 'Speaker takes the phone, guesser puts on headphones',
    'quitAsk': 'Quit the game?',
    'yes': 'YES',
    'no': 'NO',
    'noMeaning': 'No definition found for this word.',
    'timeUp': "TIME'S UP!",
    'typeWord': 'Write a word...',
    'enterWord': 'Please type a word.',
    'notFound': 'Word not found in any dictionary.',
    'close': 'X',
    'gotIt': 'GOT IT',
    'adTitle': 'Unlock with an Ad',
    'adMessage': 'Watch a short ad to change this setting. It stays unlocked until you close the app.',
    'adWatch': 'WATCH AD',
    'adCancel': 'CANCEL',
    'adNotFinished': 'The ad was closed early; the setting was not unlocked.',
    'adUnavailable': 'No ad is available right now; unlocked this time.',
    'exitTitle': 'Exit',
    'exitMessage': 'Do you want to close the game?',
    'exitYes': 'YES',
    'exitNo': 'NO',
  },
  'FR': {
    'play': 'COMMENCER',
    'settings': 'PARAMÈTRES',
    'dictionary': 'DICTIONNAIRE',
    'language': 'LANGUE',
    'team': 'ÉQUIPE',
    'duration': 'DURÉE',
    'difficulty': 'DIFFICULTÉ',
    'sec': 'sec.',
    'history': 'HISTORIQUE DU JEU',
    'howTo': 'COMMENT JOUER',
    'howToLong': '''# But du jeu
Duy Beni (« Entends-moi ») est un jeu d'ambiance basé sur la lecture labiale. Un joueur se coupe des bruits extérieurs avec un casque pendant que l'autre articule les mots en silence. Le but est de deviner le plus de mots possible avant la fin du temps.

# Combien de joueurs ?
Au moins 2 joueurs. C'est bien plus amusant à 4 ou plus, en équipes de deux.

# Préparation
Le jeu démarre en turc, niveau facile et 30 secondes. Vous pouvez l'adapter dans PARAMÈTRES :
• LANGUE : turc, anglais ou français, ainsi que des paquets thématiques (médecine, finance, bureau...).
• ÉQUIPE : nombre d'équipes.
• DURÉE : 30, 60, 90 ou 120 secondes.
• DIFFICULTÉ : les mots viennent selon le niveau choisi.
Quand vous êtes prêts, appuyez sur COMMENCER.

#@ Fonctions débloquées avec une publicité
Nous ne voulons pas vous déranger sans cesse avec des publicités. Avec les réglages par défaut, le jeu est sans publicité du début à la fin. Pour aller plus loin, débloquez les paquets de mots, les autres durées et les niveaux de difficulté en regardant une courte publicité.
• Une publicité distincte par fonction.
• La fonction reste débloquée jusqu'à la fermeture complète de l'application.
• À la réouverture, le jeu revient aux réglages par défaut.

# Déroulement
1. Celui qui écoute met le casque et n'entend plus rien. Il ne peut compter que sur ses yeux !
2. Celui qui parle articule le mot affiché sans émettre aucun son.
3. L'autre lit sur les lèvres et devine le mot.
4. Si c'est juste, on appuie sur JUSTE et un nouveau mot apparaît.
5. Si le mot semble impossible, appuyez sur PASSER.
6. Le nombre en haut de l'écran décompte les secondes restantes. Attrapez un maximum de mots !

# Bouton dictionnaire
Envie de connaître le sens du mot affiché ? Touchez l'icône dictionnaire en haut à droite. La définition s'ouvre dans une fenêtre et le chrono se met en pause. Il reprend à la fermeture.

# Un vrai dictionnaire
La rubrique DICTIONNAIRE du menu principal s'utilise aussi hors partie pour chercher n'importe quel mot et enrichir votre vocabulaire en vous amusant.

# Qui gagne ?
• À la fin du temps, le nombre de mots trouvés s'affiche à l'écran des résultats.
• Les équipes jouent à tour de rôle.
• L'équipe qui trouve le plus de mots gagne.
• Les résultats passés sont dans HISTORIQUE DU JEU, sous PARAMÈTRES.

# Conseils
• Articulez nettement.
• Celui qui écoute doit se concentrer sur le visage et les lèvres.
• Ne restez pas bloqués sur un mot difficile : PASSER et continuez.
• Difficile de ne pas rire, soyez prêts !

Casque sur les oreilles, lèvres prêtes. Amusez-vous bien !''',
    'easy': 'FACILE',
    'normal': 'MOYEN',
    'hard': 'DIFFICILE',
    'meaning': 'DÉFINITION',
    'pass': 'PASSER',
    'correct': 'JUSTE',
    'roundResult': 'RÉSULTAT DU TOUR',
    'continue': 'CONTINUER',
    'results': 'RÉSULTATS',
    'ready': 'ÊTES-VOUS PRÊTS ?',
    'start': 'COMMENCER',
    'nextTeam': 'ÉQUIPE SUIVANTE',
    'newGame': 'NOUVELLE PARTIE',
    'mainMenu': 'MENU PRINCIPAL',
    'winner': 'GAGNANT',
    'draw': 'ÉGALITÉ',
    'score': 'SCORE',
    'explainer': 'Le narrateur prend le téléphone, l\'autre met son casque',
    'quitAsk': 'Quitter la partie ?',
    'yes': 'OUI',
    'no': 'NON',
    'noMeaning': 'Aucune définition trouvée.',
    'timeUp': 'TEMPS ÉCOULÉ !',
    'typeWord': 'Écris un mot...',
    'enterWord': 'Veuillez écrire un mot.',
    'notFound': 'Mot introuvable.',
    'close': 'X',
    'gotIt': 'COMPRIS',
    'adTitle': 'Débloquer avec une pub',
    'adMessage': 'Regardez une courte publicité pour modifier ce réglage. Il reste débloqué jusqu\'à la fermeture de l\'application.',
    'adWatch': 'VOIR LA PUB',
    'adCancel': 'ANNULER',
    'adNotFinished': 'Publicité fermée trop tôt ; réglage non débloqué.',
    'adUnavailable': 'Aucune publicité disponible ; débloqué pour cette fois.',
    'exitTitle': 'Quitter',
    'exitMessage': 'Voulez-vous fermer le jeu ?',
    'exitYes': 'OUI',
    'exitNo': 'NON',
  },
};

/// Seçili dildeki metin; anahtar yoksa Türkçeye, o da yoksa anahtarın kendisine düşer.
String tr(String key) {
  final lang = Game.instance.lang;
  return strings[lang]?[key] ?? strings['TR']![key] ?? key;
}

/// Zorluk düzeyinin yerelleştirilmiş adı (dosyalardaki anahtar: KOLAY, ORTA, ZOR).
String levelName(String level) => tr(switch (level) {
      'KOLAY' => 'easy',
      'ZOR' => 'hard',
      _ => 'normal',
    });
