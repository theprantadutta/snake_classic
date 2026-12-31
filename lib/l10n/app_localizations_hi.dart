// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get settingsSectionLanguage => 'भाषा';

  @override
  String get languageSystemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get languageSystemDefaultSubtitle =>
      'अपने डिवाइस की भाषा का पालन करें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get mpOpponent => 'प्रतिद्वंद्वी';

  @override
  String get mpTimeUpDraw => 'समय समाप्त — बिल्कुल बराबर!';

  @override
  String get mpTimeUpYouWon => 'समय समाप्त — आपका स्कोर ज़्यादा था।';

  @override
  String get mpTimeUpYouLost =>
      'समय समाप्त — प्रतिद्वंद्वी का स्कोर ज़्यादा था।';

  @override
  String get mpMutualCrashDraw => 'दोनों साँप टकरा गए — बराबरी!';

  @override
  String get mpMutualCrashYouWon =>
      'दोनों साँप टकरा गए — आपके स्कोर ने फ़ैसला किया।';

  @override
  String get mpMutualCrashYouLost =>
      'दोनों साँप टकरा गए — प्रतिद्वंद्वी के स्कोर ने फ़ैसला किया।';

  @override
  String get mpMatchCancelled => 'मैच रद्द कर दिया गया।';

  @override
  String get mpLastSnakeStanding =>
      'प्रतिद्वंद्वी टकरा गया। आख़िरी साँप आप ही बचे!';

  @override
  String get mpDeathWall => 'आप दीवार से टकरा गए।';

  @override
  String get mpDeathSelf => 'आप खुद से टकरा गए।';

  @override
  String get mpDeathOpponent => 'आप प्रतिद्वंद्वी से टकरा गए।';

  @override
  String get mpDeathHeadOn => 'आमने-सामने की टक्कर!';

  @override
  String get mpDeathForfeit => 'बहुत देर तक डिस्कनेक्ट — मैच ज़ब्त।';

  @override
  String get mpBetterLuck => 'अगली बार बेहतर किस्मत!';

  @override
  String get mpRewardProcessing => 'इनाम प्रोसेस हो रहे हैं…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count सिक्के',
      one: '+$count सिक्का',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'गेम छोड़ें?';

  @override
  String get mpLeaveGameBody =>
      'मैच सर्वर पर चलता रहेगा — छोड़ने पर हार मानी जाएगी।';

  @override
  String get mpLeave => 'छोड़ें';

  @override
  String get mpReconnecting => 'पुनः कनेक्ट हो रहा है…';

  @override
  String get mpReconnectingBody => 'मैच अभी भी सर्वर पर चल रहा है।';

  @override
  String get mpGetReady => 'तैयार हो जाइए';

  @override
  String get mpDroppingIntoArena => 'आपको मैदान में उतारा जा रहा है…';

  @override
  String get mpWaitingPlayer => 'प्रतीक्षा…';

  @override
  String get mpOut => 'बाहर';

  @override
  String get mpLength => 'लंबाई';

  @override
  String get mpReconnectingInline => 'पुनः कनेक्ट…';

  @override
  String get puSpeedBoost => 'स्पीड बूस्ट';

  @override
  String get puInvincibility => 'अजेयता';

  @override
  String get puScoreMultiplier => 'स्कोर गुणक';

  @override
  String get puSlowMotion => 'स्लो मोशन';

  @override
  String get homeNoAdReady =>
      'अभी कोई विज्ञापन तैयार नहीं — कुछ सेकंड में फिर कोशिश करें।';

  @override
  String get homeFreeSpeedBoostTitle => 'मुफ़्त स्पीड बूस्ट';

  @override
  String get homeFreeSpeedBoostBody =>
      'एक छोटा विज्ञापन देखकर अपने लोडआउट में मुफ़्त स्पीड बूस्ट पाएँ। यह अगले गेम में 5 सेकंड बाद सक्रिय होगा।';

  @override
  String get homeNotNow => 'अभी नहीं';

  @override
  String get homeWatchAd => 'विज्ञापन देखें';

  @override
  String get homeFreeSpeedBoostAdded =>
      'मुफ़्त स्पीड बूस्ट आपके लोडआउट में जुड़ गया!';

  @override
  String get homeAdNotFinished =>
      'विज्ञापन पूरा नहीं हुआ — इनाम पाने के लिए पूरा विज्ञापन देखें।';

  @override
  String get homeStartPlaying => 'खेलना शुरू करें';

  @override
  String get settingsSectionVisual => 'दृश्य';

  @override
  String get settingsSectionNotifications => 'सूचनाएँ';

  @override
  String get settingsSectionUserProfile => 'उपयोगकर्ता प्रोफ़ाइल';

  @override
  String get settingsSectionHelp => 'मदद और ट्यूटोरियल';

  @override
  String get settingsSectionLegal => 'कानूनी';

  @override
  String get settingsSectionPremium => 'प्रीमियम सुविधाएँ';

  @override
  String get settingsSnapMovement => 'सेल-दर-सेल चाल';

  @override
  String get settingsSnapMovementSubtitle =>
      'मूल गेम की तरह एक-एक सेल चलें। मोड़ दबाते ही लगते हैं।';

  @override
  String get gameTurnLeft => 'बाएँ मुड़ें';

  @override
  String get gameTurnRight => 'दाएँ मुड़ें';

  @override
  String get gameTurnControls => 'मोड़ बटन';

  @override
  String get gameJoystick => 'जॉयस्टिक';

  @override
  String get gameJoystickHint => 'चलाने के लिए धकेलें';

  @override
  String get wtControlOptionsTitle => 'स्वाइप पसंद नहीं?';

  @override
  String get wtControlOptionsMsg =>
      'बटन पसंद हैं? पॉज़ करें और डी-पैड, दो बड़े मोड़ बटन या फ़्लोटिंग जॉयस्टिक चुनें। हर मोड़ दबाते ही लगे, इसके लिए सेल-दर-सेल चाल चालू करें। यह सब सेटिंग्स → नियंत्रण में भी है।';

  @override
  String get insTurnButtons => 'मोड़ बटन';

  @override
  String get insTurnButtonsDesc =>
      'दो बड़े बटन, हर कोने में एक: बाएँ मुड़ें, दाएँ मुड़ें। कभी उल्टा नहीं';

  @override
  String get insJoystick => 'स्टिक';

  @override
  String get insJoystickDesc =>
      'कंट्रोल एरिया में कहीं भी छुएँ और ऊपर, नीचे, बाएँ या दाएँ खिसकाएँ';

  @override
  String get insSnap => 'सेल-दर-सेल चाल';

  @override
  String get insSnapDesc =>
      'मूल गेम की तरह एक-एक सेल चलें, ताकि मोड़ दबाते ही लगें';

  @override
  String get settingsOnScreenControls => 'स्क्रीन पर नियंत्रण';

  @override
  String get settingsOnScreenControlsDesc =>
      'डी-पैड, मोड़ बटन या जॉयस्टिक — बटन लेआउट में चुनें';

  @override
  String get settingsDPadPosition => 'डी-पैड स्थिति';

  @override
  String get settingsDesktopControls => 'डेस्कटॉप/वेब नियंत्रण';

  @override
  String get settingsArrowKeys => 'एरो कीज़';

  @override
  String get settingsWasdKeys => 'WASD कीज़';

  @override
  String get settingsSpacebar => 'स्पेसबार';

  @override
  String get settingsMouseClick => 'माउस क्लिक';

  @override
  String get settingsChangeDirection => 'दिशा बदलें';

  @override
  String get settingsPauseResume => 'गेम रोकें/जारी रखें';

  @override
  String get settingsTouchControlsIfAvailable => 'टच नियंत्रण (यदि उपलब्ध)';

  @override
  String get settingsTouchControls => 'टच नियंत्रण';

  @override
  String get settingsSwipeGestures => 'स्वाइप इशारे';

  @override
  String get settingsTapScreen => 'स्क्रीन टैप करें';

  @override
  String get settingsSwipeUp => 'ऊपर स्वाइप ↑';

  @override
  String get settingsSwipeDown => 'नीचे स्वाइप ↓';

  @override
  String get settingsSwipeLeft => 'बाएँ स्वाइप ←';

  @override
  String get settingsSwipeRight => 'दाएँ स्वाइप →';

  @override
  String get settingsMoveSnakeUp => 'साँप को ऊपर ले जाएँ';

  @override
  String get settingsMoveSnakeDown => 'साँप को नीचे ले जाएँ';

  @override
  String get settingsMoveSnakeLeft => 'साँप को बाएँ ले जाएँ';

  @override
  String get settingsMoveSnakeRight => 'साँप को दाएँ ले जाएँ';

  @override
  String get settingsGameModeLocked =>
      'गेम मोड बदलने के लिए मौजूदा गेम पूरा करें';

  @override
  String get settingsEasyNote =>
      'आसान मोड में सिक्के, XP और उपलब्धियाँ मिलती रहती हैं — केवल हाई स्कोर और लीडरबोर्ड रुके रहते हैं।';

  @override
  String get settingsDifficultyLocked =>
      'कठिनाई बदलने के लिए मौजूदा गेम पूरा करें।';

  @override
  String get settingsBoardSizeLocked =>
      'बोर्ड आकार बदलने के लिए मौजूदा गेम पूरा करें';

  @override
  String get settingsCrashFeedbackSubtitle =>
      'टक्कर की व्याख्या कितनी देर दिखे';

  @override
  String get settingsScreenShake => 'स्क्रीन कंपन';

  @override
  String get settingsScreenShakeSubtitle =>
      'टक्करों और गेम घटनाओं पर स्क्रीन हिलाएँ';

  @override
  String get settingsBrowseThemes => 'थीम देखें';

  @override
  String get settingsSnakeTrail => 'साँप ट्रेल प्रभाव';

  @override
  String get settingsSnakeTrailSubtitle => 'साँप के पीछे कण ट्रेल सक्षम करें';

  @override
  String get settingsSectionDisplay => 'डिस्प्ले';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return '$rate Hz तक';
  }

  @override
  String get settingsDisplayReading => 'आपकी स्क्रीन पढ़ी जा रही है…';

  @override
  String get settingsDisplayCurrentCaption =>
      'अभी आपकी स्क्रीन जिस दर पर रिफ़्रेश हो रही है।';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'आपका फ़ोन Snake Classic को $rate Hz पर रख रहा है। ज़्यादा के लिए, फ़ोन की डिस्प्ले सेटिंग में स्क्रीन रिफ़्रेश रेट को High पर सेट करें।';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'बैटरी सेवर चालू है, इसलिए बंद करने तक आपकी स्क्रीन अपनी सामान्य दर पर ही रह सकती है।';

  @override
  String get settingsDisplayThermalNote =>
      'आपका डिवाइस गर्म है। ठंडा होने तक यह कुछ समय के लिए कम दर पर चल सकता है, जो सामान्य है।';

  @override
  String get settingsDisplaySingleRateNote =>
      'यह स्क्रीन केवल एक ही रिफ़्रेश रेट पर चलती है, इसलिए यहाँ अनलॉक करने को कुछ नहीं है। इस डिवाइस पर गेम पहले से ही उतना स्मूद है जितना हो सकता है।';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic 60 Hz पर चलता है, जब तक आप साउंड और फ़ील में ऊँची रेट चालू नहीं करते। ऊँची रेट ज़्यादा स्मूद दिखती है और ज़्यादा बैटरी खर्च करती है, और आपके डिवाइस की पावर सेविंग हमेशा पहले आती है।';

  @override
  String get settingsDisplaySupportedTitle => 'यह डिस्प्ले';

  @override
  String get settingsNotifDailyReminder => 'दैनिक अनुस्मारक';

  @override
  String get settingsNotifTournament => 'टूर्नामेंट अलर्ट';

  @override
  String get settingsNotifAchievement => 'उपलब्धि अनलॉक';

  @override
  String get settingsNotifSocial => 'सामाजिक अपडेट';

  @override
  String get settingsNotifSpecialEvents => 'विशेष कार्यक्रम';

  @override
  String get settingsNotSet => 'सेट नहीं';

  @override
  String get settingsUsername => 'उपयोगकर्ता नाम';

  @override
  String get settingsGuestAccount => 'अतिथि खाता';

  @override
  String get accountSwitchTitle => 'मौजूदा खाते में साइन इन करें?';

  @override
  String get accountSwitchBody =>
      'अगर इस खाते से पहले Snake Classic खेला गया है, तो उसी की प्रगति बहाल होगी और वही आपकी प्रगति बनेगी। इस डिवाइस के सिक्के, स्कोर और आँकड़े ट्रांसफ़र नहीं होंगे।\n\nइस डिवाइस की प्रगति रखने के लिए ऐसा खाता चुनें जिससे आपने पहले न खेला हो।';

  @override
  String get accountSwitchConfirm => 'फिर भी साइन इन करें';

  @override
  String get settingsAuthenticatedAccount => 'प्रमाणित खाता';

  @override
  String get accountNotBackedUpTitle => 'बैकअप नहीं है';

  @override
  String get accountNotBackedUpBody =>
      'यह प्रगति इसी इंस्टॉल से जुड़ी है। साइन इन करें ताकि ऐप दोबारा इंस्टॉल करने या नया फ़ोन लेने पर इसे वापस पा सकें।';

  @override
  String get settingsChangeUsername => 'उपयोगकर्ता नाम बदलें';

  @override
  String get settingsGuestSignInHint =>
      'अपनी प्रगति सहेजने और दोस्तों के साथ खेलने के लिए साइन इन करें';

  @override
  String get settingsUsernameVisibleHint =>
      'आपका उपयोगकर्ता नाम दोस्तों और लीडरबोर्ड पर दिखता है';

  @override
  String get settingsReplayTutorial => 'ट्यूटोरियल दोहराएँ';

  @override
  String get settingsReplayTutorialSubtitle =>
      'होम टूर या गेम ट्यूटोरियल फिर से देखें';

  @override
  String get settingsAboutCredits => 'ऐप के बारे में और क्रेडिट';

  @override
  String get settingsAboutCreditsSubtitle => 'ऐप संस्करण, क्रेडिट और लिंक';

  @override
  String get settingsRateApp => 'SNAKE CLASSIC को रेट करें';

  @override
  String get settingsRateAppSubtitleIos =>
      'गेम पसंद आ रहा है? App Store पर समीक्षा छोड़ें';

  @override
  String get settingsRateAppSubtitle => 'गेम पसंद आ रहा है? हमें समीक्षा दें!';

  @override
  String get settingsAdPrivacy => 'गोपनीयता और विज्ञापन विकल्प';

  @override
  String get settingsAdPrivacySubtitle =>
      'वैयक्तिकृत विज्ञापन सहमति प्रबंधित करें';

  @override
  String get settingsAdPrivacyUnavailable =>
      'विज्ञापन गोपनीयता विकल्प अभी उपलब्ध नहीं हैं।';

  @override
  String get settingsReplayDialogTitle => 'ट्यूटोरियल दोहराएँ';

  @override
  String get settingsReplayDialogBody =>
      'आप कौन-सा ट्यूटोरियल दोहराना चाहेंगे?';

  @override
  String get settingsHomeTour => 'होम टूर';

  @override
  String get settingsGameTutorial => 'गेम ट्यूटोरियल';

  @override
  String get settingsPrivacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get settingsPrivacyPolicyButton => 'गोपनीयता नीति';

  @override
  String get settingsTermsTitle => 'उपयोग की शर्तें';

  @override
  String get settingsTermsButton => 'उपयोग की शर्तें';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'खरीद की पुष्टि पर आपके App Store खाते से भुगतान लिया जाएगा। जब तक मौजूदा अवधि समाप्त होने से कम से कम 24 घंटे पहले सदस्यता रद्द नहीं की जाती, यह उसी कीमत और उसी अवधि के लिए अपने आप नवीनीकृत होती रहती है। खरीद के बाद आप अपनी खाता सेटिंग में कभी भी इसे प्रबंधित या रद्द कर सकते हैं।';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'खरीद की पुष्टि पर आपके Google Play खाते से भुगतान लिया जाएगा। जब तक मौजूदा अवधि समाप्त होने से कम से कम 24 घंटे पहले सदस्यता रद्द नहीं की जाती, यह उसी कीमत और उसी अवधि के लिए अपने आप नवीनीकृत होती रहती है। खरीद के बाद आप Google Play की सदस्यता सेटिंग में कभी भी इसे प्रबंधित या रद्द कर सकते हैं।';

  @override
  String get legalTermsEulaLink => 'उपयोग की शर्तें (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'उपयोगकर्ता नाम बदलें';

  @override
  String get settingsCurrentLabel => 'वर्तमान:';

  @override
  String get settingsUsernameDialogBody =>
      'एक अनोखा उपयोगकर्ता नाम चुनें जो गेम में आपकी पहचान हो।';

  @override
  String get settingsEnterNewUsername => 'नया उपयोगकर्ता नाम दर्ज करें';

  @override
  String get settingsUsernameRules =>
      '• 3-20 अक्षर\n• अक्षर से शुरू होना चाहिए\n• केवल अक्षर, अंक और अंडरस्कोर';

  @override
  String get settingsUsernameUpdateFailed => 'उपयोगकर्ता नाम अपडेट नहीं हो सका';

  @override
  String settingsUsernameUpdated(String name) {
    return 'उपयोगकर्ता नाम बदलकर \"$name\" हो गया';
  }

  @override
  String get settingsUpdate => 'अपडेट करें';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'प्रीमियम स्थिति';

  @override
  String get settingsActiveSubscription => 'सक्रिय सदस्यता';

  @override
  String get settingsUnlockPremium => 'प्रीमियम सुविधाएँ अनलॉक करें';

  @override
  String settingsRenews(String date) {
    return 'नवीनीकरण $date';
  }

  @override
  String get settingsProBadge => 'प्रो';

  @override
  String get settingsUpgradeToPro => 'प्रो में अपग्रेड करें';

  @override
  String get settingsRestorePurchases => 'खरीदारी बहाल करें';

  @override
  String get settingsPurchaseHistory => 'खरीद इतिहास';

  @override
  String get settingsSnakeCosmetics => 'स्नेक कॉस्मेटिक्स';

  @override
  String get settingsBattlePass => 'बैटल पास';

  @override
  String settingsTier(int tier) {
    return 'टियर $tier';
  }

  @override
  String get settingsRestoring => 'खरीदारी बहाल हो रही है...';

  @override
  String get settingsRestored => 'खरीदारी सफलतापूर्वक बहाल!';

  @override
  String get settingsRestoreFailed =>
      'खरीदारी बहाल नहीं हो सकी। कृपया फिर कोशिश करें।';

  @override
  String get settingsNoPurchases => 'कोई खरीदारी नहीं मिली';

  @override
  String get settingsUnknown => 'अज्ञात';

  @override
  String settingsStatusLine(String status) {
    return 'स्थिति: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'तारीख़: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'खरीद #$number';
  }

  @override
  String get settingsDataParseError => 'डेटा पढ़ने में त्रुटि';

  @override
  String get settingsClose => 'बंद करें';

  @override
  String get settingsHistoryLoadFailed => 'खरीद इतिहास लोड नहीं हो सका';

  @override
  String get settingsUnknownDate => 'अज्ञात तिथि';

  @override
  String get mpLobbyNoFriends =>
      'अभी कोई दोस्त नहीं — Friends स्क्रीन से जोड़ें!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'रूम $code में दोस्त को बुलाएँ';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 $name को निमंत्रण भेजा गया!';
  }

  @override
  String get mpLobbyInviteFailed =>
      'निमंत्रण नहीं भेजा जा सका — फिर कोशिश करें';

  @override
  String get mpLobbyOffline =>
      'आप ऑफ़लाइन हैं। मल्टीप्लेयर के लिए इंटरनेट ज़रूरी है।';

  @override
  String get mpLobbyGo => 'शुरू!';

  @override
  String get mpLobbyGetReady => 'तैयार हो जाइए!';

  @override
  String get mpLobbyRoomCodeCopied => 'रूम कोड कॉपी हो गया!';

  @override
  String get mpLobbyFinding => 'खोज रहे हैं...';

  @override
  String get mpLobbySearching => 'खिलाड़ी खोजे जा रहे हैं...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खिलाड़ी',
      one: '$count खिलाड़ी',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'कतार में स्थान: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'कनेक्शन टूट गया';

  @override
  String get mpLobbyConnectionLostBody =>
      'खोज के दौरान आपका कनेक्शन टूट गया।\nवाई-फ़ाई या मोबाइल डेटा जाँचें और फिर कोशिश करें।';

  @override
  String get mpLobbyTimedOutTitle => 'अभी तक कोई मैच नहीं';

  @override
  String get mpLobbyTimedOutBody =>
      'यह खोज ज़रूरत से ज़्यादा समय ले गई।\nफिर कोशिश करें — मैच आमतौर पर एक मिनट से कम में मिल जाता है।';

  @override
  String get mpLobbyWaitingForConnection =>
      'कनेक्शन टूट गया — दोबारा जुड़ने का इंतज़ार…';

  @override
  String get mpLobbyUnreachableTitle => 'मैचमेकिंग से संपर्क नहीं';

  @override
  String get mpLobbyUnreachableBody =>
      'हम सर्वर तक नहीं पहुँच सके।\nअपना कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get mpLobbyGoBack => 'वापस जाएँ';

  @override
  String get mpLobbyTryAgain => 'फिर कोशिश करें';

  @override
  String get mpLobbyJoinRoom => 'रूम जॉइन करें';

  @override
  String get mpLobbyEnterRoomCode => 'रूम कोड डालें';

  @override
  String get mpLobbyWaitingForPlayer => 'खिलाड़ी की प्रतीक्षा...';

  @override
  String get mpLobbyStartGame => 'गेम शुरू करें';

  @override
  String get mpLobbyWaitingForHost => 'होस्ट के शुरू करने की प्रतीक्षा...';

  @override
  String get mpLobbyReadyDone => 'तैयार!';

  @override
  String get mpModeClassicDesc => 'पारंपरिक साँप मुक़ाबला';

  @override
  String get mpModeSpeedDesc => 'समय के साथ गति बढ़ती है';

  @override
  String get mpModeSurvivalDesc => 'आख़िरी बचा साँप जीतता है';

  @override
  String get mpModePowerUpDesc => 'हर जगह पावर-अप!';

  @override
  String get mpStatusWaiting => 'प्रतीक्षा में';

  @override
  String get mpStatusReady => 'तैयार';

  @override
  String get mpStatusPlaying => 'खेल रहे';

  @override
  String get mpStatusCrashed => 'टकरा गए';

  @override
  String get mpStatusDisconnected => 'डिस्कनेक्ट';

  @override
  String get goNoAdAvailable =>
      'अभी कोई विज्ञापन उपलब्ध नहीं, थोड़ी देर में कोशिश करें';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 सिक्के दोगुने — +$count बोनस सिक्के!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 देखने के लिए +$count बोनस सिक्के!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'दैनिक चुनौतियों से $count सिक्के मिले!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'टूर्नामेंट स्कोर सबमिट हुआ!';

  @override
  String get goRibbonTournamentFailed =>
      'स्कोर सबमिट नहीं हुआ — कनेक्शन जाँचें';

  @override
  String get goRibbonTournamentSubmitting =>
      'टूर्नामेंट स्कोर सबमिट हो रहा है…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'अगले गेम से पहले एक छोटा विज्ञापन · +$count सिक्के';
  }

  @override
  String get goAdNoticeInterstitial =>
      'अगले गेम से पहले एक छोटा विज्ञापन चलेगा';

  @override
  String get adBreakStarting => 'विज्ञापन शुरू हो रहा है…';

  @override
  String get storeTabPro => 'प्रो';

  @override
  String get storeTabCoins => 'सिक्के';

  @override
  String get storeTabThemes => 'थीम';

  @override
  String get storeTabSkins => 'स्किन';

  @override
  String get storeTabTrails => 'ट्रेल';

  @override
  String get storeTabPowerUps => 'पावर-अप';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return '${multiplier}x बोनस';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'मुफ़्त प्रो समाप्त होने से पहले सदस्यता लें';

  @override
  String get storeMonthly => 'मासिक';

  @override
  String get storeYearly => 'वार्षिक';

  @override
  String get storePerMonth => '/माह';

  @override
  String get storePerYear => '/वर्ष';

  @override
  String storeFreeTrialBadge(Object days) {
    return '$days दिन का मुफ़्त ट्रायल';
  }

  @override
  String get storeStartFreeTrial => 'मुफ़्त ट्रायल शुरू करें';

  @override
  String storePlanDisplayName(Object title) {
    return '$title प्लान';
  }

  @override
  String get storeVerifyingEllipsis => 'सत्यापन हो रहा है…';

  @override
  String get storeYoureOnFreePro => 'आप मुफ़्त प्रो पर हैं!';

  @override
  String get storeFreePro => 'मुफ़्त प्रो';

  @override
  String get storeProMonthly => 'प्रो मासिक';

  @override
  String get storeKeepPro => 'प्रो बनाए रखें — सदस्यता लें';

  @override
  String get storePromoBadge => 'प्रोमो';

  @override
  String get storeEndingSoon => 'जल्द समाप्त';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return '$daysदि $hoursघं में समाप्त';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return '$hoursघं $minutesमि में समाप्त';
  }

  @override
  String storeEndsInM(Object minutes) {
    return '$minutesमि में समाप्त';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return '$name खरीद शुरू हो रही है...';
  }

  @override
  String get storeSubNotAvailable =>
      'सदस्यता उपलब्ध नहीं है। बाद में कोशिश करें।';

  @override
  String get storePurchaseFailed => 'खरीद विफल रही। कृपया फिर कोशिश करें।';

  @override
  String get storePurchasePending =>
      'भुगतान लंबित है। स्टोर द्वारा पुष्टि होते ही आपकी खरीदारी अनलॉक हो जाएगी।';

  @override
  String get storeBuyCoins => 'स्नेक सिक्के खरीदें';

  @override
  String get storeEarnFreeCoins => 'मुफ़्त सिक्के कमाएँ';

  @override
  String get storeEarnPlay => 'एक गेम खेलें';

  @override
  String get storeEarnPlayReward => 'हर गेम पर 5 सिक्के';

  @override
  String get storeEarnDaily => 'दैनिक लॉगिन';

  @override
  String get storeEarnDailyReward => 'रोज़ 10-50 सिक्के';

  @override
  String get storeEarnAchievements => 'उपलब्धियाँ';

  @override
  String get storeEarnAchievementsReward => '25-100 सिक्के';

  @override
  String get storeEarnTournaments => 'टूर्नामेंट';

  @override
  String get storeEarnTournamentsReward => '100+ सिक्के';

  @override
  String get storePopularBadge => 'लोकप्रिय';

  @override
  String storeBuyItem(Object name) {
    return '$name खरीदें';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return '$price में $coins खरीदें?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'खरीदें - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return '$name की खरीद शुरू हो रही है...';
  }

  @override
  String get storeProductNotAvailable =>
      'उत्पाद उपलब्ध नहीं है। बाद में कोशिश करें।';

  @override
  String get storeUnlockedWithPro => 'प्रो के साथ अनलॉक';

  @override
  String get storeIncludedWithPro => 'Snake Classic Pro में शामिल';

  @override
  String get storeProBannerThemesOwned =>
      'यहाँ की हर थीम आपकी सदस्यता के साथ आपकी है।';

  @override
  String get storeProBannerThemesUpsell =>
      'यहाँ की हर थीम अनलॉक करने के लिए प्रो लें — अलग से खरीदना नहीं पड़ेगा।';

  @override
  String get storeProBannerSkinsOwned =>
      'यहाँ की हर स्किन आपकी सदस्यता के साथ आपकी है।';

  @override
  String get storeProBannerSkinsUpsell =>
      'यहाँ की हर स्किन अनलॉक करने के लिए प्रो लें — अलग से खरीदना नहीं पड़ेगा।';

  @override
  String get storeProBannerTrailsOwned =>
      'यहाँ का हर ट्रेल आपकी सदस्यता के साथ आपका है।';

  @override
  String get storeProBannerTrailsUpsell =>
      'यहाँ का हर ट्रेल अनलॉक करने के लिए प्रो लें — अलग से खरीदना नहीं पड़ेगा।';

  @override
  String get storePremiumThemes => 'प्रीमियम थीम';

  @override
  String get storeFreeThemes => 'मुफ़्त थीम';

  @override
  String get storeFreeThemesSubtitle => 'हमेशा उपलब्ध — कभी भी वापस बदलें।';

  @override
  String get storeAllThemesBundle => 'सभी थीम बंडल';

  @override
  String get storeAllThemesBundleSubtitle => 'सभी 6 प्रीमियम थीम · 33% बचत';

  @override
  String get storeRemoveAdsTitle => 'विज्ञापन हटाएँ';

  @override
  String get storeRemoveAdsSubtitle =>
      'एक बार की खरीद · कोई बैनर या पॉप-अप विज्ञापन नहीं। बोनस विज्ञापन वैकल्पिक रहते हैं।';

  @override
  String get storeRemoveAdsOwned => 'विज्ञापन हटे';

  @override
  String get storePillVerifying => 'सत्यापन';

  @override
  String get storePillOwned => 'आपके पास';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'मुफ़्त';

  @override
  String get storePillActive => 'सक्रिय';

  @override
  String get storePillApply => 'लागू करें';

  @override
  String get storeThemeDescClassic => 'असली पुराना लुक';

  @override
  String get storeThemeDescModern => 'साफ़ और सरल';

  @override
  String get storeThemeDescNeon => 'चमकती नियॉन रातें';

  @override
  String get storeThemeDescRetro => '80 के दशक का नियॉन आर्केड';

  @override
  String get storeThemeDescSpace => 'ब्रह्मांडीय तारों भरा आकाश';

  @override
  String get storeThemeDescOcean => 'गहरे समुद्र का नीलापन';

  @override
  String get storeThemeDescCyberpunk => 'इलेक्ट्रिक सियान और गुलाबी';

  @override
  String get storeThemeDescForest => 'चमकीला पन्ना जंगल';

  @override
  String get storeThemeDescDesert => 'घाटी और कैक्टस टील';

  @override
  String get storeThemeDescCrystal => 'बर्फ़ीला क्रिस्टल नीला';

  @override
  String get storeThemeDescMiamiNights =>
      'सूर्यास्त का नियॉन और ताड़ के पेड़ों वाली रातें';

  @override
  String get promoMiamiTitle => 'नई थीम';

  @override
  String promoMiamiBody(String date) {
    return 'साल के सबसे बड़े गेम लॉन्च के लिए एक सूर्यास्त तो बनता है। मियामी नाइट्स आ गई: नियॉन, ताड़ के पेड़ और गुलाबी साँप। $date तक सभी के लिए मुफ़्त।';
  }

  @override
  String promoMiamiSure(String date) {
    return 'पक्का? अभी यह बिल्कुल मुफ़्त है और $date तक आपकी है। उसके बाद यह बिक्री पर आएगी।';
  }

  @override
  String get promoMiamiSureYes => 'ठीक है, आज़माएँ';

  @override
  String get promoMiamiSureNo => 'नहीं, धन्यवाद';

  @override
  String get promoMiamiTry => 'मुफ़्त में आज़माएँ';

  @override
  String promoSleightherBody(String date) {
    return 'बोर्ड पर बर्फ़, देवदार के पेड़ और रंगीन रोशनियाँ। Sleighther $date तक सभी के लिए मुफ़्त है, फिर हट जाएगा।';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return '$date तक सभी के लिए मुफ़्त';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return '$price में $name अनलॉक करें?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return '$name की खरीद सत्यापित हो रही है…';
  }

  @override
  String get storeThemeNotAvailable =>
      'थीम उपलब्ध नहीं है। बाद में कोशिश करें।';

  @override
  String get storeItemNotAvailable =>
      'आइटम उपलब्ध नहीं है। बाद में कोशिश करें।';

  @override
  String storeEquippedToast(Object name) {
    return '$name लगाया गया';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return '$coins सिक्कों में $name हमेशा के लिए अनलॉक करें?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return '$name अब आपका है! लगा दिया गया।';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'आपको $coins और सिक्के चाहिए।';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'आपके नए सिक्के अभी सिंक हो रहे हैं। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'यह कीमत अभी बदल गई। नई कीमत देखें और फिर कोशिश करें।';

  @override
  String get storeWeeklyPicks => 'इस हफ़्ते की चुनिंदा चीज़ें';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'सबके लिए वही चीज़ें और वही कीमतें। नई चीज़ें $date को।';
  }

  @override
  String get storeWeeklySale => 'सेल';

  @override
  String get storeCoinLadder => 'सिक्कों से और भी';

  @override
  String coinGoalAffordable(String item) {
    return 'अब खरीद सकते हैं: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$item के लिए $coins¢ और';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'सिक्कों से खरीदने के लिए इंटरनेट कनेक्शन चाहिए।';

  @override
  String get storePriceNoticeOfflineChip => 'ऑफ़लाइन';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'आप ऑफ़लाइन हैं। खरीदारी के लिए इंटरनेट कनेक्शन चाहिए।';

  @override
  String get storeOfflineUsdNotice =>
      'आप ऑफ़लाइन हैं, इसलिए कीमतें अमेरिकी डॉलर में दिख रही हैं और आपकी स्थानीय कीमत से अलग हो सकती हैं। खरीदारी के लिए इंटरनेट कनेक्शन चाहिए।';

  @override
  String get storeUsdPricesNotice =>
      'स्टोर की कीमतें लोड नहीं हुईं, इसलिए कीमतें अमेरिकी डॉलर में दिख रही हैं और आपकी स्थानीय कीमत से अलग हो सकती हैं।';

  @override
  String get storePurchaseNeedsConnection =>
      'अभी स्टोर से जुड़ नहीं पा रहे। अपना इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get storeCoinCosmeticBusy =>
      'स्टोर अभी व्यस्त है। कोई सिक्का नहीं कटा, फिर कोशिश करें।';

  @override
  String get storeCoinCosmeticUnavailable =>
      'यह आइटम अभी सिक्कों से नहीं खरीदा जा सकता।';

  @override
  String get dbItemSpeedBoost => 'स्पीड बूस्ट';

  @override
  String get dbItemXpBoost => '2× सीज़न XP · 24 घं';

  @override
  String get dbItemThemeDay => 'प्रीमियम थीम · 1 दिन';

  @override
  String get storeTrialStart => '1 दिन आज़माएँ · 2 विज्ञापन';

  @override
  String get storeTrialOneLeft => '1 दिन आज़माएँ · 1 और विज्ञापन';

  @override
  String get storeTrialHalfToast =>
      'बस एक और विज्ञापन, फिर यह एक दिन के लिए आपका।';

  @override
  String storeTrialUnlockedToast(String name) {
    return '$name अब 24 घंटे के लिए आपका है!';
  }

  @override
  String get storePreview => 'झलक';

  @override
  String get storePreviewTitle => 'झलक';

  @override
  String get storePreviewInGame => 'खेल में';

  @override
  String get storePreviewHome => 'होम';

  @override
  String get storePreviewNote =>
      'बस एक झलक। जब तक आप इसे खरीदते या लगाते नहीं, कुछ नहीं बदलता।';

  @override
  String storeTrialAgainIn(int days) {
    return '$days दिन में फिर आज़माएँ';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return '$hours घं और आपका · रखने के लिए खरीदें';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · $hoursघं शेष';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 मुफ़्त स्पीड बूस्ट आपकी इन्वेंटरी में जुड़ गया!';

  @override
  String get storeWatchAdTitle => 'विज्ञापन देखें — मुफ़्त स्पीड बूस्ट';

  @override
  String get storeWatchAdReady => 'आपके लोडआउट में 1 स्पीड बूस्ट जोड़ता है';

  @override
  String get storeWatchAdNotReady => 'अभी कोई विज्ञापन उपलब्ध नहीं';

  @override
  String get puSpeedBoostDesc =>
      '9 सेकंड के लिए तेज़ साँप और दोगुने अंक (टूर्नामेंट में बोनस अंक नहीं)।';

  @override
  String get puInvincibilityDesc =>
      '8 सेकंड के लिए दीवारों और खुद से आर-पार निकलें।';

  @override
  String get puScoreMultiplierDesc => '13 सेकंड के लिए दोगुने अंक।';

  @override
  String get puSlowMotionDesc => 'सटीकता के लिए गेम धीमा करता है (10 सेकंड)।';

  @override
  String get puMagnet => 'चुंबक';

  @override
  String get puMagnetDesc => 'पास का खाना सीधे मुँह में खींचता है (10 सेकंड)।';

  @override
  String get puRewind => 'रिवाइंड';

  @override
  String get puRewindDesc =>
      'टकराने तक साथ रहता है, फिर आपको 2 सेकंड पीछे ले जाता है। हर रन में एक बार।';

  @override
  String get storePowerUpsInfo =>
      'सिक्कों से खरीदें, फिर खेल से पहले सेटअप स्क्रीन के लोडआउट में एक तैयार करें — यह गेम शुरू होने के 5 सेकंड बाद सक्रिय होगा।';

  @override
  String get storePowerUps => 'पावर-अप';

  @override
  String get storePowerUpBundles => 'पावर-अप बंडल';

  @override
  String get storeBundlesSubtitle => 'छूट पर कई पावर-अप प्रकार अनलॉक करें।';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'सिक्के कम हैं!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return '$cost सिक्कों में 1 $name खरीदें?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'खरीदें - $cost सिक्के';
  }

  @override
  String get storePurchaseFailedRetry => 'खरीद विफल रही। फिर कोशिश करें।';

  @override
  String storeAddedToLoadout(Object name) {
    return '$name आपके लोडआउट में जुड़ गया!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count सिक्के';
  }

  @override
  String get storeBuyUpper => 'खरीदें';

  @override
  String get storeNeedCoins => 'सिक्के चाहिए';

  @override
  String storeBundleUnlocked(Object name) {
    return '$name अनलॉक हो गया!';
  }

  @override
  String get modeClassic => 'क्लासिक';

  @override
  String get modeZen => 'ज़ेन मोड';

  @override
  String get modeSpeedChallenge => 'स्पीड चैलेंज';

  @override
  String get modeMultiFood => 'मल्टी-फ़ूड';

  @override
  String get modeSurvival => 'सर्वाइवल';

  @override
  String get modeTimeAttack => 'टाइम अटैक';

  @override
  String get modePowerUpMadness => 'पावर-अप धमाल';

  @override
  String get modePerfectGame => 'परफ़ेक्ट गेम';

  @override
  String get modeClassicDesc => 'दीवारों वाला क्लासिक साँप गेम';

  @override
  String get modeZenDesc => 'कोई दीवार नहीं - साँप स्क्रीन के आर-पार निकलता है';

  @override
  String get modeSpeedChallengeDesc =>
      'अधिकतम चुनौती के लिए गति तेज़ी से बढ़ती है';

  @override
  String get modeMultiFoodDesc => 'एक साथ कई खाने की चीज़ें आती हैं';

  @override
  String get modeSurvivalDesc => 'सीमित जीवन के साथ जितना हो सके टिके रहें';

  @override
  String get modeTimeAttackDesc =>
      'सीमित समय में ज़्यादा से ज़्यादा स्कोर करें';

  @override
  String get modePowerUpMadnessDesc =>
      'पावर-अप कहीं ज़्यादा आते हैं — अराजकता का मज़ा लें';

  @override
  String get modePerfectGameDesc =>
      'अपनी ही राह कभी न काटें। एक बार छुए गए खाने पर कदम रखते ही खेल समाप्त।';

  @override
  String get diffEasy => 'आसान';

  @override
  String get diffNormal => 'सामान्य';

  @override
  String get diffHard => 'कठिन';

  @override
  String get diffEasyDesc =>
      'शुरुआत में धीमा साँप। स्कोर लीडरबोर्ड पर नहीं जाते।';

  @override
  String get diffNormalDesc => 'असली Snake Classic की रफ़्तार।';

  @override
  String get diffHardDesc => 'तेज़ शुरू होता है और और तेज़ ही होता जाता है।';

  @override
  String get themeClassic => 'क्लासिक';

  @override
  String get themeModern => 'मॉडर्न';

  @override
  String get themeNeon => 'नियॉन';

  @override
  String get themeRetro => 'रेट्रो';

  @override
  String get themeSpace => 'अंतरिक्ष';

  @override
  String get themeOcean => 'महासागर';

  @override
  String get themeCyberpunk => 'साइबरपंक';

  @override
  String get themeForest => 'जंगल';

  @override
  String get themeDesert => 'रेगिस्तान';

  @override
  String get themeCrystal => 'क्रिस्टल';

  @override
  String get themeMiamiNights => 'मियामी नाइट्स';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'सीमित सर्दियों की थीम: गिरती बर्फ़ और रंगीन रोशनी';

  @override
  String get sleightherNotifTitle => 'Sleighther आ गया है ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'एक मुफ़्त सर्दियों की थीम, सिर्फ़ $date तक। आज़माने के लिए टैप करें।';
  }

  @override
  String get dpadLeft => 'बाएँ';

  @override
  String get dpadCenter => 'बीच में';

  @override
  String get dpadRight => 'दाएँ';

  @override
  String get mpModeClassicBattle => 'क्लासिक मुक़ाबला';

  @override
  String get mpModeSpeedRun => 'स्पीड रन';

  @override
  String get mpModeSurvivalMode => 'सर्वाइवल मोड';

  @override
  String get mpModePowerUpMadnessName => 'पावर-अप धमाल';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonRetry => 'फिर कोशिश करें';

  @override
  String get pfSigningOut => 'साइन आउट हो रहा है...';

  @override
  String get pfStatistics => 'आँकड़े';

  @override
  String get pfReplays => 'रिप्ले';

  @override
  String get pfLoadingStats => 'आँकड़े लोड हो रहे हैं...';

  @override
  String get pfPowerUps => 'पावर-अप';

  @override
  String get pfUpgradeTitle => 'Google खाते में अपग्रेड करें';

  @override
  String get pfUpgradeSubtitle =>
      'अपनी प्रगति सहेजें और सभी डिवाइस पर सिंक करें';

  @override
  String get pfBenefitSync => 'प्रगति सिंक';

  @override
  String get pfBenefitSyncSub => 'सभी डिवाइस पर';

  @override
  String get pfBenefitLeaderboards => 'वैश्विक लीडरबोर्ड';

  @override
  String get pfBenefitLeaderboardsSub => 'दुनिया भर से मुक़ाबला';

  @override
  String get pfBenefitSocial => 'दोस्त और सोशल';

  @override
  String get pfBenefitSocialSub => 'दूसरों से जुड़ें';

  @override
  String get pfSignInGoogle => 'Google से साइन इन करें';

  @override
  String get pfSignInApple => 'Apple से साइन इन करें';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिप्ले सहेजे गए',
      one: '$count रिप्ले सहेजा गया',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'खाता प्रबंधन';

  @override
  String get pfSignOut => 'साइन आउट';

  @override
  String get pfDeleteAccount => 'खाता हटाएँ';

  @override
  String get pfDangerZone => 'ख़तरे का क्षेत्र';

  @override
  String get pfDangerZoneNote =>
      'आपका खाता और प्रगति हमेशा के लिए मिट जाएगी। इसे वापस नहीं लिया जा सकता।';

  @override
  String get pfAppleUpgradeSuccess => 'Apple खाते में सफलतापूर्वक अपग्रेड! 🎉';

  @override
  String get pfAppleIdInUse =>
      'उस Apple ID का पहले से खाता है। साइन आउट करके Apple से साइन इन करें।';

  @override
  String get pfUpgradeFailed =>
      'खाता अपग्रेड नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get pfUpgradeError => 'खाता अपग्रेड के दौरान त्रुटि हुई।';

  @override
  String get pfGoogleUpgradeSuccess =>
      'Google खाते में सफलतापूर्वक अपग्रेड! 🎉';

  @override
  String get pfDeleteAccountTitle => 'खाता हटाएँ?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'यह आपका खाता और उससे जुड़ी हर चीज़ स्थायी रूप से हटा देता है:\n\n• उच्चतम स्कोर और आँकड़े\n• सिक्के और खरीदी गई वस्तुएँ\n• थीम, स्किन, ट्रेल और पावर-अप\n• बैटल पास और चुनौती प्रगति\n• लीडरबोर्ड प्रविष्टियाँ और दोस्त\n\nइसे पूर्ववत नहीं किया जा सकता। सक्रिय सदस्यताएँ $storeName सेटिंग्स में अलग से रद्द करनी होंगी।';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'डिवाइस के ऐप स्टोर';

  @override
  String get pfAccountDeleted => 'आपका खाता स्थायी रूप से हटा दिया गया है।';

  @override
  String get pfDeleteFailed =>
      'खाता नहीं हटाया जा सका। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get pfDeleteForever => 'हमेशा के लिए हटाएँ';

  @override
  String get pfSignOutBody =>
      'क्या आप वाकई साइन आउट करना चाहते हैं?\n\nGoogle से साइन इन होने पर आपकी प्रगति सहेजी रहेगी।';

  @override
  String get pfSignedOut => 'सफलतापूर्वक साइन आउट 👋';

  @override
  String get stLoading => 'आँकड़े लोड हो रहे हैं...';

  @override
  String get stPerformanceOverview => 'प्रदर्शन अवलोकन';

  @override
  String get stTotalGames => 'कुल गेम';

  @override
  String get stWinStreak => 'जीत की लड़ी';

  @override
  String get stGameActivity => 'गेम गतिविधि';

  @override
  String get stLongestGame => 'सबसे लंबा गेम';

  @override
  String get stHighestLevel => 'उच्चतम स्तर';

  @override
  String get stPerfectGames => 'परफ़ेक्ट गेम';

  @override
  String get stFoodPowerUps => 'भोजन और पावर-अप';

  @override
  String get stPowerUpsUsed => 'इस्तेमाल हुए पावर-अप';

  @override
  String get stFavoriteFood => 'पसंदीदा भोजन';

  @override
  String get stFavoritePowerUp => 'पसंदीदा पावर-अप';

  @override
  String get stPerformanceTrends => 'प्रदर्शन रुझान';

  @override
  String get stOverallTrend => 'समग्र रुझान';

  @override
  String get stRecentAverage => 'हाल का औसत';

  @override
  String get stBestRecent => 'हाल का सर्वश्रेष्ठ';

  @override
  String get stConsistency => 'स्थिरता';

  @override
  String get stPlayPatterns => 'खेल पैटर्न (पिछले 7 दिन)';

  @override
  String get stWeeklyTime => 'साप्ताहिक समय';

  @override
  String get stMostActiveDay => 'सबसे सक्रिय दिन';

  @override
  String get stDailyActivity => 'दैनिक गतिविधि';

  @override
  String get stAchievementProgress => 'उपलब्धि प्रगति';

  @override
  String get stResetStatistics => 'आँकड़े रीसेट करें';

  @override
  String get stResetTitle => 'आँकड़े रीसेट करें?';

  @override
  String get stResetBody =>
      'यह आपके सभी गेम आँकड़े स्थायी रूप से हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get stReset => 'रीसेट';

  @override
  String get stNA => 'लागू नहीं';

  @override
  String get stExcellent => 'उत्कृष्ट';

  @override
  String get stGood => 'अच्छा';

  @override
  String get stFair => 'ठीक-ठाक';

  @override
  String get stPoor => 'कमज़ोर';

  @override
  String get stNone => 'कोई नहीं';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गेम',
      one: '$count गेम',
    );
    return 'प्रगति (पिछले $_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return '$percent पूर्ण';
  }

  @override
  String get stInsights => 'प्रदर्शन अंतर्दृष्टि';

  @override
  String get stInsightPlayMore =>
      'प्रदर्शन अंतर्दृष्टि पाने के लिए और गेम खेलें!';

  @override
  String get stInsightImproving => 'शाबाश! आपका प्रदर्शन ऊपर की ओर जा रहा है।';

  @override
  String get stInsightAboveAverage =>
      'आपके हाल के गेम आपके औसत से काफ़ी ऊपर हैं।';

  @override
  String get stInsightDeclined =>
      'हाल में आपका प्रदर्शन गिरा है। और अभ्यास करें।';

  @override
  String get stInsightPractice =>
      'टक्करों से बचने और चालें पहले से सोचने पर ध्यान दें।';

  @override
  String get stInsightStable =>
      'आपका प्रदर्शन स्थिर है। खुद को बेहतर बनाने की चुनौती दें!';

  @override
  String get stInsightPotential =>
      'आपमें ऊँचे स्कोर की क्षमता है - स्थिरता पर काम करें।';

  @override
  String get stInsightSolid =>
      'आप हाल के गेम में लगातार अच्छा प्रदर्शन बनाए हुए हैं।';

  @override
  String get frTitle => 'दोस्त';

  @override
  String get frBlockedUsers => 'ब्लॉक किए गए उपयोगकर्ता';

  @override
  String get frSearchHint => 'नाम या ईमेल से खोजें...';

  @override
  String get frSearching => 'खोज रहे हैं...';

  @override
  String get frSearchTitle => 'दोस्त खोजें';

  @override
  String get frSearchSubtitle => 'दोस्त खोजने के लिए नाम या ईमेल दर्ज करें';

  @override
  String get frNoUsersFound => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get frNoUsersFoundSub => 'किसी और नाम या ईमेल से खोजने की कोशिश करें';

  @override
  String get frRequests => 'अनुरोध';

  @override
  String get frSearch => 'खोज';

  @override
  String get frNoCacheYet => 'अभी कोई कैश नहीं';

  @override
  String frUpdatedAgo(Object ago) {
    return 'अपडेट $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · रीफ़्रेश विफल, फिर से आज़माने के लिए टैप करें';
  }

  @override
  String get frJustNow => 'अभी-अभी';

  @override
  String frSecondsAgo(Object count) {
    return '$count से. पहले';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count मि. पहले';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count घं. पहले';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count दिन पहले';
  }

  @override
  String get frLoadingFriends => 'दोस्त लोड हो रहे हैं...';

  @override
  String get frNoFriendsYet => 'अभी कोई दोस्त नहीं';

  @override
  String get frNoFriendsSub => 'दोस्त बनाने के लिए उपयोगकर्ता खोजें!';

  @override
  String get frNoRequests => 'कोई मित्र अनुरोध नहीं';

  @override
  String get frNoRequestsSub => 'मित्र अनुरोध यहाँ दिखेंगे';

  @override
  String get frChallengeMenu => 'मैच की चुनौती दें';

  @override
  String get frViewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get frRemoveFriend => 'दोस्त हटाएँ';

  @override
  String get frBlockUser => 'उपयोगकर्ता ब्लॉक करें';

  @override
  String frReceivedHeader(Object count) {
    return 'प्राप्त ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'भेजे गए ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गेम',
      one: '$count गेम',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'भेजा गया $date';
  }

  @override
  String get frPending => 'लंबित';

  @override
  String get frCancelRequest => 'अनुरोध रद्द करें';

  @override
  String get frReject => 'अस्वीकार';

  @override
  String get frAccept => 'स्वीकार';

  @override
  String get frAlreadyFriends => '✓ दोस्त';

  @override
  String get frAddFriend => 'दोस्त जोड़ें';

  @override
  String get frSendRequestFailed =>
      'मित्र अनुरोध नहीं भेजा जा सका — कनेक्शन जाँचकर फिर कोशिश करें';

  @override
  String get frAcceptFailed =>
      'अनुरोध स्वीकार नहीं हो सका — कनेक्शन जाँचकर फिर कोशिश करें';

  @override
  String get frRejectFailed =>
      'अनुरोध अस्वीकार नहीं हो सका — कनेक्शन जाँचकर फिर कोशिश करें';

  @override
  String get frCancelFailed =>
      'अनुरोध रद्द नहीं हो सका — कनेक्शन जाँचकर फिर कोशिश करें';

  @override
  String get frBlockFailed =>
      'उपयोगकर्ता ब्लॉक नहीं हो सका — कनेक्शन जाँचकर फिर कोशिश करें';

  @override
  String get frSignInSocial =>
      'दोस्त जोड़ने और सोशल सुविधाओं के लिए साइन इन करें';

  @override
  String get frRequestSent => 'मित्र अनुरोध भेजा गया!';

  @override
  String get frRequestAccepted => 'मित्र अनुरोध स्वीकार!';

  @override
  String get frRequestRejected => 'मित्र अनुरोध अस्वीकृत';

  @override
  String get frRequestCancelled => 'मित्र अनुरोध रद्द';

  @override
  String frChallengeSent(Object name) {
    return '🎮 $name को चुनौती भेजी गई!';
  }

  @override
  String get frChallengeFailed => 'चुनौती नहीं भेजी जा सकी — फिर कोशिश करें';

  @override
  String frBlocked(Object name) {
    return '$name ब्लॉक किया गया';
  }

  @override
  String frUnblocked(Object name) {
    return '$name अनब्लॉक किया गया';
  }

  @override
  String get frUnblockFailed => 'अनब्लॉक नहीं हो सका — फिर कोशिश करें';

  @override
  String frRemoved(Object name) {
    return '$name दोस्तों से हटाया गया';
  }

  @override
  String frBlockTitle(Object name) {
    return '$name को ब्लॉक करें?';
  }

  @override
  String get frBlockBody =>
      'वे आपके दोस्तों से हटा दिए जाएँगे और आपको मित्र अनुरोध या मैच चुनौती नहीं भेज पाएँगे। उन्हें सूचित नहीं किया जाएगा।';

  @override
  String get frBlock => 'ब्लॉक करें';

  @override
  String get frNoBlocked => 'आपने किसी को ब्लॉक नहीं किया है।';

  @override
  String get frUnblock => 'अनब्लॉक';

  @override
  String frHighScoreLine(Object score) {
    return 'उच्चतम स्कोर: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'कुल गेम: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'स्तर: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'स्थिति: \"$status\"';
  }

  @override
  String frRemoveBody(Object name) {
    return '$name को अपनी दोस्तों की सूची से हटाएँ?';
  }

  @override
  String get frRemove => 'हटाएँ';

  @override
  String get frLeaderboardSubtitle => 'अपने दोस्तों से मुक़ाबला करें';

  @override
  String get frLoadingLeaderboard => 'लीडरबोर्ड लोड हो रहा है...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'अपना निजी लीडरबोर्ड देखने के लिए दोस्त जोड़ें!';

  @override
  String get frAddFriends => 'दोस्त जोड़ें';

  @override
  String get tnTitle => 'टूर्नामेंट';

  @override
  String get tnActive => 'सक्रिय';

  @override
  String get tnHistory => 'इतिहास';

  @override
  String get tnMyStats => 'मेरे आँकड़े';

  @override
  String get tnLoading => 'टूर्नामेंट लोड हो रहे हैं...';

  @override
  String get tnNoActive => 'कोई सक्रिय टूर्नामेंट नहीं';

  @override
  String get tnNoActiveSub => 'नए टूर्नामेंट के लिए बाद में देखें!';

  @override
  String get tnNoHistory => 'कोई टूर्नामेंट इतिहास नहीं';

  @override
  String get tnNoHistorySub => 'इतिहास देखने के लिए टूर्नामेंट में भाग लें!';

  @override
  String get tnNoStats => 'कोई टूर्नामेंट आँकड़े नहीं';

  @override
  String get tnNoStatsSub => 'अपनी प्रगति देखने के लिए टूर्नामेंट जॉइन करें!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max खिलाड़ी';
  }

  @override
  String get tnJoined => 'शामिल';

  @override
  String tnBestScoreChip(Object score) {
    return 'सर्वश्रेष्ठ: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'रैंक #$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनाम उपलब्ध',
      one: '$count इनाम उपलब्ध',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'विवरण देखें →';

  @override
  String get tnOverviewCard => 'टूर्नामेंट अवलोकन';

  @override
  String get tnWins => 'जीत';

  @override
  String get tnTopThree => 'शीर्ष 3 स्थान';

  @override
  String get tnBestScore => 'सर्वश्रेष्ठ स्कोर';

  @override
  String get tnDetailedStats => 'विस्तृत आँकड़े';

  @override
  String get tnTotalAttempts => 'कुल प्रयास';

  @override
  String get tnWinRate => 'जीत दर';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'औसत प्रदर्शन';

  @override
  String tnTopPercent(Object percent) {
    return 'शीर्ष $percent%';
  }

  @override
  String get tnNotFound => 'टूर्नामेंट नहीं मिला';

  @override
  String get tnLoadFailed => 'टूर्नामेंट लोड नहीं हो सका';

  @override
  String get tnLoadingTournament => 'टूर्नामेंट लोड हो रहा है...';

  @override
  String get tnGoBack => 'वापस जाएँ';

  @override
  String get tnParticipating => 'आप भाग ले रहे हैं!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'सर्वश्रेष्ठ स्कोर: $score • प्रयास: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'रैंक #$rank';
  }

  @override
  String get tnOverview => 'अवलोकन';

  @override
  String get tnLeaderboard => 'लीडरबोर्ड';

  @override
  String get tnRules => 'नियम';

  @override
  String get tnLeaderboardFailed => 'लीडरबोर्ड लोड नहीं हो सका';

  @override
  String get tnCheckConnection => 'कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get tnNoParticipants => 'अभी कोई प्रतिभागी नहीं';

  @override
  String get tnBeFirst => 'सबसे पहले जॉइन करें!';

  @override
  String get tnDescription => 'विवरण';

  @override
  String get tnRewards => 'इनाम';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रयास',
      one: '$count प्रयास',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'टूर्नामेंट नियम';

  @override
  String get tnScoringSystem => 'स्कोरिंग प्रणाली';

  @override
  String get tnScoringBody =>
      'टूर्नामेंट अवधि में आपका उच्चतम स्कोर अंतिम रैंकिंग में गिना जाएगा। स्कोर सुधारने के लिए आप कई बार खेल सकते हैं।';

  @override
  String get tnJoining => 'जॉइन हो रहा है…';

  @override
  String get tnJoin => 'टूर्नामेंट जॉइन करें';

  @override
  String get tnPlayNow => 'अभी खेलें';

  @override
  String get tnProUnlimited => 'प्रो · असीमित प्रविष्टियाँ';

  @override
  String tnEntriesRemaining(Object count) {
    return 'शेष प्रविष्टियाँ: $count';
  }

  @override
  String get tnNoEntries => 'कोई प्रविष्टि नहीं — खरीदने के लिए जॉइन दबाएँ';

  @override
  String tnStarts(Object time) {
    return 'शुरू $time';
  }

  @override
  String get tnRule1 => 'स्कोर गिने जाने के लिए टूर्नामेंट अवधि में खेलें';

  @override
  String get tnRule2 =>
      'आप कई बार खेल सकते हैं - केवल उच्चतम स्कोर गिना जाता है';

  @override
  String get tnRule3 => 'भाग लेने के लिए साइन इन ज़रूरी है';

  @override
  String get tnRule4 => 'अंतिम रैंकिंग टूर्नामेंट समाप्ति पर तय होती है';

  @override
  String get tnRuleSpeed => 'हर 10 अंक पर गेम की गति तेज़ी से बढ़ती है';

  @override
  String get tnRuleSurvival =>
      'स्कोर जीवित रहने के समय पर आधारित है, खाए भोजन पर नहीं';

  @override
  String get tnRuleNoWalls =>
      'साँप दीवारों से टकराने के बजाय स्क्रीन किनारों के आर-पार जाता है';

  @override
  String get tnRulePowerUps => 'हर 5 सेकंड में पावर-अप आते हैं';

  @override
  String get tnRulePerfect => 'कोई भी टक्कर तुरंत गेम समाप्त कर देती है';

  @override
  String get tnRuleClassic => 'मानक साँप नियम लागू';

  @override
  String get tnJoinSuccess => 'टूर्नामेंट में सफलतापूर्वक शामिल!';

  @override
  String get tnJoinFailed => 'टूर्नामेंट जॉइन नहीं हो सका';

  @override
  String get tnJoinError => 'टूर्नामेंट जॉइन करने में त्रुटि';

  @override
  String get tnTierBronze => 'कांस्य';

  @override
  String get tnTierSilver => 'रजत';

  @override
  String get tnTierGold => 'स्वर्ण';

  @override
  String get tnEntryRequired => 'प्रविष्टि आवश्यक';

  @override
  String tnEntryNeeded(Object tier) {
    return 'इस टूर्नामेंट में शामिल होने के लिए $tier प्रविष्टि चाहिए।';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'मौजूदा $tier प्रविष्टियाँ: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'प्रो सदस्यों को असीमित टूर्नामेंट एक्सेस मिलती है।';

  @override
  String get tnFreeBronzeAdded =>
      '🎉 मुफ़्त कांस्य टूर्नामेंट प्रविष्टि जुड़ गई!';

  @override
  String get tnFreeEntryAd => 'मुफ़्त प्रविष्टि (विज्ञापन)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return '$tier प्रविष्टि खरीदें - $price';
  }

  @override
  String get acLocked => 'लॉक';

  @override
  String acPercentComplete(Object percent) {
    return '$percent% पूर्ण';
  }

  @override
  String get acEmpty => 'यहाँ कोई उपलब्धि नहीं';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'हाल के';

  @override
  String get rpBest => 'सर्वश्रेष्ठ';

  @override
  String get rpCrashes => 'टक्करें';

  @override
  String get rpLoading => 'रिप्ले लोड हो रहे हैं...';

  @override
  String get rpNoRecent => 'कोई हालिया रिप्ले नहीं';

  @override
  String get rpNoBest => 'कोई हाई-स्कोर रिप्ले नहीं';

  @override
  String get rpNoCrashes => 'कोई क्रैश रिप्ले नहीं';

  @override
  String get rpEmptySub => 'रिप्ले बनाने के लिए कुछ गेम खेलें!';

  @override
  String get rpScore => 'स्कोर';

  @override
  String get rpDuration => 'अवधि';

  @override
  String get rpFood => 'भोजन';

  @override
  String get rpFrames => 'फ़्रेम';

  @override
  String get rpMaxLength => 'अधिकतम लंबाई';

  @override
  String get rpWatch => 'देखें';

  @override
  String get rpYesterday => 'कल';

  @override
  String get rpDeleteTitle => 'रिप्ले हटाएँ';

  @override
  String rpDeleteBody(Object date) {
    return '$date का रिप्ले हटाएँ?';
  }

  @override
  String get rpDelete => 'हटाएँ';

  @override
  String get rpDeleted => 'रिप्ले हटाया गया';

  @override
  String get rpDeleteFailed => 'रिप्ले नहीं हटाया जा सका';

  @override
  String get lbWeeklySub =>
      'इस सप्ताह के आपके सर्वश्रेष्ठ एकल-गेम स्कोर से रैंक (रविवार को रीसेट)';

  @override
  String get lbLoadingGlobal => 'वैश्विक लीडरबोर्ड लोड हो रहा है...';

  @override
  String get lbLoadingWeekly => 'साप्ताहिक लीडरबोर्ड लोड हो रहा है...';

  @override
  String get lbNoScores => 'अभी कोई स्कोर नहीं';

  @override
  String get lbNoWeekly => 'इस सप्ताह कोई स्कोर नहीं';

  @override
  String get lbPlayThisWeek => 'यहाँ दिखने के लिए इस सप्ताह खेलें!';

  @override
  String get lbAnonymous => 'अनाम';

  @override
  String get lbPts => 'अंक';

  @override
  String bpClaimedToast(Object name) {
    return '$name प्राप्त!';
  }

  @override
  String get bpLoading => 'बैटल पास लोड हो रहा है...';

  @override
  String get bpXpEarned => '+50 बैटल पास XP मिला!';

  @override
  String bpHoursLeft(Object hours) {
    return '$hoursघं शेष';
  }

  @override
  String get bpSeasonCompleteUpper => 'सीज़न पूर्ण';

  @override
  String get bpSeasonCosmicSerpent => 'कॉस्मिक सर्पेंट सीज़न';

  @override
  String get bpUnlockedEverything =>
      'आपने इस सीज़न का हर टियर अनलॉक कर लिया है।';

  @override
  String bpTierN(Object tier) {
    return 'टियर $tier';
  }

  @override
  String get bpUnlockWithPro => 'प्रो से अनलॉक करें';

  @override
  String get bpAvailableNow => 'अभी उपलब्ध';

  @override
  String bpTierAbbrev(Object tier) {
    return 'T$tier';
  }

  @override
  String get bpClaim => 'लें';

  @override
  String get bpPremiumWaiting => 'प्रीमियम इनाम प्रतीक्षा में';

  @override
  String get bpSubscribeToClaim => 'इन्हें पाने के लिए प्रो की सदस्यता लें।';

  @override
  String get bpHideTiers => 'टियर छिपाएँ';

  @override
  String bpViewAllTiers(Object count) {
    return 'सभी $count टियर देखें';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'टियर $tier';
  }

  @override
  String get bpUnlocked => 'अनलॉक';

  @override
  String bpReachTier(Object tier) {
    return 'अनलॉक करने के लिए टियर $tier तक पहुँचें';
  }

  @override
  String get bpBetweenSeasons => 'सीज़न के बीच';

  @override
  String get bpNoSeasonBody =>
      'अभी कोई बैटल पास नहीं चल रहा — अगला सीज़न अपने आप शुरू होगा। जल्द वापस देखें।';

  @override
  String get bpCheckNewSeason => 'नया सीज़न जाँचें';

  @override
  String get pbActiveSub => 'आपके पास सभी प्रीमियम सुविधाओं की पहुँच है';

  @override
  String get pbYourPlan => 'आपका प्लान';

  @override
  String get pbPlanMonthly => 'मासिक';

  @override
  String get pbPlanYearly => 'वार्षिक';

  @override
  String pbRenewsOn(Object date) {
    return '$date को नवीनीकरण';
  }

  @override
  String get pbSwitchToYearly => 'वार्षिक पर जाएँ';

  @override
  String get pbSwitchToMonthly => 'मासिक पर जाएँ';

  @override
  String get pbSwitchToYearlyBlurb =>
      'आज से लागू। बचा हुआ महीना समायोजित होगा, और एक साल 12 महीनों से सस्ता पड़ता है।';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'भुगतान किया वर्ष समाप्त होने पर शुरू। आज कोई शुल्क नहीं।';

  @override
  String get pbManageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String get pbManageBlurb => 'स्टोर में रद्द करें या भुगतान बदलें';

  @override
  String get pbSwitchedToYearly => 'वार्षिक पर बदल गया';

  @override
  String get pbSwitchedToMonthly => 'इस अवधि के बाद मासिक शुरू होगा';

  @override
  String get pbAllUnlocked => 'यह सब आपका है';

  @override
  String get pbFeatLucky => 'लकी फ़ोरेजर — अधिक विशेष भोजन';

  @override
  String get pbFeatLuckyDesc =>
      'हर गेम में दुर्लभ 50-अंक विशेष भोजन आने की +50% संभावना';

  @override
  String get pbFeatPowerUps => 'अधिक इन-गेम पावर-अप';

  @override
  String get pbFeatPowerUpsDesc => 'गेमप्ले में बोर्ड पावर-अप की +30% दर';

  @override
  String get pbFeatTournament => 'टूर्नामेंट';

  @override
  String get pbFeatTournamentDesc =>
      'Pro रहते हर टूर्नामेंट में मुफ़्त एंट्री, साथ ही हर बिलिंग अवधि में कांस्य, रजत और स्वर्ण एंट्री — हमेशा आपकी';

  @override
  String get pbNotAvailable => 'प्रीमियम सदस्यता उपलब्ध नहीं';

  @override
  String get eaTitleSignIn => 'ईमेल साइन-इन';

  @override
  String get eaExplainer =>
      'अपने खाते में ईमेल और पासवर्ड जोड़ें ताकि आप खरीदारी कर सकें, रीइंस्टॉल पर बहाल कर सकें और किसी भी डिवाइस से साइन इन कर सकें।';

  @override
  String get eaLinkExisting => 'मौजूदा से जोड़ें';

  @override
  String get eaSignIn => 'साइन इन';

  @override
  String get eaCreateAccount => 'खाता बनाएँ';

  @override
  String get eaForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get eaLinkToExisting => 'मौजूदा खाते से जोड़ें';

  @override
  String get eaMinChars => 'कम से कम 8 अक्षर';

  @override
  String eaMinCharsN(Object count) {
    return 'कम से कम $count अक्षर';
  }

  @override
  String get eaCreateAndLink => 'खाता बनाएँ और जोड़ें';

  @override
  String get eaEmail => 'ईमेल';

  @override
  String get eaEmailRequired => 'ईमेल आवश्यक है';

  @override
  String get eaEmailInvalid => 'मान्य ईमेल दर्ज करें';

  @override
  String get eaPassword => 'पासवर्ड';

  @override
  String get eaPasswordRequired => 'पासवर्ड आवश्यक है';

  @override
  String get eaForgotFirst =>
      'पहले ऊपर अपना ईमेल दर्ज करें, फिर पासवर्ड भूल गए दबाएँ।';

  @override
  String eaResetSent(Object email) {
    return 'पासवर्ड रीसेट ईमेल $email पर भेजा गया।';
  }

  @override
  String get eaErrInvalidEmail => 'यह ईमेल पता मान्य नहीं है।';

  @override
  String get eaErrDisabled => 'यह खाता अक्षम कर दिया गया है।';

  @override
  String get eaErrNoAccount => 'इस ईमेल से कोई खाता नहीं मिला।';

  @override
  String get eaErrWrongCreds => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get eaErrEmailInUse =>
      'इस ईमेल से पहले से खाता है। साइन इन करके देखें।';

  @override
  String get eaErrWeakPassword =>
      'पासवर्ड बहुत कमज़ोर है। कम से कम 8 अक्षर रखें।';

  @override
  String get eaErrNotEnabled =>
      'ईमेल/पासवर्ड साइन-इन सक्षम नहीं है। सहायता से संपर्क करें।';

  @override
  String get eaErrTooMany => 'बहुत अधिक प्रयास। कुछ मिनट रुककर फिर कोशिश करें।';

  @override
  String get eaErrNetwork => 'नेटवर्क त्रुटि। कनेक्शन जाँचें।';

  @override
  String get eaErrAlreadyLinked => 'यह खाता पहले से ईमेल/पासवर्ड से जुड़ा है।';

  @override
  String get eaErrRecentLogin =>
      'सुरक्षा के लिए, जोड़ने से पहले फिर से साइन इन करें।';

  @override
  String get eaErrGeneric => 'कुछ गड़बड़ हुई। कृपया फिर कोशिश करें।';

  @override
  String get faChooseHow => 'चुनें कि आप कैसे खेलना चाहेंगे:';

  @override
  String get faSigningIn => 'साइन इन हो रहा है...';

  @override
  String get faSignInEmail => 'ईमेल से साइन इन करें';

  @override
  String get faContinueGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get faReviewNote =>
      'जारी रखने से पहले कृपया हमारी गोपनीयता नीति और उपयोग की शर्तें देखें';

  @override
  String get faAgreeCheckbox =>
      'मैंने गोपनीयता नीति और उपयोग की शर्तें पढ़ी हैं और सहमत हूँ';

  @override
  String get faContinueToSignIn => 'साइन इन जारी रखें';

  @override
  String get faAppleFailed =>
      'Apple से साइन इन नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get faGoogleFailed =>
      'Google से साइन इन नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get faUnexpected => 'अनपेक्षित त्रुटि हुई। कृपया फिर कोशिश करें।';

  @override
  String get faGuestFailed =>
      'अतिथि के रूप में जारी नहीं रखा जा सका। कृपया फिर कोशिश करें।';

  @override
  String get ldInitializing => 'Snake Classic शुरू हो रहा है...';

  @override
  String get ldStepCore => 'मुख्य सिस्टम शुरू हो रहे हैं...';

  @override
  String get ldStepProfile => 'आपकी खिलाड़ी प्रोफ़ाइल बन रही है...';

  @override
  String get ldStepPrefs => 'आपकी प्राथमिकताएँ लोड हो रही हैं...';

  @override
  String get ldStepCloud => 'क्लाउड से सिंक हो रहा है...';

  @override
  String get ldStepGameData => 'गेम डेटा लोड हो रहा है...';

  @override
  String get ldStepAudio => 'ऑडियो सिस्टम सेट हो रहा है...';

  @override
  String get ldStepAds => 'इनाम तैयार हो रहे हैं...';

  @override
  String get ldStepSetup => 'सेटअप स्थिति जाँची जा रही है...';

  @override
  String get ldWelcome => 'स्वागत है!';

  @override
  String get ldReady => 'खेलने के लिए तैयार!';

  @override
  String ldInitFailed(Object error) {
    return 'आरंभ विफल: $error';
  }

  @override
  String get ldRetrying => 'फिर से आरंभ हो रहा है...';

  @override
  String get ldInitFailedUpper => 'आरंभ विफल';

  @override
  String get ldRetryUpper => 'फिर कोशिश करें';

  @override
  String get pgPreparing => 'मैदान तैयार हो रहा है';

  @override
  String get pgTournamentMode => 'टूर्नामेंट मोड';

  @override
  String get pgDPadControls => 'डी-पैड नियंत्रण';

  @override
  String get pgSwipeControls => 'स्वाइप नियंत्रण';

  @override
  String get pgLevel => 'स्तर';

  @override
  String get pgBest => 'सर्वश्रेष्ठ';

  @override
  String get pgGames => 'गेम';

  @override
  String get pgTapToStart => 'शुरू करने के लिए कहीं भी टैप करें';

  @override
  String get wtWelcomeTitle => 'गेम में स्वागत है!';

  @override
  String get wtWelcomeMsg =>
      'आइए Snake Classic खेलना सीखें। यह छोटा ट्यूटोरियल आपको मूल बातें दिखाएगा।';

  @override
  String get wtHudTitle => 'गेम जानकारी';

  @override
  String get wtHudMsg =>
      'ऊपर की पट्टी में आपका स्कोर, स्तर और उच्चतम स्कोर दिखता है। खेलते हुए अपनी प्रगति देखें!';

  @override
  String get wtControlsTitle => 'नियंत्रण';

  @override
  String get wtControlsMsg =>
      'बोर्ड पर स्वाइप करके, स्क्रीन पर डी-पैड, मोड़ बटन या जॉयस्टिक से, या ऐरो कुंजियों से दिशा बदलें। अपना तरीका सेटिंग्स → नियंत्रण या पॉज़ मेनू से चुनें।';

  @override
  String get wtPracticeRightTitle => 'आज़माएँ — दाएँ मुड़ें';

  @override
  String get wtPracticeRightMsg =>
      'जारी रखने के लिए दाएँ मुड़ें। स्वाइप, डी-पैड या तीर कुंजियाँ — सभी काम करती हैं।';

  @override
  String get wtPracticeUpTitle => 'बढ़िया — अब ऊपर मुड़ें';

  @override
  String get wtPracticeUpMsg => 'जारी रखने के लिए ऊपर मुड़ें।';

  @override
  String get wtFoodTitle => 'खाकर बढ़ें';

  @override
  String get wtFoodMsg =>
      'बोर्ड पर आने वाला भोजन खाने के लिए साँप को ले जाएँ। हर भोजन साँप को लंबा करता है!';

  @override
  String get wtComboTitle => 'कॉम्बो बनाएँ';

  @override
  String get wtComboMsg =>
      'बिना मरे भोजन खाकर कॉम्बो बनाएँ। 5 बाइट पर 1.5×, 10 पर 2×, 20 पर 3× मिलता है। स्कोर के पास की आग की चिप चढ़ते हुए गर्म होकर धड़कती है।';

  @override
  String get wtPowerUpsTitle => 'पावर-अप';

  @override
  String get wtPowerUpsMsg =>
      'चमकीले आइकन कभी-कभी आते हैं — सक्रिय करने के लिए खाएँ। आइकन के चारों ओर की रिंग प्रभाव खत्म होते-होते घटती है, और रोकने पर टाइमर रुक जाता है।';

  @override
  String get wtWallsTitle => 'दीवारों से बचें!';

  @override
  String get wtWallsMsg =>
      'बोर्ड के किनारों से न टकराएँ - दीवार से टकराए तो गेम समाप्त!';

  @override
  String get wtSelfTitle => 'खुद से न टकराएँ!';

  @override
  String get wtSelfMsg => 'साँप लंबा होने पर अपने ही शरीर से टकराने से बचें!';

  @override
  String get wtPauseTitle => 'कभी भी रोकें';

  @override
  String get wtPauseMsg =>
      'गेम रोकने के लिए पॉज़ आइकन दबाएँ। वहाँ से आप जारी रख सकते हैं, फिर से शुरू कर सकते हैं, गेम गाइड खोल सकते हैं, यह ट्यूटोरियल दोबारा देख सकते हैं, नियंत्रण बदल सकते हैं या सेल-दर-सेल चाल चालू कर सकते हैं।';

  @override
  String get wtReadyTitle => 'आप तैयार हैं!';

  @override
  String get wtReadyMsg =>
      'शुभकामनाएँ! कॉम्बो, पावर-अप, मोड और क्रैश फ़ीडबैक पढ़ने के लिए पॉज़ मेनू की गेम गाइड कभी भी खोलें। लक्ष्य पूरे करने पर उपलब्धियाँ अनलॉक होते देखने के लिए प्रोफ़ाइल देखें।';

  @override
  String get wtStartPlaying => 'खेलना शुरू करें!';

  @override
  String get wtSkipTutorial => 'ट्यूटोरियल छोड़ें';

  @override
  String get wtSwipeRightUpper => 'दाएँ मुड़ें';

  @override
  String get wtSwipeLeftUpper => 'बाएँ मुड़ें';

  @override
  String get wtSwipeUpUpper => 'ऊपर मुड़ें';

  @override
  String get wtSwipeDownUpper => 'नीचे मुड़ें';

  @override
  String get wtSwipeAnywhereScreen => 'स्वाइप, डी-पैड या तीर कुंजियाँ';

  @override
  String get wtSwipeAnywhere => 'आपकी बारी!';

  @override
  String get wtGotIt => 'समझ गया!';

  @override
  String get wtNext => 'आगे';

  @override
  String get wtSkip => 'छोड़ें';

  @override
  String get wtWaiting => 'प्रतीक्षा...';

  @override
  String get hwDailyTitle => 'दैनिक चुनौतियाँ';

  @override
  String get hwDailyMsg =>
      'बोनस सिक्कों और इनामों के लिए दैनिक चुनौतियाँ पूरी करें। हर दिन नई चुनौतियाँ!';

  @override
  String get hudTournamentBadge => 'टूर्नामेंट';

  @override
  String get poStore => 'स्टोर';

  @override
  String get poSnapOn => 'स्नैप: चालू';

  @override
  String get poSnapOff => 'स्नैप: बंद';

  @override
  String get updateReadyTitle => 'अपडेट तैयार है';

  @override
  String get updateReadyRestart => 'रीस्टार्ट';

  @override
  String get poUpdateReady => 'अपडेट के लिए रीस्टार्ट करें';

  @override
  String get poHowToPlay => 'कैसे खेलें';

  @override
  String get poGameGuide => 'गेम गाइड';

  @override
  String get dcTitle => 'दैनिक चुनौतियाँ';

  @override
  String get dcNoChallenges => 'कोई चुनौती उपलब्ध नहीं';

  @override
  String get dcAllComplete => 'सभी पूर्ण!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count बोनस';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · बिल्ड $build';
  }

  @override
  String get crTagline => 'क्लासिक साँप गेम, नए अंदाज़ में।';

  @override
  String get crChipModes => 'मोड';

  @override
  String get crChipAchievements => 'उपलब्धियाँ';

  @override
  String get crChipDaily => 'दैनिक';

  @override
  String get crChipLeaderboards => 'लीडरबोर्ड';

  @override
  String get crChipCosmetics => 'कॉस्मेटिक्स';

  @override
  String get crCraftedBy => 'निर्माता';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · सर्वाधिकार सुरक्षित';
  }

  @override
  String get gbSpeedNormal => 'सामान्य';

  @override
  String get gbSpeedFast => 'तेज़';

  @override
  String get gbSpeedFaster => 'और तेज़';

  @override
  String get gbSpeedBlazing => 'धधकती';

  @override
  String get gbSpeedInsane => 'पागल';

  @override
  String get gbSpeedMax => 'अधिकतम';

  @override
  String get gbLength => 'लंबाई';

  @override
  String get gbSpeed => 'गति';

  @override
  String get rarityCommon => 'सामान्य';

  @override
  String get rarityRare => 'दुर्लभ';

  @override
  String get rarityEpic => 'महाकाव्य';

  @override
  String get rarityLegendary => 'पौराणिक';

  @override
  String get rarityDiamond => 'हीरा';

  @override
  String get achTitleFirstBite => 'पहला निवाला';

  @override
  String get achDescFirstBite => 'अपना पहला अंक बनाएँ';

  @override
  String get achTitleGettingStarted => 'शुरुआत';

  @override
  String get achDescGettingStarted => '100 अंक बनाएँ';

  @override
  String get achTitleHighScorer => 'हाई स्कोरर';

  @override
  String get achDescHighScorer => 'एक ही गेम में 500 अंक बनाएँ';

  @override
  String get achTitleMasterScorer => 'मास्टर स्कोरर';

  @override
  String get achDescMasterScorer => 'एक ही गेम में 1000 अंक बनाएँ';

  @override
  String get achTitleLegendaryScorer => 'पौराणिक स्कोरर';

  @override
  String get achDescLegendaryScorer => 'एक ही गेम में 2000 अंक बनाएँ';

  @override
  String get achTitleFirstGame => 'पहला गेम';

  @override
  String get achDescFirstGame => 'अपना पहला गेम खेलें';

  @override
  String get achTitleRegularPlayer => 'नियमित खिलाड़ी';

  @override
  String get achDescRegularPlayer => '10 गेम खेलें';

  @override
  String get achTitleDedicatedPlayer => 'समर्पित खिलाड़ी';

  @override
  String get achDescDedicatedPlayer => '50 गेम खेलें';

  @override
  String get achTitleSnakeEnthusiast => 'साँप प्रेमी';

  @override
  String get achDescSnakeEnthusiast => '100 गेम खेलें';

  @override
  String get achTitleSnakeAddict => 'साँप का दीवाना';

  @override
  String get achDescSnakeAddict => '500 गेम खेलें';

  @override
  String get achTitleSurvivor => 'उत्तरजीवी';

  @override
  String get achDescSurvivor => '60 सेकंड तक टिके रहें';

  @override
  String get achTitleEndurance => 'सहनशक्ति';

  @override
  String get achDescEndurance => '2 मिनट तक टिके रहें';

  @override
  String get achTitleMarathon => 'मैराथन';

  @override
  String get achDescMarathon => '5 मिनट तक टिके रहें';

  @override
  String get achTitleNoWalls => 'दीवारों से दूर';

  @override
  String get achDescNoWalls => 'दीवारों से टकराए बिना 5 गेम खेलें';

  @override
  String get achTitleSpeedster => 'रफ़्तार का बादशाह';

  @override
  String get achDescSpeedster => 'लेवल 10 तक पहुँचें (अधिकतम गति)';

  @override
  String get achTitlePerfectionist => 'पूर्णतावादी';

  @override
  String get achDescPerfectionist => 'खुद से टकराए बिना एक गेम पूरा करें';

  @override
  String get achTitleAllFoodTypes => 'पेटू';

  @override
  String get achDescAllFoodTypes => 'एक ही गेम में तीनों तरह का खाना खाएँ';

  @override
  String get achTitleHalfGrand => 'पाँच सौ पार';

  @override
  String get achDescHalfGrand => 'एक ही गेम में 5,000 अंक बनाएँ';

  @override
  String get achTitleScoreSniper => 'स्कोर स्नाइपर';

  @override
  String get achDescScoreSniper => 'एक ही गेम में 10,000 अंक बनाएँ';

  @override
  String get achTitleFiveDigitClub => 'पाँच-अंकों का क्लब';

  @override
  String get achDescFiveDigitClub => 'एक ही गेम में 25,000 अंक बनाएँ';

  @override
  String get achTitleScoreTycoon => 'स्कोर टाइकून';

  @override
  String get achDescScoreTycoon => 'एक ही गेम में 50,000 अंक बनाएँ';

  @override
  String get achTitleScoreGod => 'स्कोर के देवता';

  @override
  String get achDescScoreGod => 'एक ही गेम में 100,000 अंक बनाएँ';

  @override
  String get achTitlePointCollector => 'अंक संग्राहक';

  @override
  String get achDescPointCollector => 'कुल 10,000 अंक जमा करें';

  @override
  String get achTitlePointHoarder => 'अंकों का खज़ांची';

  @override
  String get achDescPointHoarder => 'कुल 100,000 अंक जमा करें';

  @override
  String get achTitleHalfMillionClub => 'पाँच लाख क्लब';

  @override
  String get achDescHalfMillionClub => 'कुल 500,000 अंक जमा करें';

  @override
  String get achTitlePointMillionaire => 'अंक करोड़पति';

  @override
  String get achDescPointMillionaire => 'कुल 1,000,000 अंक जमा करें';

  @override
  String get achTitleDecamillionaire => 'महा-करोड़पति';

  @override
  String get achDescDecamillionaire => 'कुल 10,000,000 अंक जमा करें';

  @override
  String get achTitleSnakeVeteran => 'साँप का अनुभवी';

  @override
  String get achDescSnakeVeteran => '1,000 गेम खेलें';

  @override
  String get achTitleSnakeLegend => 'साँप की किंवदंती';

  @override
  String get achDescSnakeLegend => '5,000 गेम खेलें';

  @override
  String get achTitleIronWill => 'फ़ौलादी इरादा';

  @override
  String get achDescIronWill => 'एक ही गेम में 10 मिनट टिके रहें';

  @override
  String get achTitleEternalSnake => 'अमर साँप';

  @override
  String get achDescEternalSnake => 'एक ही गेम में 20 मिनट टिके रहें';

  @override
  String get achTitleTimeLord => 'समय के स्वामी';

  @override
  String get achDescTimeLord => 'एक ही गेम में 30 मिनट टिके रहें';

  @override
  String get achTitleFirstBiteSnack => 'पहला नाश्ता';

  @override
  String get achDescFirstBiteSnack => 'एक गेम में 5 खाने खाएँ';

  @override
  String get achTitleHungrySnake => 'भूखा साँप';

  @override
  String get achDescHungrySnake => 'एक गेम में 20 खाने खाएँ';

  @override
  String get achTitleFamished => 'भूख से बेहाल';

  @override
  String get achDescFamished => 'एक गेम में 50 खाने खाएँ';

  @override
  String get achTitleRavenous => 'अतृप्त भूख';

  @override
  String get achDescRavenous => 'एक गेम में 100 खाने खाएँ';

  @override
  String get achTitleInsatiable => 'कभी न भरने वाला';

  @override
  String get achDescInsatiable => 'एक गेम में 200 खाने खाएँ';

  @override
  String get achTitleBlackHoleStomach => 'ब्लैक होल पेट';

  @override
  String get achDescBlackHoleStomach => 'एक गेम में 500 खाने खाएँ';

  @override
  String get achTitleFoodieApprentice => 'खाने का नौसिखिया';

  @override
  String get achDescFoodieApprentice => 'कुल 100 खाने खाएँ';

  @override
  String get achTitleFoodiePro => 'खाने का उस्ताद';

  @override
  String get achDescFoodiePro => 'कुल 1,000 खाने खाएँ';

  @override
  String get achTitleFoodieMaster => 'खाने का महारथी';

  @override
  String get achDescFoodieMaster => 'कुल 10,000 खाने खाएँ';

  @override
  String get achTitleFoodieGod => 'खाने के देवता';

  @override
  String get achDescFoodieGod => 'कुल 50,000 खाने खाएँ';

  @override
  String get achTitleQuickPlayer => 'फुर्तीला खिलाड़ी';

  @override
  String get achDescQuickPlayer => 'कुल 1 घंटा खेलें';

  @override
  String get achTitleEngagedPlayer => 'जुड़ा हुआ खिलाड़ी';

  @override
  String get achDescEngagedPlayer => 'कुल 10 घंटे खेलें';

  @override
  String get achTitleHardcorePlayer => 'कट्टर खिलाड़ी';

  @override
  String get achDescHardcorePlayer => 'कुल 50 घंटे खेलें';

  @override
  String get achTitleSnakeObsessed => 'साँप का जुनूनी';

  @override
  String get achDescSnakeObsessed => 'कुल 100 घंटे खेलें';

  @override
  String get achTitleTouchGrass => 'थोड़ी हवा खा लो';

  @override
  String get achDescTouchGrass => 'कुल 250 घंटे खेलें — शायद बाहर घूम आएँ?';

  @override
  String get achTitleLevel5 => 'शिष्य';

  @override
  String get achDescLevel5 => 'लेवल 5 तक पहुँचें';

  @override
  String get achTitleLevel10 => 'कारीगर';

  @override
  String get achDescLevel10 => 'लेवल 10 तक पहुँचें';

  @override
  String get achTitleLevel25 => 'विशेषज्ञ';

  @override
  String get achDescLevel25 => 'लेवल 25 तक पहुँचें';

  @override
  String get achTitleLevel50 => 'मास्टर';

  @override
  String get achDescLevel50 => 'लेवल 50 तक पहुँचें';

  @override
  String get achTitleLevel100 => 'ग्रैंडमास्टर';

  @override
  String get achDescLevel100 => 'लेवल 100 तक पहुँचें';

  @override
  String get achTitleClassicInitiate => 'क्लासिक शुरुआती';

  @override
  String get achDescClassicInitiate => 'क्लासिक मोड में 10 गेम पूरे करें';

  @override
  String get achTitleClassicVeteran => 'क्लासिक अनुभवी';

  @override
  String get achDescClassicVeteran => 'क्लासिक मोड में 100 गेम पूरे करें';

  @override
  String get achTitleClassic1000 => 'क्लासिक पारखी';

  @override
  String get achDescClassic1000 => 'क्लासिक मोड में 1,000 अंक बनाएँ';

  @override
  String get achTitleClassic5000 => 'क्लासिक उस्ताद';

  @override
  String get achDescClassic5000 => 'क्लासिक मोड में 5,000 अंक बनाएँ';

  @override
  String get achTitleZenInitiate => 'ज़ेन शुरुआती';

  @override
  String get achDescZenInitiate => '10 ज़ेन गेम पूरे करें';

  @override
  String get achTitleZenGarden => 'ज़ेन उद्यान';

  @override
  String get achDescZenGarden => 'ज़ेन मोड में 500 अंक बनाएँ';

  @override
  String get achTitleZenMaster => 'ज़ेन मास्टर';

  @override
  String get achDescZenMaster => 'ज़ेन मोड में 5,000 अंक बनाएँ';

  @override
  String get achTitleSpeedInitiate => 'रफ़्तार की चाहत';

  @override
  String get achDescSpeedInitiate => '10 स्पीड चैलेंज गेम पूरे करें';

  @override
  String get achTitleSpeedrunner => 'स्पीडरनर';

  @override
  String get achDescSpeedrunner => 'स्पीड चैलेंज में 500 अंक बनाएँ';

  @override
  String get achTitleLightning => 'बिजली';

  @override
  String get achDescLightning => 'स्पीड चैलेंज में 2,000 अंक बनाएँ';

  @override
  String get achTitleMultifoodInitiate => 'खाने की दुनिया';

  @override
  String get achDescMultifoodInitiate => '10 मल्टीफ़ूड गेम पूरे करें';

  @override
  String get achTitleBuffet => 'बुफ़े';

  @override
  String get achDescBuffet => 'मल्टीफ़ूड में 1,000 अंक बनाएँ';

  @override
  String get achTitleSmorgasbord => 'भोज';

  @override
  String get achDescSmorgasbord => 'मल्टीफ़ूड में 5,000 अंक बनाएँ';

  @override
  String get achTitleSurvivalInitiate => 'सर्वाइवल शुरुआती';

  @override
  String get achDescSurvivalInitiate => '10 सर्वाइवल गेम पूरे करें';

  @override
  String get achTitleSurvivalPro => 'सर्वाइवल प्रो';

  @override
  String get achDescSurvivalPro => 'सर्वाइवल मोड में 5 मिनट टिके रहें';

  @override
  String get achTitleLastSnakeStanding => 'आख़िरी साँप';

  @override
  String get achDescLastSnakeStanding => 'सर्वाइवल में 2,500 अंक बनाएँ';

  @override
  String get achTitleTimeattackInitiate => 'टाइम अटैकर';

  @override
  String get achDescTimeattackInitiate => '10 टाइमअटैक गेम पूरे करें';

  @override
  String get achTitleBeatTheClock => 'घड़ी को हराओ';

  @override
  String get achDescBeatTheClock => 'पूरे 3 मिनट का टाइमअटैक झेल जाएँ';

  @override
  String get achTitleTimeattackMaster => 'टाइमअटैक मास्टर';

  @override
  String get achDescTimeattackMaster => 'टाइमअटैक में 3,000 अंक बनाएँ';

  @override
  String get achTitleComboStarter => 'कॉम्बो शुरुआती';

  @override
  String get achDescComboStarter => 'एक ही गेम में 5x कॉम्बो लगाएँ';

  @override
  String get achTitleComboMaster => 'कॉम्बो मास्टर';

  @override
  String get achDescComboMaster => 'एक ही गेम में 10x कॉम्बो लगाएँ';

  @override
  String get achTitleComboPro => 'कॉम्बो प्रो';

  @override
  String get achDescComboPro => 'एक ही गेम में 20x कॉम्बो लगाएँ';

  @override
  String get achTitleComboGod => 'कॉम्बो के देवता';

  @override
  String get achDescComboGod => 'एक ही गेम में 50x कॉम्बो लगाएँ';

  @override
  String get achTitleComboLegend => 'कॉम्बो किंवदंती';

  @override
  String get achDescComboLegend => 'एक ही गेम में 100x कॉम्बो लगाएँ';

  @override
  String get achTitleGrowingSnake => 'बढ़ता साँप';

  @override
  String get achDescGrowingSnake => 'साँप को 20 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleBigSnake => 'बड़ा साँप';

  @override
  String get achDescBigSnake => 'साँप को 50 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleHugeSnake => 'विशाल साँप';

  @override
  String get achDescHugeSnake => 'साँप को 100 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleMassiveSnake => 'महाकाय साँप';

  @override
  String get achDescMassiveSnake => 'साँप को 200 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleAnaconda => 'एनाकोंडा';

  @override
  String get achDescAnaconda => 'साँप को 500 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleFirstPowerUp => 'पावर अप!';

  @override
  String get achDescFirstPowerUp => 'अपना पहला पावर-अप इकट्ठा करें';

  @override
  String get achTitlePowerPlayer => 'पावर खिलाड़ी';

  @override
  String get achDescPowerPlayer => 'कुल 10 पावर-अप इकट्ठा करें';

  @override
  String get achTitlePowerHungry => 'पावर का भूखा';

  @override
  String get achDescPowerHungry => 'कुल 50 पावर-अप इकट्ठा करें';

  @override
  String get achTitlePowerAddict => 'पावर का दीवाना';

  @override
  String get achDescPowerAddict => 'कुल 200 पावर-अप इकट्ठा करें';

  @override
  String get achTitlePowerMaster => 'पावर मास्टर';

  @override
  String get achDescPowerMaster => 'कुल 1,000 पावर-अप इकट्ठा करें';

  @override
  String get achTitleVarietyPack => 'वैरायटी पैक';

  @override
  String get achDescVarietyPack =>
      'चारों तरह के पावर-अप कम से कम एक-एक बार इकट्ठा करें';

  @override
  String get achTitleSpeedDemon => 'रफ़्तार का दानव';

  @override
  String get achDescSpeedDemon => '25 स्पीड बूस्ट पावर-अप इकट्ठा करें';

  @override
  String get achTitleImmortalStreak => 'अमरता की लड़ी';

  @override
  String get achDescImmortalStreak => '25 अजेयता पावर-अप इकट्ठा करें';

  @override
  String get achTitleSpecialDiet => 'ख़ास खुराक';

  @override
  String get achDescSpecialDiet => 'कुल 50 ख़ास खाने खाएँ';

  @override
  String get achTitleBonusHunter => 'बोनस शिकारी';

  @override
  String get achDescBonusHunter => 'कुल 100 बोनस खाने खाएँ';

  @override
  String get achTitleUntouchable5 => 'अछूता';

  @override
  String get achDescUntouchable5 =>
      '5 परफ़ेक्ट गेम पूरे करें (बिना टकराए, 30 सेकंड+)';

  @override
  String get achTitleUntouchable20 => 'बेदाग़';

  @override
  String get achDescUntouchable20 => '20 परफ़ेक्ट गेम पूरे करें';

  @override
  String get achTitleUntouchable50 => 'अछूती किंवदंती';

  @override
  String get achDescUntouchable50 => '50 परफ़ेक्ट गेम पूरे करें';

  @override
  String get achTitleHotStreak => 'जोश की लड़ी';

  @override
  String get achDescHotStreak =>
      'लगातार 5 गेम में 0 से ज़्यादा अंक और 30 सेकंड+ टिकें';

  @override
  String get achTitleOnFire => 'आग लगा दी';

  @override
  String get achDescOnFire => '10 गेम की लड़ी (हर गेम 30 सेकंड+)';

  @override
  String get achTitleUnstoppable => 'अजेय';

  @override
  String get achDescUnstoppable => '25 गेम की लड़ी (हर गेम 30 सेकंड+)';

  @override
  String get achTitleDailyThree => 'रोज़ का खिलाड़ी';

  @override
  String get achDescDailyThree => 'लगातार 3 दिन खेलें';

  @override
  String get achTitleWeekWarrior => 'हफ़्ते का योद्धा';

  @override
  String get achDescWeekWarrior => 'लगातार 7 दिन खेलें';

  @override
  String get achTitleVelocity => 'वेग';

  @override
  String get achDescVelocity => 'एक गेम में इन-गेम लेवल 15 तक पहुँचें';

  @override
  String get achTitleMachSpeed => 'माक स्पीड';

  @override
  String get achDescMachSpeed => 'एक गेम में इन-गेम लेवल 20 तक पहुँचें';

  @override
  String get achTitleCosmicSnake => 'ब्रह्मांडीय साँप';

  @override
  String get achDescCosmicSnake => 'एक गेम में इन-गेम लेवल 25 तक पहुँचें';

  @override
  String get achTitleModeExplorer => 'मोड खोजी';

  @override
  String get achDescModeExplorer => '3 अलग-अलग मोड में कम से कम एक गेम खेलें';

  @override
  String get achTitleAllModePlayer => 'हर मोड का खिलाड़ी';

  @override
  String get achDescAllModePlayer => 'हर मोड में कम से कम एक गेम खेलें (8 मोड)';

  @override
  String get achTitleNightOwl => 'रात का उल्लू';

  @override
  String get achDescNightOwl => 'आधी रात से सुबह 5 बजे के बीच एक गेम पूरा करें';

  @override
  String get achTitleEarlyBird => 'सुबह का पंछी';

  @override
  String get achDescEarlyBird => 'सुबह 5 से 8 बजे के बीच एक गेम पूरा करें';

  @override
  String get achTitleWeekendWarrior => 'वीकेंड योद्धा';

  @override
  String get achDescWeekendWarrior => 'वीकेंड पर 10 गेम पूरे करें';

  @override
  String get ppuMegaSpeedBoost => 'मेगा स्पीड बूस्ट';

  @override
  String get ppuMegaInvincibility => 'मेगा अजेयता';

  @override
  String get ppuMegaScoreMultiplier => 'मेगा स्कोर गुणक';

  @override
  String get ppuMegaSlowMotion => 'मेगा स्लो मोशन';

  @override
  String get ppuTeleport => 'टेलीपोर्ट';

  @override
  String get ppuSizeReducer => 'आकार घटाने वाला';

  @override
  String get ppuScoreShield => 'स्कोर कवच';

  @override
  String get ppuComboMultiplier => 'कॉम्बो गुणक';

  @override
  String get ppuTimeWarp => 'टाइम वार्प';

  @override
  String get ppuMagneticFood => 'चुंबकीय खाना';

  @override
  String get ppuGhostMode => 'भूत मोड';

  @override
  String get ppuDoubleTrouble => 'दोहरी मुसीबत';

  @override
  String get ppuLuckyCharm => 'भाग्यशाली ताबीज़';

  @override
  String get ppuPowerSurge => 'पावर सर्ज';

  @override
  String get bundleMegaPack => 'मेगा पावर पैक';

  @override
  String get bundleMegaPackDesc => 'क्लासिक पावर-अप्स के उन्नत संस्करण';

  @override
  String get skinClassic => 'क्लासिक';

  @override
  String get skinGolden => 'सुनहरा साँप';

  @override
  String get skinRainbow => 'इंद्रधनुषी साँप';

  @override
  String get skinGalaxy => 'गैलेक्सी साँप';

  @override
  String get skinDragon => 'ड्रैगन साँप';

  @override
  String get skinElectric => 'बिजली साँप';

  @override
  String get skinFire => 'अग्नि साँप';

  @override
  String get skinIce => 'बर्फ़ीला साँप';

  @override
  String get skinShadow => 'छाया साँप';

  @override
  String get skinNeon => 'नियॉन साँप';

  @override
  String get skinCrystal => 'क्रिस्टल साँप';

  @override
  String get skinCosmic => 'ब्रह्मांडीय साँप';

  @override
  String get skinClassicDesc => 'साँप का मूल रूप';

  @override
  String get skinGoldenDesc => 'हर चाल में चमकता सुनहरा साँप';

  @override
  String get skinRainbowDesc => 'इंद्रधनुष के रंगों में बदलता रंगीन साँप';

  @override
  String get skinGalaxyDesc => 'तारों भरे पैटर्न वाला ब्रह्मांडीय साँप';

  @override
  String get skinDragonDesc => 'रहस्यमयी शक्तियों वाला ड्रैगन-शल्क साँप';

  @override
  String get skinElectricDesc => 'बिजली की ऊर्जा से कड़कता हुआ';

  @override
  String get skinFireDesc => 'आग के पैटर्न से दहकता हुआ';

  @override
  String get skinIceDesc => 'क्रिस्टल प्रभावों वाली जमी हुई सुंदरता';

  @override
  String get skinShadowDesc => 'गहरा और रहस्यमयी छाया साँप';

  @override
  String get skinNeonDesc => 'साइबरपंक नियॉन रोशनी से चमकता';

  @override
  String get skinCrystalDesc =>
      'प्रिज़्मी प्रभावों वाला पारदर्शी क्रिस्टल साँप';

  @override
  String get skinCosmicDesc => 'तारों की धूल से बना साँप';

  @override
  String get trailNone => 'कोई ट्रेल नहीं';

  @override
  String get trailParticle => 'कण ट्रेल';

  @override
  String get trailGlow => 'चमक ट्रेल';

  @override
  String get trailRainbow => 'इंद्रधनुष ट्रेल';

  @override
  String get trailFire => 'अग्नि ट्रेल';

  @override
  String get trailElectric => 'बिजली ट्रेल';

  @override
  String get trailStar => 'तारा ट्रेल';

  @override
  String get trailCosmic => 'ब्रह्मांडीय ट्रेल';

  @override
  String get trailNeon => 'नियॉन ट्रेल';

  @override
  String get trailShadow => 'छाया ट्रेल';

  @override
  String get trailCrystal => 'क्रिस्टल ट्रेल';

  @override
  String get trailDragon => 'ड्रैगन ट्रेल';

  @override
  String get trailNoneDesc => 'बिना किसी ट्रेल का साफ़ साँप';

  @override
  String get trailParticleDesc => 'चमकते कणों की लकीर छोड़ता है';

  @override
  String get trailGlowDesc => 'साँप के पीछे धीरे-धीरे मिटती चमक';

  @override
  String get trailRainbowDesc => 'रंग-बिरंगा इंद्रधनुषी ट्रेल प्रभाव';

  @override
  String get trailFireDesc => 'अंगारों वाली धधकती आग की लकीर';

  @override
  String get trailElectricDesc => 'बिजली के प्रभावों वाला कड़कता ट्रेल';

  @override
  String get trailStarDesc => 'साँप की राह में टिमटिमाते तारे';

  @override
  String get trailCosmicDesc => 'ब्रह्मांडीय धूल और नीहारिका प्रभाव';

  @override
  String get trailNeonDesc => 'साइबरपंक अंदाज़ में चमकीली नियॉन रोशनी';

  @override
  String get trailShadowDesc => 'धुएँदार प्रभावों वाला गहरा छाया ट्रेल';

  @override
  String get trailCrystalDesc => 'धीरे-धीरे मिटते क्रिस्टल के टुकड़े';

  @override
  String get trailDragonDesc => 'रहस्यमयी ड्रैगन की साँस का ट्रेल';

  @override
  String get coinPackSmall => 'स्टार्टर पैक';

  @override
  String get coinPackMedium => 'वैल्यू पैक';

  @override
  String get coinPackLarge => 'प्रीमियम पैक';

  @override
  String get coinPackMega => 'अल्टीमेट पैक';

  @override
  String coinsAmount(Object coins) {
    return '$coins सिक्के';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus बोनस';
  }

  @override
  String get boardSmall => 'छोटा';

  @override
  String get boardClassic => 'क्लासिक';

  @override
  String get boardLarge => 'बड़ा';

  @override
  String get boardHuge => 'विशाल';

  @override
  String get boardEpic => 'महाकाय';

  @override
  String get boardMassive => 'प्रचंड';

  @override
  String get boardUltimate => 'अल्टीमेट';

  @override
  String get boardSmallDesc => 'तेज़ गेम, तंग जगह';

  @override
  String get boardClassicDesc => 'असली स्नेक अनुभव';

  @override
  String get boardLargeDesc => 'बढ़ने के लिए ज़्यादा जगह';

  @override
  String get boardHugeDesc => 'अधिकतम चुनौती और जगह';

  @override
  String get boardEpicDesc => 'उन्नत खिलाड़ियों के लिए बड़ा बोर्ड';

  @override
  String get boardMassiveDesc => 'महाकाव्य गेम्स के लिए विराट बोर्ड';

  @override
  String get boardUltimateDesc => 'सबसे बड़ा संभव बोर्ड';

  @override
  String get crashLabelSkip => 'छोड़ें';

  @override
  String get crashLabelUntilTap => 'टैप होने तक';

  @override
  String get tgmClassic => 'क्लासिक';

  @override
  String get tgmSpeedRun => 'स्पीड रन';

  @override
  String get tgmSurvival => 'सर्वाइवल';

  @override
  String get tgmNoWalls => 'बिना दीवारें';

  @override
  String get tgmPowerUpMadness => 'पावर-अप धमाल';

  @override
  String get tgmPerfectGame => 'परफ़ेक्ट गेम';

  @override
  String get tgmClassicDesc => 'मानक स्नेक गेम नियम';

  @override
  String get tgmSpeedRunDesc => 'गेम की गति तेज़ी से बढ़ती है';

  @override
  String get tgmSurvivalDesc => 'जितना हो सके टिके रहें';

  @override
  String get tgmNoWallsDesc => 'साँप स्क्रीन के किनारों से पार निकल जाता है';

  @override
  String get tgmPowerUpMadnessDesc => 'बार-बार पावर-अप आते हैं';

  @override
  String get tgmPerfectGameDesc => 'कोई ग़लती नहीं - एक टक्कर से गेम ख़त्म';

  @override
  String get ttDaily => 'दैनिक चुनौती';

  @override
  String get ttWeekly => 'साप्ताहिक टूर्नामेंट';

  @override
  String get ttSpecial => 'विशेष इवेंट';

  @override
  String get tsUpcoming => 'आगामी';

  @override
  String get tsActive => 'सक्रिय';

  @override
  String get tsEnded => 'समाप्त';

  @override
  String get cdEasy => 'आसान';

  @override
  String get cdMedium => 'मध्यम';

  @override
  String get cdHard => 'कठिन';

  @override
  String get usOnline => 'ऑनलाइन';

  @override
  String get usOffline => 'ऑफ़लाइन';

  @override
  String get usPlaying => 'खेल रहे हैं';

  @override
  String get bprXpBoost => 'XP बूस्ट';

  @override
  String get bprCoins => 'सिक्के';

  @override
  String get bprTheme => 'थीम';

  @override
  String get bprSkin => 'साँप स्किन';

  @override
  String get bprTrail => 'ट्रेल इफ़ेक्ट';

  @override
  String get bprPowerUp => 'पावर-अप';

  @override
  String get bprTournamentEntry => 'टूर्नामेंट प्रवेश';

  @override
  String get bprTitle => 'खिलाड़ी उपाधि';

  @override
  String get bprAvatar => 'अवतार';

  @override
  String get bprSpecial => 'विशेष इनाम';

  @override
  String get bprnStarDust => 'तारों की धूल';

  @override
  String get bprnEnergyPack => 'ऊर्जा पैक';

  @override
  String get bprnBronzeEntry => 'कांस्य प्रवेश';

  @override
  String get bprnSilverEntry => 'रजत प्रवेश';

  @override
  String get bprnStargazer => 'तारों का प्रेमी';

  @override
  String get bprnVoyager => 'यात्री';

  @override
  String get bprnNebulaTheme => 'नीहारिका थीम';

  @override
  String get bprnStardustTrail => 'तारों की धूल ट्रेल';

  @override
  String get bprnLegendaryCrate => 'पौराणिक संदूक';

  @override
  String get bprnMegaXp => 'मेगा XP';

  @override
  String get bprnCosmicCharge => 'ब्रह्मांडीय चार्ज';

  @override
  String get bprnNovaBurst => 'नोवा विस्फोट';

  @override
  String get bprnGalaxySkin => 'गैलेक्सी स्किन';

  @override
  String get bprnCrystalSerpent => 'क्रिस्टल सर्प';

  @override
  String get bprnPlasmaWake => 'प्लाज़्मा लहर';

  @override
  String get bprnCosmicAura => 'ब्रह्मांडीय आभा';

  @override
  String get bprnCyberpunkTheme => 'साइबरपंक थीम';

  @override
  String get bprnCrystalTheme => 'क्रिस्टल थीम';

  @override
  String get bprnSeasonTrophy => 'सीज़न ट्रॉफ़ी';

  @override
  String get bprnCosmicCrown => 'ब्रह्मांडीय मुकुट';

  @override
  String get bprnCosmicLegend => 'ब्रह्मांडीय किंवदंती';

  @override
  String get bprnStarCommander => 'स्टार कमांडर';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity सिक्के';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'मुफ़्त $type इनाम';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'विशेष प्रीमियम $type इनाम';
  }

  @override
  String get insHowToPlay => 'कैसे खेलें';

  @override
  String get insObjective => 'लक्ष्य';

  @override
  String get insObjectiveBody =>
      'बढ़ने के लिए खाओ। दीवार या अपना ही शरीर रन खत्म कर देता है, और जितनी देर टिकोगे साँप उतना तेज़ होगा।';

  @override
  String get insControls => 'नियंत्रण';

  @override
  String get insSwipeUp => 'ऊपर स्वाइप ↑';

  @override
  String get insSwipeUpDesc => 'साँप को ऊपर ले जाएँ';

  @override
  String get insSwipeDown => 'नीचे स्वाइप ↓';

  @override
  String get insSwipeDownDesc => 'साँप को नीचे ले जाएँ';

  @override
  String get insSwipeLeft => 'बाएँ स्वाइप ←';

  @override
  String get insSwipeLeftDesc => 'साँप को बाएँ ले जाएँ';

  @override
  String get insSwipeRight => 'दाएँ स्वाइप →';

  @override
  String get insSwipeRightDesc => 'साँप को दाएँ ले जाएँ';

  @override
  String get insArrowKeys => 'ऐरो कुंजियाँ';

  @override
  String get insArrowKeysDesc => 'दिशा बदलें';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'दिशा बदलें';

  @override
  String get insSpacebar => 'स्पेसबार';

  @override
  String get insSpacebarDesc => 'गेम रोकें/जारी रखें';

  @override
  String get insFoodTypes => 'खाने के प्रकार';

  @override
  String get insNormalFood => 'सामान्य खाना';

  @override
  String get insBonusFood => 'बोनस खाना';

  @override
  String get insSpecialFood => 'ख़ास खाना';

  @override
  String get insRules => 'नियम';

  @override
  String get insRule1 => 'बढ़ने और अंक पाने के लिए खाओ।';

  @override
  String get insRule2 => 'साँप बढ़ने और लेवल ऊपर जाने पर तेज़ होता है।';

  @override
  String get insRule3 => 'दीवार या अपने शरीर से टकराने पर रन खत्म।';

  @override
  String get insRule4 => 'यू-टर्न नहीं: साँप उल्टा अपने ऊपर नहीं मुड़ सकता।';

  @override
  String get insRule5 =>
      'टकरा गए? गेम ओवर स्क्रीन पर फिर जिएँ आपको वापस लाता है: समय खत्म होने से पहले छोटा विज्ञापन देखें या सिक्के दें।';

  @override
  String get insProTips => 'प्रो टिप्स';

  @override
  String get insTip1 => 'शुरू में किनारों के पास रहो और बीच की जगह खाली रखो।';

  @override
  String get insTip2 => 'एक नहीं, दो मोड़ आगे की सोचो।';

  @override
  String get insTip3 => 'तंग जगह से निकलने के लिए स्लो मोशन का इस्तेमाल करो।';

  @override
  String get insTip4 => 'लगातार खाओ: ×3 कॉम्बो हर खाने को तिगुना कर देता है।';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return '$coins सिक्के और $xp XP मिले!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return '$coins सिक्के मिले!';
  }

  @override
  String get dchWatchTo2x => 'देखें और 2× पाएँ';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 दोगुना! +$coins बोनस सिक्के!';
  }

  @override
  String get dchAllCompleteTitle => 'सारी चुनौतियाँ पूरी!';

  @override
  String get dchBonusClaimed => 'बोनस इनाम मिल गया';

  @override
  String get dchBonusPending => 'बोनस इनाम बाकी — कोई भी चुनौती क्लेम करें';

  @override
  String get dchCheckBack => 'नई दैनिक चुनौतियों के लिए बाद में देखें!';

  @override
  String get dchAbout => 'दैनिक चुनौतियों के बारे में';

  @override
  String get dchAbout1 => 'हर दिन आधी रात को नई चुनौतियाँ';

  @override
  String get dchAbout2 => 'चुनौतियाँ पूरी कर सिक्के कमाएँ';

  @override
  String get dchAbout3 => 'XP पाकर अपनी प्रोफ़ाइल का लेवल बढ़ाएँ';

  @override
  String get dchAbout4 => 'तीनों पूरी करें और बोनस इनाम पाएँ!';

  @override
  String get dchAllBonusTitle => 'सभी चुनौतियों का बोनस';

  @override
  String get dchAllBonusDesc => 'आज की हर दैनिक चुनौती पूरी की।';

  @override
  String get wqNoQuests => 'अभी कोई साप्ताहिक क्वेस्ट नहीं — सोमवार को देखें';

  @override
  String get wqTitle => 'साप्ताहिक क्वेस्ट';

  @override
  String get rvNotFound => 'रिप्ले नहीं मिला';

  @override
  String get rvLoadFailed => 'रिप्ले लोड नहीं हो सका';

  @override
  String get rvLoadingTitle => 'रिप्ले लोड हो रहा है...';

  @override
  String get rvLoading => 'रिप्ले लोड हो रहा है...';

  @override
  String get rvGoBack => 'वापस जाएँ';

  @override
  String get rvScore => 'स्कोर';

  @override
  String get rvLevel => 'लेवल';

  @override
  String get rvFrame => 'फ़्रेम';

  @override
  String get rvTime => 'समय';

  @override
  String get rvNoFrameData => 'फ़्रेम डेटा नहीं है';

  @override
  String get rvSpeedLabel => 'गति: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 $type खाना खाया';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ $type पावर-अप लिया';
  }

  @override
  String get unEmpty => 'यूज़रनेम खाली नहीं हो सकता';

  @override
  String get unSetFailed => 'यूज़रनेम सेट नहीं हो सका';

  @override
  String get unPickTitle => 'अपना यूज़रनेम चुनें';

  @override
  String get unPickBody =>
      'लीडरबोर्ड पर आप इसी नाम से दिखेंगे। हमने आपके लिए एक चुन लिया है — रखें या बदल लें।';

  @override
  String get unLabel => 'यूज़रनेम';

  @override
  String get unSaving => 'सहेजा जा रहा है...';

  @override
  String get unContinue => 'जारी रखें';

  @override
  String get unChangeAnytime => 'इसे आप कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String unMinLength(Object min) {
    return 'यूज़रनेम कम से कम $min अक्षरों का होना चाहिए';
  }

  @override
  String unMaxLength(Object max) {
    return 'यूज़रनेम ज़्यादा से ज़्यादा $max अक्षरों का हो सकता है';
  }

  @override
  String get unPattern =>
      'यूज़रनेम अक्षर से शुरू हो और उसमें सिर्फ़ अक्षर, अंक और अंडरस्कोर हों';

  @override
  String get unReserved => 'यह यूज़रनेम आरक्षित है और इस्तेमाल नहीं हो सकता';

  @override
  String get unTaken => 'यह यूज़रनेम पहले से लिया जा चुका है';

  @override
  String get unUpdateFailed => 'यूज़रनेम अपडेट नहीं हो सका';

  @override
  String pcVersionLine(Object version) {
    return 'संस्करण $version · कृपया पढ़कर स्वीकार करें';
  }

  @override
  String get pcTabPrivacy => 'गोपनीयता नीति';

  @override
  String get pcTabTerms => 'उपयोग की शर्तें';

  @override
  String get pcAgree =>
      'मैंने अपडेट की गई गोपनीयता नीति और उपयोग की शर्तें पढ़ी हैं और उनसे सहमत हूँ';

  @override
  String get pcContinue => 'जारी रखें';

  @override
  String lgAvailableAt(Object url) {
    return 'यह दस्तावेज़ $url पर उपलब्ध है।';
  }

  @override
  String get lgUnavailable =>
      'यह दस्तावेज़ अभी उपलब्ध नहीं है। कृपया बाद में कोशिश करें।';

  @override
  String get auTitle => 'ख़रीदारी के लिए साइन अप करें';

  @override
  String get auBody =>
      'गेस्ट अकाउंट खेल सकते हैं और प्रगति लोकल में सेव कर सकते हैं, पर खरीदारी या सब्सक्रिप्शन नहीं कर सकते। खरीदारी अनलॉक करने के लिए अकाउंट लिंक करें — आपके मौजूदा सिक्के, कॉस्मेटिक्स और हाई स्कोर जुड़े रहेंगे।';

  @override
  String get auSignInTitle => 'अपनी प्रगति सहेजें';

  @override
  String get auSignInBody =>
      'अपने सिक्के, कॉस्मेटिक्स और हाई स्कोर सुरक्षित रखने और किसी भी डिवाइस पर खेलने के लिए खाता जोड़ें। अभी का कुछ भी नहीं खोएगा।';

  @override
  String get auApple => 'Apple के साथ जारी रखें';

  @override
  String get auAppleSub =>
      'अपनी Apple ID से साइन इन करें। आपका ईमेल निजी रह सकता है।';

  @override
  String get auGoogle => 'Google से जारी रखें';

  @override
  String get auGoogleSub =>
      'सबसे तेज़ तरीका। अपने Google खाते से साइन इन करें।';

  @override
  String get auLinked => 'खाता जुड़ गया। अब आप ख़रीदारी कर सकते हैं।';

  @override
  String get auEmail => 'ईमेल खाता बनाएँ';

  @override
  String get auEmailSub =>
      'कोई भी ईमेल और अपना पासवर्ड चुनें। किसी भी डिवाइस पर वापस पाएँ।';

  @override
  String get auNotNow => 'अभी नहीं';

  @override
  String get auErrCredentialInUse =>
      'यह क्रेडेंशियल पहले से दूसरे खाते से जुड़ा है। उसी से साइन इन करने की कोशिश करें।';

  @override
  String get auErrAlreadyLinked => 'यह खाता पहले से जुड़ा हुआ है।';

  @override
  String get auErrRequiresRecentLogin =>
      'सुरक्षा के लिए, जोड़ने से पहले दोबारा साइन इन करें।';

  @override
  String get auErrNetwork => 'नेटवर्क त्रुटि। अपना कनेक्शन जाँचें।';

  @override
  String get auErrGeneric => 'जोड़ना विफल रहा। कृपया फिर कोशिश करें।';

  @override
  String get sroSettingUpTitle => 'आपका खाता तैयार हो रहा है…';

  @override
  String get sroSettingUpBody =>
      'आपके पहले सत्र की तैयारी हो रही है। यह सिर्फ़ एक बार होता है।';

  @override
  String get sroLoadingTitle => 'आपका पिछला डेटा लोड हो रहा है…';

  @override
  String get sroLoadingBody =>
      'क्लाउड से आपके आँकड़े, उपलब्धियाँ, सिक्के और अनलॉक लाए जा रहे हैं।';

  @override
  String get sroRestoringTitle => 'आपकी प्रगति बहाल हो रही है…';

  @override
  String get sroRestoringBody =>
      'सब कुछ इस डिवाइस पर लागू हो रहा है। ऐप बंद न करें।';

  @override
  String get sroDoneTitle => 'सब तैयार!';

  @override
  String get sroDoneBody => 'आपकी प्रगति बहाल हो गई है।';

  @override
  String get sroFailedTitle => 'आपका डेटा बहाल नहीं हो सका';

  @override
  String get sroFailedBody =>
      'अभी क्लाउड से संपर्क नहीं हो पाया। इंटरनेट कनेक्शन जाँचकर फिर कोशिश करें। आप बिना बहाल किए भी जारी रख सकते हैं — अगली बार ऐप खोलने पर हम फिर कोशिश करेंगे।';

  @override
  String get sroTryAgain => 'फिर कोशिश करें';

  @override
  String get sroContinueAnyway => 'फिर भी जारी रखें';

  @override
  String get ssiOfflinePending => 'ऑफ़लाइन - कनेक्ट होने पर बदलाव सिंक होंगे';

  @override
  String get ssiSyncing => 'सिंक हो रहा है...';

  @override
  String get ssiAllSynced => 'सारा डेटा सिंक हो गया';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम सिंक नहीं हो सके',
      one: '1 आइटम सिंक नहीं हो सका',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम सिंक बाकी',
      one: '1 आइटम सिंक बाकी',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'ऑफ़लाइन';

  @override
  String get rvoLoadingAd => 'विज्ञापन लोड हो रहा है…';

  @override
  String get tbTimesUp => 'समय समाप्त!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'जारी रखें · $seconds से.';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'विज्ञापन देखें — +$seconds से.';
  }

  @override
  String get tbEndRun => 'रन ख़त्म करें';

  @override
  String get dbTitle => 'दैनिक बोनस';

  @override
  String get dbClaimToday => 'अपना दैनिक इनाम लें!';

  @override
  String get dbComeBack => 'कल फिर आएँ!';

  @override
  String dbDayChip(Object day) {
    return 'दिन $day';
  }

  @override
  String get dbTodaysReward => 'आज का इनाम';

  @override
  String get dbAlreadyClaimed => 'आज ले लिया गया';

  @override
  String get dbClaim => 'इनाम लें';

  @override
  String get dbClaim2x => '2× लें — विज्ञापन देखें';

  @override
  String get npPrimerTitle => 'कुछ न छूटे!';

  @override
  String get npPrimerBody =>
      'हम दिन में बस एक-दो सूचनाएँ भेजते हैं — आपकी दैनिक चुनौती की याद और ख़ास इवेंट।\n\nस्पैम नहीं, वादा। 🐍';

  @override
  String get npMaybeLater => 'शायद बाद में';

  @override
  String get npAllSet => '🎉 सब सेट!';

  @override
  String get npTurnOn => 'चालू करें';

  @override
  String get npSoftTitle => 'जुड़े रहना चाहेंगे?';

  @override
  String get npSoftBody =>
      'सूचनाएँ चालू करें और हम आपको दैनिक चुनौतियों और स्ट्रीक की याद दिलाएँगे — साथ ही मुफ़्त प्रीमियम गिवअवे और ख़ास इवेंट जैसी बड़ी बातें भी।\n\nदिन में बस एक-दो, कोई स्पैम नहीं। 🐍';

  @override
  String get npNotNow => 'अभी नहीं';

  @override
  String get npEnable => 'सूचनाएँ चालू करें';

  @override
  String get aroUnlocked => 'उपलब्धि अनलॉक हुई';

  @override
  String get aroTapToContinue => 'जारी रखने के लिए टैप करें';

  @override
  String get aroSkip => 'छोड़ें';

  @override
  String aroSkipCount(Object count) {
    return 'छोड़ें ($count)';
  }

  @override
  String get luLevelUp => 'लेवल अप!';

  @override
  String luReached(Object level) {
    return 'आप लेवल $level पर पहुँचे';
  }

  @override
  String get luNice => 'बढ़िया';

  @override
  String get cfTapContinue => 'जारी रखने के लिए कहीं भी टैप करें';

  @override
  String get cfTapSkip => 'छोड़ने के लिए कहीं भी टैप करें';

  @override
  String get xgTitle => 'गेम छोड़ें?';

  @override
  String get xgBody =>
      'क्या आप वाक़ई बाहर निकलना चाहते हैं? आपकी मौजूदा प्रगति खो जाएगी।';

  @override
  String get xgExit => 'बाहर निकलें';

  @override
  String get rgTitle => 'गेम फिर से शुरू करें?';

  @override
  String get rgBody =>
      'क्या आप वाक़ई नए सिरे से शुरू करना चाहते हैं? आपका मौजूदा राउंड खत्म हो जाएगा।';

  @override
  String get rgRestart => 'फिर से शुरू करें';

  @override
  String get ccTitle => 'आप कैसे खेलना चाहेंगे?';

  @override
  String get ccBody =>
      'एक चुनें — इसे आप कभी भी सेटिंग्स → नियंत्रण में बदल सकते हैं।';

  @override
  String get ccSwipe => 'स्वाइप इशारे';

  @override
  String get ccSwipeSub => 'मुड़ने के लिए बोर्ड पर कहीं भी स्वाइप करें।';

  @override
  String get ccDpad => 'D-पैड नियंत्रण';

  @override
  String get ccDpadSub => 'स्क्रीन पर दिशा बटन।';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins सिक्के आपके वॉलेट में जुड़े!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'विज्ञापन देखें — +$coins सिक्के';
  }

  @override
  String get rcNoAd => 'अभी कोई विज्ञापन उपलब्ध नहीं';

  @override
  String get raOptIn => 'चुनें — देखकर कमाएँ';

  @override
  String get compassSemantics => 'स्वाइप दिशा संकेतक';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 दैनिक बोनस दोगुना — +$coins बोनस सिक्के!';
  }

  @override
  String get nsNewNotification => 'आपके लिए एक नई सूचना है';

  @override
  String get nsAchievementUnlocked => '🏆 उपलब्धि अनलॉक हुई!';

  @override
  String get nsDailyReminderTitle => '🐍 Snake Classic खेलने का समय!';

  @override
  String get nsDailyReminderBody =>
      'अपनी दैनिक चुनौती पूरी करें और लीडरबोर्ड पर चढ़ें!';

  @override
  String get mpErrMatchmaking => 'मैचमेकिंग विफल रही। कृपया फिर कोशिश करें।';

  @override
  String get mpErrCreateFailed => 'गेम नहीं बन सका';

  @override
  String get mpErrJoinFailed =>
      'गेम में शामिल नहीं हो सके। गेम भरा हो सकता है या मौजूद नहीं है।';

  @override
  String get mpErrReadyFailed => 'तैयार स्थिति अपडेट नहीं हो सकी';

  @override
  String get mpErrStartFailed => 'गेम शुरू नहीं हो सका';

  @override
  String get mpErrStartTimeout =>
      'गेम शुरू करने में समय समाप्त। कृपया फिर कोशिश करें।';

  @override
  String get mpErrReconnectFailed => 'मैच से दोबारा नहीं जुड़ सके।';

  @override
  String get mpErrConnectionLost =>
      'कनेक्शन टूट गया — मैच फिर शुरू नहीं हो सका।';

  @override
  String get mpErrMatchEndedAway => 'आपकी गैरमौजूदगी में मैच ख़त्म हो गया।';

  @override
  String get mpErrWaitingReady => 'सभी खिलाड़ियों के तैयार होने का इंतज़ार';

  @override
  String get mpErrOnlyHost => 'सिर्फ़ होस्ट ही गेम शुरू कर सकता है';

  @override
  String get mpErrSessionExpired =>
      'गेम सत्र समाप्त हो गया। कृपया नया गेम बनाएँ';

  @override
  String get mpErrAlreadyStarted => 'यह गेम पहले ही शुरू हो चुका है';

  @override
  String get mpErrNeedTwoPlayers => 'मैच में ठीक 2 खिलाड़ी चाहिए';

  @override
  String get mpErrSignIn => 'मल्टीप्लेयर खेलने के लिए साइन इन करें';

  @override
  String get mpErrReconnectExpired => 'दोबारा जुड़ने का समय समाप्त';

  @override
  String get mpErrCheckInternet => 'कनेक्शन टूट गया। कृपया अपना इंटरनेट जाँचें';

  @override
  String get mpErrUnableJoin =>
      'रूम में शामिल नहीं हो सके। कृपया फिर कोशिश करें';

  @override
  String get mpErrGeneric => 'कुछ गड़बड़ हो गई। कृपया फिर कोशिश करें';

  @override
  String stDurSeconds(Object s) {
    return '$s से.';
  }

  @override
  String stDurMinutes(Object m) {
    return '$m मि.';
  }

  @override
  String stDurHours(Object h) {
    return '$h घं.';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '$m मि. $s से.';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '$h घं. $m मि.';
  }

  @override
  String wqClaimable(Object count) {
    return '$count लेने बाकी';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins सिक्के, +$xp BP XP';
  }

  @override
  String get insPoints10 => '10 अंक';

  @override
  String get insPoints25 => '25 अंक';

  @override
  String get insPoints50 => '50 अंक';

  @override
  String get unRules =>
      '• 3-20 अक्षर\n• अक्षर से शुरू होना चाहिए\n• सिर्फ़ अक्षर, अंक और अंडरस्कोर';

  @override
  String get dcTitleScoreEasy => 'शुरुआती स्कोर';

  @override
  String get dcTitleScoreMedium => 'कुशल खिलाड़ी';

  @override
  String get dcTitleScoreHard => 'स्कोर मास्टर';

  @override
  String get dcTitleFoodEasy => 'भूखा साँप';

  @override
  String get dcTitleFoodMedium => 'दावत मोड';

  @override
  String get dcTitleFoodHard => 'कभी न भरने वाला';

  @override
  String get dcTitleSurvivalEasy => 'उत्तरजीवी';

  @override
  String get dcTitleSurvivalMedium => 'सहनशक्ति';

  @override
  String get dcTitleSurvivalHard => 'अमर';

  @override
  String get dcTitleGamesEasy => 'आरामपसंद खिलाड़ी';

  @override
  String get dcTitleGamesMedium => 'समर्पित';

  @override
  String get dcTitleGamesHard => 'साँप का दीवाना';

  @override
  String get dcTitleModeEasy => 'क्लासिक प्रेमी';

  @override
  String get dcTitleModeMedium => 'ज़ेन मास्टर';

  @override
  String get dcTitleModeHard => 'रफ़्तार का दानव';

  @override
  String dcDescScore(Object target) {
    return 'एक ही गेम में कम से कम $target अंक बनाएँ';
  }

  @override
  String dcDescFood(Object target) {
    return 'आज $target खाने खाएँ';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'एक ही गेम में $target सेकंड टिकें';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'आज $target गेम खेलें',
      one: 'आज 1 गेम खेलें',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'आपके सिक्कों में जुड़ गए · खेलते रहिए';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$mode में $target गेम खेलें',
      one: '$mode में 1 गेम खेलें',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'हफ़्ते की शुरुआत';

  @override
  String get wqTitleScoreMedium => 'तेज़ होते रिफ़्लेक्स';

  @override
  String get wqTitleScoreHard => 'स्कोर चैंपियन';

  @override
  String get wqTitleFoodEasy => 'हफ़्ते का नाश्ता';

  @override
  String get wqTitleFoodMedium => 'पेटू';

  @override
  String get wqTitleFoodHard => 'अथाह पेट';

  @override
  String get wqTitleGamesEasy => 'हफ़्ते में पाँच';

  @override
  String get wqTitleGamesMedium => 'आदत बन गई';

  @override
  String get wqTitleGamesHard => 'मैराथन खिलाड़ी';

  @override
  String get wqTitleSurvivalEasy => 'दो मिनट की रेंगन';

  @override
  String get wqTitleSurvivalMedium => 'पाँच मिनट की रेंगन';

  @override
  String get wqTitleSurvivalHard => 'दस मिनट की रेंगन';

  @override
  String get wqTitleTournament => 'टूर्नामेंट का नियमित';

  @override
  String get wqTitleDailyEasy => 'रोज़ का काम';

  @override
  String get wqTitleDailyMedium => 'रोज़ का माहिर';

  @override
  String wqDescScore(Object target) {
    return 'एक ही गेम में $target अंक बनाएँ';
  }

  @override
  String wqDescFood(Object target) {
    return 'इस हफ़्ते $target खाने खाएँ';
  }

  @override
  String wqDescGames(Object target) {
    return 'इस हफ़्ते $target गेम खेलें';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'एक ही गेम में $target सेकंड टिकें';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: '$target टूर्नामेंट गेम खेलें',
      one: '1 टूर्नामेंट गेम खेलें',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'इस हफ़्ते $target दैनिक चुनौतियाँ पूरी करें';
  }

  @override
  String tnNameDaily(Object date) {
    return 'दैनिक चुनौती - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'साप्ताहिक चैंपियनशिप - सप्ताह $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'मासिक ग्रैंड प्रिक्स - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'आज की 24 घंटे की चुनौती में सबसे ऊँचे स्कोर के लिए भिड़ें! शीर्ष खिलाड़ी सिक्के और शोहरत जीतते हैं।';

  @override
  String get tnDescWeekly =>
      'हफ़्ते का सबसे बड़ा मुक़ाबला! बड़े इनामों के लिए बेहतरीन खिलाड़ियों से टकराएँ।';

  @override
  String get tnDescMonthly =>
      'महीने का सबसे बड़ा टूर्नामेंट! साबित करें कि आप ही असली स्नेक मास्टर हैं।';

  @override
  String tnRewardRank(Object rank) {
    return 'रैंक $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'रैंक $rank के लिए सिक्कों का इनाम';
  }

  @override
  String get achTitleScore1500 => 'रफ़्तार पकड़ी';

  @override
  String get achDescScore1500 => 'एक ही गेम में 1,500 अंक बनाएँ';

  @override
  String get achTitleScore3000 => 'जोश में';

  @override
  String get achDescScore3000 => 'एक ही गेम में 3,000 अंक बनाएँ';

  @override
  String get achTitleScore7500 => 'अथक';

  @override
  String get achDescScore7500 => 'एक ही गेम में 7,500 अंक बनाएँ';

  @override
  String get achTitleScore15000 => 'शिखर शिकारी';

  @override
  String get achDescScore15000 => 'एक ही गेम में 15,000 अंक बनाएँ';

  @override
  String get achTitleScore35000 => 'मशीनी दिमाग़';

  @override
  String get achDescScore35000 => 'एक ही गेम में 35,000 अंक बनाएँ';

  @override
  String get achTitleScore75000 => 'इंसानी हद से परे';

  @override
  String get achDescScore75000 => 'एक ही गेम में 75,000 अंक बनाएँ';

  @override
  String get achTitleScore250000 => 'चौथाई मिलियन';

  @override
  String get achDescScore250000 => 'एक ही गेम में 250,000 अंक बनाएँ';

  @override
  String get achTitleBeyondTime => 'समय से परे';

  @override
  String get achDescBeyondTime => 'एक ही गेम में 45 मिनट टिकें';

  @override
  String get achTitleHourbound => 'पूरा घंटा';

  @override
  String get achDescHourbound => 'एक ही गेम में पूरा एक घंटा टिकें';

  @override
  String get achTitleSnakeDevotee => 'साँप का भक्त';

  @override
  String get achDescSnakeDevotee => '2,500 गेम खेलें';

  @override
  String get achTitleTenThousandClub => 'दस हज़ार क्लब';

  @override
  String get achDescTenThousandClub => '10,000 गेम खेलें';

  @override
  String get achTitleZenVeteran => 'ज़ेन अनुभवी';

  @override
  String get achDescZenVeteran => '100 ज़ेन गेम पूरे करें';

  @override
  String get achTitleSpeedVeteran => 'स्पीड अनुभवी';

  @override
  String get achDescSpeedVeteran => '100 स्पीड चैलेंज गेम पूरे करें';

  @override
  String get achTitleMultifoodVeteran => 'मल्टीफ़ूड अनुभवी';

  @override
  String get achDescMultifoodVeteran => '100 मल्टीफ़ूड गेम पूरे करें';

  @override
  String get achTitleTimeattackVeteran => 'टाइमअटैक अनुभवी';

  @override
  String get achDescTimeattackVeteran => '100 टाइमअटैक गेम पूरे करें';

  @override
  String get achTitleSurvivalVeteran => 'सर्वाइवल अनुभवी';

  @override
  String get achDescSurvivalVeteran => '100 सर्वाइवल गेम पूरे करें';

  @override
  String get achTitlePumInitiate => 'धमाल शुरुआती';

  @override
  String get achDescPumInitiate => '10 पावर-अप धमाल गेम पूरे करें';

  @override
  String get achTitlePumVeteran => 'धमाल अनुभवी';

  @override
  String get achDescPumVeteran => '100 पावर-अप धमाल गेम पूरे करें';

  @override
  String get achTitlePerfectInitiate => 'शुद्धतावादी';

  @override
  String get achDescPerfectInitiate => '10 परफ़ेक्ट गेम रन पूरे करें';

  @override
  String get achTitlePerfectVeteran => 'अनुशासन';

  @override
  String get achDescPerfectVeteran => '100 परफ़ेक्ट गेम रन पूरे करें';

  @override
  String get achTitleZen10000 => 'ज़ेन उफान';

  @override
  String get achDescZen10000 => 'ज़ेन मोड में 10,000 अंक बनाएँ';

  @override
  String get achTitleSpeed5000 => 'धुंधली रफ़्तार';

  @override
  String get achDescSpeed5000 => 'स्पीड चैलेंज में 5,000 अंक बनाएँ';

  @override
  String get achTitleMultifood10000 => 'अनंत बुफ़े';

  @override
  String get achDescMultifood10000 => 'मल्टीफ़ूड में 10,000 अंक बनाएँ';

  @override
  String get achTitleTimeattack5000 => 'घड़ी से रेस';

  @override
  String get achDescTimeattack5000 => 'टाइमअटैक में 5,000 अंक बनाएँ';

  @override
  String get achTitlePum2000 => 'चार्ज्ड अप';

  @override
  String get achDescPum2000 => 'पावर-अप धमाल में 2,000 अंक बनाएँ';

  @override
  String get achTitlePerfect1000 => 'बेदाग़ दौड़';

  @override
  String get achDescPerfect1000 => 'परफ़ेक्ट गेम मोड में 1,000 अंक बनाएँ';

  @override
  String get achTitleComboSingularity => 'कॉम्बो सिंगुलैरिटी';

  @override
  String get achDescComboSingularity => 'एक ही गेम में 200x कॉम्बो लगाएँ';

  @override
  String get achTitleWorldSerpent => 'विश्व सर्प';

  @override
  String get achDescWorldSerpent => 'साँप को 750 लंबाई तक बढ़ाएँ';

  @override
  String get achTitleLightspeed => 'प्रकाश गति';

  @override
  String get achDescLightspeed => 'एक गेम में इन-गेम लेवल 30 तक पहुँचें';

  @override
  String get achTitlePowerOverwhelming => 'अपार शक्ति';

  @override
  String get achDescPowerOverwhelming => 'कुल 5,000 पावर-अप इकट्ठा करें';

  @override
  String get achTitleGreedIsGood => 'लालच अच्छा है';

  @override
  String get achDescGreedIsGood => '25 स्कोर गुणक पावर-अप इकट्ठा करें';

  @override
  String get achTitleTimeBender => 'समय को मोड़ने वाला';

  @override
  String get achDescTimeBender => '25 स्लो मोशन पावर-अप इकट्ठा करें';

  @override
  String get achTitleGastronome => 'महाभोजी';

  @override
  String get achDescGastronome => 'कुल 100,000 खाने खाएँ';

  @override
  String get achTitleLivingLegend => 'जीवित किंवदंती';

  @override
  String get achDescLivingLegend => 'कुल 50,000,000 अंक जमा करें';

  @override
  String get achTitlePerpetualMotion => 'अनवरत गति';

  @override
  String get achDescPerpetualMotion => '50 गेम की लड़ी (हर गेम 30 सेकंड+)';

  @override
  String get achTitleImmaculate => 'निष्कलंक';

  @override
  String get achDescImmaculate => '100 परफ़ेक्ट गेम पूरे करें';

  @override
  String get achTitleFortnightFaithful => 'पखवाड़े का पक्का';

  @override
  String get achDescFortnightFaithful => 'लगातार 14 दिन खेलें';

  @override
  String get achTitleSteadySnake => 'स्थिर साँप';

  @override
  String get achDescSteadySnake => '100 गेम में 30+ सेकंड टिकें';

  @override
  String get achTitleMarathonMonth => 'मैराथन जज़्बा';

  @override
  String get achDescMarathonMonth => '1,000 गेम में 30+ सेकंड टिकें';

  @override
  String get achTitleLunchtimeLegend => 'दोपहर का उस्ताद';

  @override
  String get achDescLunchtimeLegend =>
      'दोपहर 12 से 2 बजे के बीच एक गेम पूरा करें';

  @override
  String get achTitleVersusFirstWin => 'विरोधी हिल गया';

  @override
  String get achDescVersusFirstWin => 'अपना पहला Versus मैच जीतें';

  @override
  String get achTitleVersusWins10 => 'पक्का मुकाबलेबाज़';

  @override
  String get achDescVersusWins10 => '10 Versus मैच जीतें';

  @override
  String get achTitleVersusWins50 => 'अखाड़े का चैंपियन';

  @override
  String get achDescVersusWins50 => '50 Versus मैच जीतें';

  @override
  String get achTitleVersusHouse5 => 'घर का मेहमान';

  @override
  String get achDescVersusHouse5 => 'घर के साँप को 5 बार हराएँ';

  @override
  String get achTitleVersusBeatExpert => 'घर के नियम';

  @override
  String get achDescVersusBeatExpert => 'घर के साँप को उसकी पूरी ताकत पर हराएँ';

  @override
  String get achTitleVersusHumanWin => 'बराबर का मुकाबला';

  @override
  String get achDescVersusHumanWin => 'Versus में किसी असली खिलाड़ी को हराएँ';

  @override
  String get achTitleVersusBlowout => 'करारी हार';

  @override
  String get achDescVersusBlowout => 'Versus मैच 50 या ज़्यादा अंकों से जीतें';

  @override
  String get achTitleCloseCall => 'बाल-बाल बचे';

  @override
  String get achDescCloseCall => 'आखिरी पल में टक्कर से बचें';

  @override
  String get achTitleCloseCall25 => 'बिल्ली जैसी फुर्ती';

  @override
  String get achDescCloseCall25 => 'आखिरी पल में 25 टक्करों से बचें';

  @override
  String get achTitleCloseCall100 => 'नौ जानें';

  @override
  String get achDescCloseCall100 => 'आखिरी पल में 100 टक्करों से बचें';

  @override
  String get achTitleDoubleEscape => 'दोहरा बचाव';

  @override
  String get achDescDoubleEscape => 'एक गेम में आखिरी पल में 2 टक्करों से बचें';

  @override
  String get achTitleThemeCollector3 => 'इंटीरियर डिज़ाइनर';

  @override
  String get achDescThemeCollector3 => '3 प्रीमियम थीम के मालिक बनें';

  @override
  String get achTitleThemeCollector6 => 'गैलरी के मालिक';

  @override
  String get achDescThemeCollector6 => '6 प्रीमियम थीम के मालिक बनें';

  @override
  String get achTitleDressedUp => 'सज-धज कर';

  @override
  String get achDescDressedUp => 'स्किन और ट्रेल लगाकर एक गेम पूरा करें';

  @override
  String get achTitleSeasonalStyle => 'मौसमी अंदाज़';

  @override
  String get achDescSeasonalStyle => 'सीमित समय की थीम में एक गेम पूरा करें';

  @override
  String get achTitleSeasonTier10 => 'सीज़न की चढ़ाई';

  @override
  String get achDescSeasonTier10 => 'सीज़न टियर 10 तक पहुँचें';

  @override
  String get achTitleSeasonTier30 => 'सीज़न का शिखर';

  @override
  String get achDescSeasonTier30 => 'सीज़न टियर 30 तक पहुँचें';

  @override
  String get achTitleQuestSweep => 'पूरी सफ़ाई';

  @override
  String get achDescQuestSweep =>
      'एक हफ़्ते में सभी साप्ताहिक क्वेस्ट पूरी करें';

  @override
  String get achTitleChristmasRun => 'बर्फ़ का दिन';

  @override
  String get achDescChristmasRun => 'क्रिसमस के दिन एक गेम पूरा करें';

  @override
  String get achTitleNewYearRun => 'नई शुरुआत';

  @override
  String get achDescNewYearRun => 'नए साल के दिन एक गेम पूरा करें';

  @override
  String get legalNoticePrefix => 'खेलकर, आप हमारी ';

  @override
  String get legalNoticeAnd => ' और ';

  @override
  String get dayOneReminderTitle => 'आपका साँप आपको याद कर रहा है 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'आपका सर्वश्रेष्ठ $score है। क्या आप इसे हरा सकते हैं?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'एक तेज़ गेम? आपका पहला हाई स्कोर इंतज़ार कर रहा है।';

  @override
  String get rvAteFoodUnknown => '🍎 भोजन खाया';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ पावर-अप उठाया';

  @override
  String get boardTall => 'लंबा';

  @override
  String get boardTallDesc => 'फ़ोन स्क्रीन भर देता है — दौड़ने को ज़्यादा जगह';

  @override
  String get boardTallPlus => 'लंबा प्लस';

  @override
  String get boardTallPlusDesc => 'और बड़ा फ़ोन-आकार का मैदान';

  @override
  String get mpErrReadyTimeout =>
      'आपका मैच शुरू नहीं हुआ — सभी तैयार नहीं थे। दोबारा कोशिश करने के लिए मैच ढूँढें पर टैप करें।';

  @override
  String get mpErrHostDidNotStart =>
      'होस्ट ने मैच शुरू ही नहीं किया। दोबारा कोशिश करने के लिए मैच ढूँढें पर टैप करें।';

  @override
  String get mpErrNoResult =>
      'मैच ख़त्म हो गया, लेकिन उसका नतीजा इस डिवाइस तक नहीं पहुँचा।';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'तैयारी · $secondsसे';
  }

  @override
  String get mpLobbyWaitingOpponentReady =>
      'आपके प्रतिद्वंद्वी के तैयार होने की प्रतीक्षा…';

  @override
  String get gameDirectionalPad => 'दिशा पैड';

  @override
  String get gamePauseGame => 'गेम पॉज करें';

  @override
  String get gameResumeGame => 'गेम फिर से शुरू करें';

  @override
  String get gameLeaveMatch => 'मैच छोड़ें';

  @override
  String get gameSteerUp => 'ऊपर मोड़ें';

  @override
  String get gameSteerDown => 'नीचे मोड़ें';

  @override
  String get gameSteerLeft => 'बाएं मोड़ें';

  @override
  String get gameSteerRight => 'दाएं मोड़ें';

  @override
  String get mpTurnBlocked => 'अवरुद्ध';

  @override
  String get insHudPause => 'पॉज़ बटन';

  @override
  String get insHudPauseDesc =>
      'रोकें या जारी रखें — गेम स्क्रीन के ऊपर दाईं ओर';

  @override
  String get insDpad => 'ऑन-स्क्रीन डी-पैड';

  @override
  String get insDpadDesc => 'चार तीर वाले बटन, हर दिशा के लिए एक';

  @override
  String get insControlsNote =>
      'अपने कंट्रोल और उनका आकार सेटिंग्स → कंट्रोल में चुनें, या गेम के बीच पॉज़ मेनू से।';

  @override
  String get insVersus => 'वर्सेस';

  @override
  String get insVersusOnline => 'ऑनलाइन 1v1';

  @override
  String get insVersusOnlineDesc =>
      'क्लासिक नियम, दो साँप, एक बोर्ड — रीयल टाइम में';

  @override
  String get insVersusQuick => 'क्विक मैच';

  @override
  String get insVersusQuickDesc => 'आपके लिए अपने-आप प्रतिद्वंद्वी ढूँढता है';

  @override
  String get insVersusRoom => 'प्राइवेट रूम';

  @override
  String get insVersusRoomDesc =>
      'रूम बनाएँ और कोड साझा करें, या किसी मित्र के रूम में शामिल हों';

  @override
  String get homeVersusCta => 'वर्सेस';

  @override
  String get homeVersusSubtitle => '1v1 क्लासिक · क्विक मैच या मित्र को बुलाएँ';

  @override
  String get hwVersusTitle => 'किसी और से खेलें';

  @override
  String get hwVersusMsg =>
      'वर्सेस ऑनलाइन 1v1 क्लासिक है। क्विक मैच प्रतिद्वंद्वी ढूँढता है, या प्राइवेट रूम बनाकर मित्र को बुलाएँ।';

  @override
  String get hwHelpTitle => 'और कुछ?';

  @override
  String get hwHelpMsg =>
      'सेटिंग्स, साथ ही उपलब्धियाँ, रीप्ले, टूर्नामेंट, दोस्त और नियम — सब इस गियर के पीछे।';

  @override
  String get insOnPhone => 'इस डिवाइस पर';

  @override
  String get insOnKeyboard => 'कीबोर्ड पर';

  @override
  String get insSwipe => 'स्वाइप';

  @override
  String get insSwipeDesc =>
      'स्क्रीन पर कहीं भी स्वाइप करें: ऊपर, नीचे, बाएँ या दाएँ';

  @override
  String get insFoodNote =>
      'खाना कहीं भी अचानक आता है। जितना दुर्लभ, उतना कीमती।';

  @override
  String get insGoldenApple => 'सुनहरा सेब';

  @override
  String get insGoldenAppleDesc => '100 अंक · कुछ ही सेकंड में गायब';

  @override
  String get insDietBerry => 'डाइट बेरी';

  @override
  String get insDietBerryDesc => '5 अंक · आपको 3 छोटा करती है';

  @override
  String get rvAteGoldenApple => '✨ सुनहरा सेब!';

  @override
  String get rvAteDietBerry => '🫐 डाइट बेरी: 3 छोटा';

  @override
  String get insCombos => 'कॉम्बो';

  @override
  String get insCombosBody =>
      'लगातार खाते रहो और कॉम्बो बनाओ: लगातार 5 बाइट पर ×1.5, 10 पर ×2, 20 पर ×3। छह सेकंड बिना खाए कॉम्बो टूट जाता है (ज़ेन मोड में कभी नहीं)।';

  @override
  String get insPowerUps => 'पावर-अप';

  @override
  String get insPowerUpsBody =>
      'बोर्ड पर बीच-बीच में एक पावर-अप आता है। उस पर से गुज़रो और वह तुरंत चालू हो जाता है।';

  @override
  String get insModes => 'गेम मोड';

  @override
  String get insModesNote => 'सभी मुफ़्त। होम स्क्रीन पर ◀ ▶ से मोड बदलें।';

  @override
  String get settingsSectionYourGame => 'आपका खेल';

  @override
  String get settingsStatisticsSubtitle => 'आपके सभी गेमों का हिसाब';

  @override
  String get settingsReplaysSubtitle => 'अपने सहेजे गए गेम दोबारा देखें';

  @override
  String get updateAvailableTitle => 'अपडेट उपलब्ध है';

  @override
  String updateAvailableBody(String version) {
    return 'App Store पर Snake Classic $version आ गया है। नए फ़ीचर और सुधार पाने के लिए अपडेट करें।';
  }

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredBody =>
      'Snake Classic का यह वर्शन अब समर्थित नहीं है। खेलते रहने के लिए App Store से अपडेट करें।';

  @override
  String get updateActionUpdate => 'अपडेट करें';

  @override
  String get updateActionLater => 'बाद में';

  @override
  String get updateOpenStoreFailed => 'App Store नहीं खुल सका';

  @override
  String get updateRequiredBodyPlay =>
      'Snake Classic का यह वर्शन अब समर्थित नहीं है। खेलते रहने के लिए Google Play से अपडेट करें।';

  @override
  String get updateOpenPlayFailed => 'Google Play नहीं खुल सका';

  @override
  String get lbHomeHint =>
      'साँप को ब्लॉक में घुसाइए। या टैप कीजिए। हम जज नहीं करते।';

  @override
  String get lbDailyAllFed => 'पेट भर गया। कल फिर आइए।';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'मोड $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'आपका बेस्ट';

  @override
  String get lbPlay => 'खेलें';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'मुक़ाबला';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · रेटिंग $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'दैनिक $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return '$time में रीसेट · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'सीज़न';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '1 दिन बाकी',
    );
    return 'टियर $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'रैंक';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · ऊपर चढ़ रहे';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'बेस्ट रन: $score';
  }

  @override
  String get lbHomeStore => 'स्टोर';

  @override
  String get lbHomeStoreSub => 'स्किन, थीम, ट्रेल';

  @override
  String get lbHomeProfile => 'प्रोफ़ाइल';

  @override
  String get lbHomeMenu => 'मेन्यू';

  @override
  String get lbTipLabel => 'टिप';

  @override
  String get lbTip1 => 'दीवार नहीं हिलती। आप हिलते हैं।';

  @override
  String get lbTip2 => 'कॉम्बो 6 सेकंड में ठंडा पड़ जाता है। चबाते रहिए।';

  @override
  String get lbTip3 => 'ज़ेन मोड में दीवारें नहीं हैं। पर आप तो हैं।';

  @override
  String get lbTip4 => 'आसान रन लीडरबोर्ड पर नहीं जाते। कोई शर्म नहीं।';

  @override
  String get lbTip5 => 'बोनस फ़ूड 25 का है। स्पेशल 50 का। लालच मुफ़्त है।';

  @override
  String get lbTip6 => 'पहले से स्वाइप करें। साँप अचानक कुछ नहीं करता।';

  @override
  String get lbTip7 => 'परफ़ेक्ट गेम: किसी सेल पर दोबारा कदम नहीं। गुड लक।';

  @override
  String get lbTip8 =>
      'Pro खिलाड़ी मुफ़्त में रिवाइव करते हैं। बस बता रहे हैं।';

  @override
  String lbSplashStatus(String pct) {
    return 'सेब गरम हो रहे हैं… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · किसी साँप को चोट नहीं आई';
  }

  @override
  String get lbSetupTitle => 'सेटअप';

  @override
  String get lbSetupSubtitle =>
      'अपना ज़हर चुनिए। हर मोड मुफ़्त है। हमेशा के लिए।';

  @override
  String get lbSetupMode => 'मोड';

  @override
  String lbSetupModesAside(String count) {
    return '$count मोड · 0 पेवॉल';
  }

  @override
  String get lbSetupBoard => 'बोर्ड';

  @override
  String get lbSetupDifficulty => 'कठिनाई';

  @override
  String get lbSetupLoadout => 'लोडआउट';

  @override
  String get lbSetupGet => 'लें';

  @override
  String get lbBoardTall => 'लंबा';

  @override
  String get lbModeLineClassic => 'दीवारें काटती हैं।';

  @override
  String get lbModeLineZen => 'कोई दीवार नहीं। बस सुकून।';

  @override
  String get lbModeLineSpeed => 'तेज़। फिर और तेज़।';

  @override
  String get lbModeLineMultiFood => 'बुफ़े खुला है।';

  @override
  String get lbModeLineSurvival => '3 जानें। सोच-समझकर खर्चें।';

  @override
  String get lbModeLineTimeAttack => '3 मिनट। सब चट कर जाइए।';

  @override
  String get lbModeLinePowerUp => 'पावर-अप। ढेर सारे।';

  @override
  String get lbModeLinePerfect => 'दोबारा कदम नहीं।';

  @override
  String get lbDiffEasyLine => 'प्रैक्टिस · बिना रैंक';

  @override
  String get lbDiffNormalLine => 'क्लासिक रफ़्तार';

  @override
  String get lbDiffHardLine => 'शो-ऑफ़ के लिए';

  @override
  String lbComboWarm(String mult) {
    return '×$mult गरम';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult गरमागरम · खाते रहिए';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult ऑन फ़ायर';
  }

  @override
  String get lbComboDecay => 'कुछ खाइए। अभी।';

  @override
  String get lbComboBroken => 'कॉम्बो टूट गया। होता है।';

  @override
  String lbLevelUp(String level) {
    return 'लेवल $level · अब और तेज़';
  }

  @override
  String lbLevelShort(String level) {
    return 'लेवल $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'अजेय · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'दीवारें बस एक सुझाव हैं';

  @override
  String lbPowerSpeed(String secs) {
    return 'स्पीड · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'कसकर पकड़िए';

  @override
  String lbPowerSlow(String secs) {
    return 'स्लो-मो · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'मज़े लीजिए';

  @override
  String lbPowerScore(String secs) {
    return '2× स्कोर · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'चुंबक · ${secs}s';
  }

  @override
  String get lbRewindReady => 'रिवाइंड तैयार';

  @override
  String perkLevelReached(int level) {
    return 'लेवल $level पूरा';
  }

  @override
  String get perkPickTitle => 'एक चुनें';

  @override
  String get perkShield => 'दूसरी साँस';

  @override
  String get perkShieldDesc => 'अगली टक्कर पर आप 2 सेकंड पीछे चले जाएँगे';

  @override
  String get perkSlow => 'धीमा करें';

  @override
  String get perkSlowDesc => '20 सेकंड के लिए स्लो-मो';

  @override
  String get perkDouble => 'दोगुने पॉइंट';

  @override
  String get perkDoubleDesc => '20 सेकंड के लिए 2× पॉइंट';

  @override
  String get perkMagnetDesc => '20 सेकंड तक पास का खाना मुँह में खींचता है';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name ख़त्म होने को · $secs';
  }

  @override
  String get lbTimeAttackPanic => '10 सेकंड। ज़िम्मेदारी से घबराइए।';

  @override
  String lbLifeLost(String left) {
    return '1 जान गई · $left बाकी';
  }

  @override
  String lbHudLen(String len) {
    return 'लंबाई $len';
  }

  @override
  String get lbScoreLabel => 'स्कोर';

  @override
  String get lbTurnLeft => 'बाएँ मुड़ें';

  @override
  String get lbTurnRight => 'दाएँ मुड़ें';

  @override
  String get lbSwipeToSteer => 'स्वाइप करके मोड़ें';

  @override
  String get lbPauseTitle => 'पॉज़';

  @override
  String get lbPauseLine => 'सेब इंतज़ार करेगा। शायद।';

  @override
  String get lbResume => 'जारी रखें';

  @override
  String get lbResumeSub => '3 · 2 · 1, फिर शुरू';

  @override
  String get lbRestart => 'रीस्टार्ट';

  @override
  String get lbRestartSub => 'वही मोड';

  @override
  String get lbPauseSettings => 'सेटिंग्स';

  @override
  String get lbPauseSettingsSub => 'कंट्रोल · साउंड';

  @override
  String get lbQuit => 'मेन्यू पर जाएँ';

  @override
  String get lbQuitSub => 'रन यहीं ख़त्म';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'अब तक · $score अंक · लंबाई $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'धड़ाम!';

  @override
  String lbCrashWall1(String len) {
    return 'आपने लंबाई $len पर दीवार चूम ली।';
  }

  @override
  String get lbCrashWall2 => 'दीवार वहाँ पहले से थी।';

  @override
  String get lbCrashWall3 => 'दीवारें: सदियों से अजेय।';

  @override
  String get lbCrashWallScore => 'दीवार: 1 · आप: 0';

  @override
  String get lbCrashSelfTitle => 'उफ़्फ़।';

  @override
  String get lbCrashSelf1 => 'आपने ख़ुद को काट लिया। क्यों?';

  @override
  String get lbCrashSelf2 => 'पूँछ: स्वादिष्ट है, शायद।';

  @override
  String get lbCrashSelf3 => 'सेल्फ़-स्नैक पकड़ा गया।';

  @override
  String get lbCrashTimeTitle => 'टाइम अप!';

  @override
  String get lbCrashTime1 => 'समय ख़त्म। सेब भाग निकले।';

  @override
  String lbCrashTime2(String food) {
    return 'तीन मिनट, $food सेब। सलाम।';
  }

  @override
  String get lbCrashStepTitle => 'कदम पड़ गया।';

  @override
  String get lbCrashStep1 =>
      'आप अपनी ही राह पर चल पड़े। परफ़ेक्ट गेम माफ़ नहीं करता।';

  @override
  String get lbCrashQuitTitle => 'भाग निकले।';

  @override
  String get lbCrashQuit1 => 'रन आपने ख़त्म किया। हमने कुछ नहीं देखा।';

  @override
  String get lbCrashGeneric => 'गेम ओवर।';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'दूसरा मौक़ा?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'लंबाई $len और पूरे $score अंक बचाइए।';
  }

  @override
  String get lbReviveWatch => 'विज्ञापन देखें · मुफ़्त';

  @override
  String lbRevivePay(String cost) {
    return '$cost¢ दें';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'आपके पास $coins';
  }

  @override
  String get lbReviveDecline => 'रहने दें, मेरा स्कोर दिखाइए';

  @override
  String get lbRevivePro => 'रिवाइव · Pro के साथ मुफ़्त';

  @override
  String get lbReviveProHint =>
      'Pro खिलाड़ी मुफ़्त में रिवाइव करते हैं। बस बता रहे हैं।';

  @override
  String get lbGoBest => 'बेस्ट';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'बस ज़रा सा। (असल में नहीं।)';

  @override
  String get lbGoNewBest => 'नया बेस्ट!';

  @override
  String get lbGoNewBestLine => 'इसे फ़्रेम करवा लीजिए।';

  @override
  String lbGoRun(String run) {
    return 'रन $run';
  }

  @override
  String get lbGoChartTitle => 'आपके रन की कुंडली';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food फ़ूड · पीक ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 कॉलम = 1 फ़ूड · जितना ऊँचा, उतना स्वादिष्ट';

  @override
  String get lbGoNoBites =>
      'इस रन में कुछ नहीं खाया। चार्ट पहले निवाले से शुरू होता है।';

  @override
  String get lbAgain => 'फिर से';

  @override
  String get lbGoContinue => 'जारी रखें';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ या विज्ञापन · लंबाई $len बचाएँ';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'Pro के साथ मुफ़्त · लंबाई $len बचाएँ';
  }

  @override
  String get lbGoRevive => 'फिर जिएँ';

  @override
  String get lbGoReviveWatchAd => 'विज्ञापन देखें';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'या $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'मुफ़्त · PRO';

  @override
  String get lbGoReviveTimedOut => 'समय ख़त्म';

  @override
  String lbGoEarned(String coins) {
    return '+$coins¢ कमाए';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready दैनिक तैयार · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'अभी लेने को कुछ नहीं · खेलते रहिए';

  @override
  String get lbClaim => 'लें';

  @override
  String get lbGoDoubleCoins => '2× सिक्के · विज्ञापन';

  @override
  String get lbGoWatchReplay => 'रिप्ले देखें';

  @override
  String get lbHome => 'होम';

  @override
  String get lbDailyTitle => 'दैनिक';

  @override
  String get lbDailySubtitle => 'दिन में तीन स्नैक। डॉक्टर का हुक्म।';

  @override
  String lbDailyProgress(String done, String total) {
    return '$total में से $done पूरे';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'स्ट्रीक: $days दिन',
      one: 'स्ट्रीक: 1 दिन',
    );
    return '$_temp0 · $time में रीसेट';
  }

  @override
  String lbResetsIn(String time) {
    return '$time में रीसेट';
  }

  @override
  String get lbClaimAll => 'सब लें';

  @override
  String get lbClaimAllDouble => 'सब लें ×2';

  @override
  String get lbClaimAllDoubleLine => 'एक छोटा विज्ञापन, दोगुना माल';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'साप्ताहिक क्वेस्ट · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'बड़ा माल रविवार को मिलता है';

  @override
  String get lbWeeklyTitle => 'साप्ताहिक';

  @override
  String get lbWeeklySubtitle => 'बड़े स्नैक। निपटाने को सात दिन।';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return '$mode खेलें';
  }

  @override
  String get lbTrophiesTitle => 'ट्रॉफ़ी';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$total में से $unlocked। बाकी $locked आपको घूर रही हैं।';
  }

  @override
  String get lbFilterAll => 'सभी';

  @override
  String lbFilterUnlocked(String count) {
    return 'अनलॉक $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'लॉक $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return '$pct% पूरा · $claimed लिए · $waiting बाकी';
  }

  @override
  String get lbClaimed => 'ले लिया';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'सीज़न';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '1 दिन बाकी',
    );
    return '$season · $_temp0। हर दिन क़ीमती है।';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · सीज़न ख़त्म। नया आ रहा है।';
  }

  @override
  String get lbTier => 'टियर';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'Pro ट्रैक';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return 'टियर $tier तक $xp / $need XP';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'अगला · टियर $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n टियर दूर। जल्दी खाइए।',
      one: '1 टियर दूर। जल्दी खाइए।',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n टियर',
      one: '1 टियर',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · विज्ञापन देखें';
  }

  @override
  String get lbYouAreHere => 'आप यहाँ हैं';

  @override
  String get lbFree => 'मुफ़्त';

  @override
  String get lbPro => 'Pro';

  @override
  String get lbRanksTitle => 'रैंक';

  @override
  String get lbRanksSubtitle =>
      'आपके सबसे अच्छे एक रन से रैंकिंग। कोई दबाव नहीं।';

  @override
  String get lbTabGlobal => 'वैश्विक';

  @override
  String get lbTabWeekly => 'साप्ताहिक';

  @override
  String get lbTabFriends => 'दोस्त';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · आप · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'आप · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return '$leader से $gap पीछे। और ज़ोर से खाइए।';
  }

  @override
  String get lbRanksLeader => 'आप #1 हैं। सब आपके पीछे पड़े हैं।';

  @override
  String get lbRanksEasyOnly =>
      'आसान रन रैंक नहीं होते। नॉर्मल इंतज़ार कर रहा है।';

  @override
  String get lbRanksOffline => 'रैंक को इंटरनेट चाहिए। आपके साँप को नहीं।';

  @override
  String get lbRanksEmpty => 'अभी यहाँ कोई नहीं। पहले आप।';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रन',
      one: '1 रन',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'प्रोफ़ाइल';

  @override
  String get lbProfileSubtitle => 'आपका साँप, आँकड़ों में।';

  @override
  String get lbFunFact => 'मज़ेदार तथ्य';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies एप्पल पाई',
      one: '1 एप्पल पाई',
    );
    return '$apples सेब खाए। यानी लगभग $_temp0।';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '1 मिनट',
    );
    return '$_temp0 तक रेंगते रहे। पानी पीजिए।';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: '$powerups पावर-अप',
      one: '1 पावर-अप',
    );
    return '$_temp0 झपटे। लालची हैं, हमें पसंद है।';
  }

  @override
  String get lbSynced => 'प्रगति सिंक हुई';

  @override
  String get lbSyncedLine => 'ऑफ़लाइन? फिर भी खेलिए। हम बाद में सिंक कर लेंगे।';

  @override
  String get lbSyncPending => 'सिंक बाकी';

  @override
  String get lbGuest => 'अतिथि के रूप में खेल रहे';

  @override
  String get lbGuestLine => 'इस साँप को हमेशा रखने के लिए खाता जोड़ें।';

  @override
  String lbSignedInWith(String provider) {
    return 'साइन इन · $provider';
  }

  @override
  String get lbStatBest => 'बेस्ट';

  @override
  String get lbStatGames => 'गेम';

  @override
  String get lbStatPlayTime => 'खेल समय';

  @override
  String get lbStatAverage => 'औसत';

  @override
  String get lbStatFood => 'फ़ूड खाया';

  @override
  String get lbStatPowerups => 'पावर-अप';

  @override
  String get lbStats => 'आँकड़े';

  @override
  String get lbReplays => 'रिप्ले';

  @override
  String get lbFriends => 'दोस्त';

  @override
  String get lbTrophies => 'ट्रॉफ़ी';

  @override
  String lbFriendsOn(String count) {
    return '$count ऑनलाइन';
  }

  @override
  String get lbStoreTitle => 'स्टोर';

  @override
  String get lbStoreSubPro => 'कोई विज्ञापन नहीं। पूरा स्वैग। आपकी मर्ज़ी।';

  @override
  String get lbStoreSubCoins => 'बेसब्रों के लिए सिक्के।';

  @override
  String get lbStoreSubThemes => 'नया बोर्ड, वही बुरी आदतें।';

  @override
  String get lbStoreSubSkins => 'वही साँप। कहीं ज़्यादा स्वैग।';

  @override
  String get lbStoreSubTrails => 'अपनी छाप छोड़िए।';

  @override
  String get lbStoreSubPowerups => 'छोटी-छोटी चीटिंग। पूरी तरह क़ानूनी।';

  @override
  String get lbSnakeCoins => 'स्नेक सिक्के';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ मुफ़्त';
  }

  @override
  String get lbFreeCoinsLine => 'एक छोटा विज्ञापन देखें';

  @override
  String get lbProName => 'Snake Classic Pro';

  @override
  String get lbProPerkNoAds => 'कोई विज्ञापन नहीं। एक भी नहीं। कभी नहीं।';

  @override
  String get lbProPerkRevive => 'हर रन में एक मुफ़्त रिवाइव';

  @override
  String lbProPerkThemes(String count) {
    return 'सभी $count पेंटेड दुनिया में खेलें';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return '$skins स्किन और $trails ट्रेल में से कोई भी पहनें';
  }

  @override
  String get lbProPerkCoins => 'कॉइन शॉप के लक्ष्य दोगुनी तेज़ी से पाएँ';

  @override
  String get lbMonthly => 'मासिक';

  @override
  String get lbYearly => 'वार्षिक';

  @override
  String get lbPerMonth => 'प्रति माह';

  @override
  String get lbGoPro => 'Pro लें';

  @override
  String get lbProActive => 'Pro चालू है';

  @override
  String get lbProActiveLine => 'साँप का साथ देने के लिए शुक्रिया।';

  @override
  String get lbStoreFooter =>
      'क़ीमतें आपके ऐप स्टोर से आती हैं। कभी भी रद्द करें।';

  @override
  String get lbRestorePurchases => 'खरीदारी बहाल करें';

  @override
  String get lbRestoreAccountHint =>
      'एक से ज़्यादा अकाउंट हैं? ख़रीदारी उसी अकाउंट में रहती है जिससे आपने उसे ख़रीदा था। उन्हें वापस पाने के लिए उसी अकाउंट से साइन इन करें।';

  @override
  String get settingsRestoreSubtitle =>
      'उसी अकाउंट से साइन इन करें जिससे ख़रीदा था';

  @override
  String get purchaseOtherAccountTitle => 'दूसरे अकाउंट से ख़रीदा गया';

  @override
  String get purchaseOtherAccountBody =>
      'यह ख़रीदारी Snake Classic के किसी दूसरे अकाउंट से की गई थी और उसी अकाउंट में रहती है। अगर आपके एक से ज़्यादा अकाउंट हैं, तो उसी अकाउंट से साइन इन करें जिससे आपने इसे ख़रीदा था।';

  @override
  String lbBuyPrice(String price) {
    return 'खरीदें · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'खरीदें · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'या Pro के साथ मुफ़्त';

  @override
  String get lbEquipped => 'लगा है';

  @override
  String get lbEquip => 'लगाएँ';

  @override
  String get lbSkinTagGolden => 'अमीर। मशहूर। थोड़ा घमंडी।';

  @override
  String get lbSkinTagFire => 'छूने पर जलता है।';

  @override
  String get lbSkinTagIce => 'दबाव में भी ठंडा।';

  @override
  String get lbSkinTagElectric => 'करंट जैसा तेज़।';

  @override
  String get lbSkinTagRainbow => 'सारे रंग। एक साथ।';

  @override
  String get lbSkinTagNeon => 'अंतरिक्ष से दिखता है।';

  @override
  String get lbSkinTagShadow => 'अभी दिखा, अभी गायब।';

  @override
  String get lbSkinTagGalaxy => 'इसमें पूरी दुनिया समाई है।';

  @override
  String get lbSkinTagCrystal => 'सँभालकर रखें।';

  @override
  String get lbSkinTagCosmic => 'पूरे ब्रह्मांड वाला स्वैग।';

  @override
  String get lbSkinTagDragon => 'क़ानूनी तौर पर ड्रैगन नहीं।';

  @override
  String get lbSettingsTitle => 'सेटिंग्स';

  @override
  String get lbSettingsSubtitle => 'तब तक बदलिए जब तक सही न लगे।';

  @override
  String get lbControls => 'कंट्रोल';

  @override
  String get lbCtrlSwipe => 'स्वाइप';

  @override
  String get lbCtrlSwipeSub => 'कहीं भी';

  @override
  String get lbCtrlDpad => 'डी-पैड';

  @override
  String get lbCtrlDpadSub => '4 तीर';

  @override
  String get lbCtrlTurn => 'मोड़';

  @override
  String get lbCtrlTurnSub => 'बाएँ · दाएँ';

  @override
  String get lbCtrlStick => 'स्टिक';

  @override
  String get lbCtrlStickSub => 'फ़्लोटिंग';

  @override
  String get lbCtrlTagSwipe => 'क्लासिक';

  @override
  String get lbCtrlTagDpad => 'सटीक';

  @override
  String get lbCtrlTagTurn => 'आरामदायक';

  @override
  String get lbCtrlTagStick => 'क्रिएटर की पसंद';

  @override
  String get gameJoystickHintDetail => 'ऊपर, नीचे, बाएँ या दाएँ खिसकाएँ';

  @override
  String get lbGameplay => 'गेमप्ले';

  @override
  String get lbMode => 'मोड';

  @override
  String get lbBoard => 'बोर्ड';

  @override
  String get lbDifficulty => 'कठिनाई';

  @override
  String get lbCrashReplay => 'क्रैश रिप्ले';

  @override
  String get lbCrashReplaySub => 'कितनी देर ज़ख़्म पर नमक छिड़कें';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate Hz';
  }

  @override
  String get lbHighRefreshRateGeneric => 'हाई रिफ़्रेश रेट';

  @override
  String get settingsHighRefreshUnavailable => 'इस स्क्रीन पर उपलब्ध नहीं';

  @override
  String get lbTheme => 'थीम';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free मुफ़्त · $premium प्रीमियम';
  }

  @override
  String get lbSoundFeel => 'साउंड और फ़ील';

  @override
  String get lbSoundFx => 'साउंड इफ़ेक्ट';

  @override
  String get lbSoundFxSub => 'कुरकुरा, जैसा होना चाहिए';

  @override
  String get lbMusic => 'म्यूज़िक';

  @override
  String get lbHaptics => 'हैप्टिक्स';

  @override
  String get lbHapticsSub => 'हर बाइट पर हल्की थरथराहट';

  @override
  String get lb120Hz => '120 Hz';

  @override
  String get lb120HzSub => 'मक्खन जैसा स्मूद (अगर फ़ोन साथ दे)';

  @override
  String get lbReplayTutorial => 'ट्यूटोरियल दोहराएँ';

  @override
  String get lbPrivacy => 'गोपनीयता';

  @override
  String get lbVersusTitle => 'मुक़ाबला';

  @override
  String get lbVersusSubtitle => 'असली लोग। असली साँप। असली दुश्मनी।';

  @override
  String get lbWins => 'जीत';

  @override
  String get lbLosses => 'हार';

  @override
  String get lbDraws => 'ड्रॉ';

  @override
  String get lbRating => 'रेटिंग';

  @override
  String get lbQuickMatch => 'क्विक मैच';

  @override
  String get lbQuickMatchLine =>
      '1v1 क्लासिक। सेकंडों में आपके लिए प्रतिद्वंद्वी ढूँढ लेंगे।';

  @override
  String get lbFindMatch => 'मैच ढूँढें';

  @override
  String lbSearching(String secs) {
    return 'प्रतिद्वंद्वी को सूँघ रहे हैं… ${secs}s';
  }

  @override
  String get lbCancel => 'रद्द करें';

  @override
  String get lbGotCode => 'कोड है?';

  @override
  String get lbGotCodeLine =>
      'छह अक्षर। केस से फ़र्क नहीं पड़ता। दोस्ती से शायद पड़े।';

  @override
  String get lbCreateRoom => 'रूम बनाएँ';

  @override
  String get lbCreateRoomLine =>
      'किसी दोस्त को बुलाइए। या दोस्त-नुमा दुश्मन को।';

  @override
  String get lbHouseSnake =>
      'कोई बहादुर ऑनलाइन नहीं? 15s बाद घर का साँप आ जाता है। वो ताने नहीं मारता।';

  @override
  String get lbTournamentsLive => 'टूर्नामेंट · लाइव';

  @override
  String get lbTournamentsLine => 'कांस्य मुफ़्त · रजत और स्वर्ण की एंट्री';

  @override
  String get lbRoomTitle => 'रूम';

  @override
  String get lbRoomSubtitle => 'कोड शेयर करें। घबराते हुए इंतज़ार करें।';

  @override
  String lbPlayersCount(String count, String max) {
    return 'खिलाड़ी $count/$max';
  }

  @override
  String get lbYou => 'आप';

  @override
  String get lbRival => 'विरोधी';

  @override
  String get lbWaitingYou => 'इंतज़ार · तैयार दबाइए, हीरो';

  @override
  String get lbWaiting => 'इंतज़ार';

  @override
  String get lbReadyThem => 'तैयार · ख़तरनाक अंदाज़ में अंगड़ाई ले रहा';

  @override
  String get lbReadyYou => 'तैयार · फ़ौलादी नसें';

  @override
  String get lbReadyCheck => 'रेडी चेक';

  @override
  String get lbReady => 'तैयार';

  @override
  String get lbLeaveRoom => 'रूम छोड़ें';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'लाइव';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival $gap अंक आगे है। बदतमीज़ी है।';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'आप $gap आगे हैं। ज़्यादा उड़िए मत।';
  }

  @override
  String get lbMatchTied => 'बिल्कुल बराबर। कुछ खाइए।';

  @override
  String get lbVictory => 'जीत';

  @override
  String lbVictoryLine(String rival) {
    return 'आपने $rival को साँपगिरी में मात दी।';
  }

  @override
  String get lbDefeat => 'हार';

  @override
  String lbDefeatLine(String rival) {
    return 'ये वाला $rival ले गया।';
  }

  @override
  String get lbDefeatBothCrashed => 'दोनों साँप टकराए। फ़ैसला स्कोर से हुआ।';

  @override
  String lbDefeatLine2(String rival) {
    return 'अब $rival के नख़रे झेलने पड़ेंगे।';
  }

  @override
  String get lbDraw => 'ड्रॉ';

  @override
  String get lbDrawLine => 'बिल्कुल बराबरी। रीमैच?';

  @override
  String get lbVersusFooterVictory =>
      'हर जीत बस एक ख़िताब है, जिसका बचाव होना बाकी है।';

  @override
  String get lbVersusFooterDraw =>
      'हर ड्रॉ बस एक टाईब्रेकर है, जो होना बाकी है।';

  @override
  String get lbVersusFooterDefeat => 'हर हार बस एक रीमैच है, जो होना बाकी है।';

  @override
  String get lbFinal => 'समाप्त';

  @override
  String get lbMatchOver => 'मैच ख़त्म।';

  @override
  String get lbLength => 'लंबाई';

  @override
  String get lbSurvived => 'टिके रहे';

  @override
  String get lbRematch => 'रीमैच';

  @override
  String get lbBackToLobby => 'लॉबी में वापस';

  @override
  String get lbAdBreak => 'विज्ञापन ब्रेक';

  @override
  String lbAdBreakLine(String coins) {
    return 'अब एक विज्ञापन चलेगा। पूरा देखें और $coins सिक्के पाएँ?';
  }

  @override
  String get lbAdBreakLine2 => 'या बिना सिक्कों वाला छोटा विज्ञापन चुनें।';

  @override
  String lbAdStartsIn(String secs) {
    return '$secs में शुरू · या छोटा विज्ञापन चुनें';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return 'ख़त्म होने पर +$coins¢';
  }

  @override
  String get lbWatchNow => 'अभी देखें';

  @override
  String get lbShortAd => 'छोटा विज्ञापन';

  @override
  String get lbAdBackHint => 'बैक जेस्चर भी छोटा विज्ञापन चुनता है।';

  @override
  String get lbAdStarting => 'विज्ञापन शुरू हो रहा है…';

  @override
  String get lbNoAdNow =>
      'अभी कोई विज्ञापन नहीं। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get lbServerDown =>
      'हमारे सर्वर धड़ाम हो गए। आपकी प्रगति इस फ़ोन पर सुरक्षित है।';

  @override
  String get lbHomeVersusSubOffline => '1v1 · असली प्रतिद्वंद्वी';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनाम लेना बाकी',
      one: '1 इनाम लेना बाकी',
    );
    return 'टियर $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'हर रन में XP कमाएँ';

  @override
  String get lbMenuHowToPlay => 'कैसे खेलें';

  @override
  String get lbMenuTournaments => 'टूर्नामेंट';

  @override
  String get lbMenuAbout => 'जानकारी';

  @override
  String get lbMenuHowToPlaySub => 'स्वाइप, मोड, पावर-अप';

  @override
  String get lbMenuAboutSub => 'वर्ज़न, क्रेडिट, क़ानूनी';

  @override
  String get lbMenuFriendsSub => 'प्रतिद्वंदी जोड़ें, देखें कौन ऑनलाइन है';

  @override
  String get lbMenuTrophiesSub => 'अनलॉक करने के लिए उपलब्धियाँ';

  @override
  String get lbLoadFailedTitle => 'लोड नहीं हो सका';

  @override
  String get lbLoadFailedLine =>
      'अपना कनेक्शन जाँचें, फिर दोबारा कोशिश करें। आपकी प्रगति इस फ़ोन पर सुरक्षित है।';

  @override
  String get lbSetupLoadoutNone => 'एक चुनकर तैयार करें';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return '$name तैयार';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'तैयार · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'अतिथि खेल सकते हैं और प्रगति इसी डिवाइस पर सहेज सकते हैं, लेकिन खरीदारी नहीं कर सकते। सदस्यता लेने या कुछ खरीदने के लिए Apple, Google या ईमेल से साइन इन करें।';

  @override
  String get lbGuestNoteNoApple =>
      'अतिथि खेल सकते हैं और प्रगति इसी डिवाइस पर सहेज सकते हैं, लेकिन खरीदारी नहीं कर सकते। सदस्यता लेने या कुछ खरीदने के लिए Google या ईमेल से साइन इन करें।';

  @override
  String get lbAuthLegalTitle => 'गोपनीयता + शर्तें';

  @override
  String get lbConsentTitle => 'शर्तें अपडेट हुईं';

  @override
  String get lbEmailTitle => 'ईमेल';

  @override
  String get lbEmailLinkTitle => 'प्रगति सहेजें';

  @override
  String get lbUsernameTitle => 'उपयोगकर्ता नाम';

  @override
  String get lbShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get lbHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get lbSignedIn => 'साइन इन';

  @override
  String get lbProviderGoogle => 'Google';

  @override
  String get lbProviderApple => 'Apple';

  @override
  String get lbProviderEmail => 'ईमेल';

  @override
  String get lbStatsSubtitle => 'हर रन गिना गया। बुरे वाले भी।';

  @override
  String get lbTrendUp => 'चढ़ रहे';

  @override
  String get lbTrendDown => 'फिसल रहे';

  @override
  String get lbTrendFlat => 'स्थिर';

  @override
  String get lbReplaysSubtitle =>
      'इसी डिवाइस पर रखे जाते हैं। कभी अपलोड नहीं होते।';

  @override
  String get lbReplayTitle => 'रिप्ले';

  @override
  String get lbReplayEnded => 'ख़त्म';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'पॉज़';

  @override
  String get lbReplayPrevFrame => 'पिछला फ़्रेम';

  @override
  String get lbReplayNextFrame => 'अगला फ़्रेम';

  @override
  String get lbFriendsSubtitle => 'जाने-पहचाने साँप। जिन्हें आप हराएँगे।';

  @override
  String lbDurDayHour(String d, String h) {
    return '$dदि $hघं';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन की स्ट्रीक',
      one: '1 दिन की स्ट्रीक',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points अंक';
  }

  @override
  String get lbRefresh => 'रीफ़्रेश';

  @override
  String get lbRouteErrorTitle => 'रास्ता भटक गए';

  @override
  String get lbRouteErrorBody =>
      'यह स्क्रीन गेम के इस वर्ज़न में मौजूद नहीं है।';

  @override
  String get lbRouteErrorHome => 'होम पर वापस';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'जेस्चर और कीज़';

  @override
  String get lbCtrlReferenceSub => 'हर स्वाइप और की क्या करती है';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, लॉक है';
  }

  @override
  String get lbLanguageRow => 'ऐप की भाषा';

  @override
  String get lbPerYearBestValue => 'प्रति वर्ष · सबसे किफ़ायती';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'प्रति वर्ष\n$perMonth/माह';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'PRO सेल: $percent% की छूट';
  }

  @override
  String storeSaleEnds(String date) {
    return '$date तक। प्लान सेल वाली कीमत पर ही रिन्यू होगा।';
  }

  @override
  String storeSaleChip(int percent) {
    return '$percent% छूट';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro पर $percent% छूट';
  }

  @override
  String storeSavePercent(int percent) {
    return '$percent% बचत';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days दिन मुफ़्त, फिर $price$period। ट्रायल ख़त्म होने से पहले रद्द करें, कोई शुल्क नहीं लगेगा।';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, अपने आप रिन्यू होता है। कभी भी रद्द करें।';
  }

  @override
  String get lbProAlsoIncluded => 'साथ में शामिल';

  @override
  String get lbFreeTrack => 'मुफ़्त ट्रैक';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left। हर पल क़ीमती है।';
  }

  @override
  String get lbEndsIn => 'ख़त्म होने में';

  @override
  String get lbStartsIn => 'शुरू होने में';

  @override
  String get dfTitle => 'गेम कैसा लग रहा है?';

  @override
  String get dfBody => '1 से 5 तक रेटिंग दें। टिप्पणी देना ज़रूरी नहीं है।';

  @override
  String get dfLow => 'अच्छा नहीं';

  @override
  String get dfHigh => 'बहुत पसंद है';

  @override
  String dfRatingOption(int rating) {
    return '5 में से $rating';
  }

  @override
  String get dfFixFirst => 'सबसे पहले क्या ठीक करें? (वैकल्पिक)';

  @override
  String get dfTooHard => 'बहुत मुश्किल';

  @override
  String get dfCommentLabel => 'टिप्पणी (वैकल्पिक)';

  @override
  String get dfSend => 'भेजें';

  @override
  String get dfNotNow => 'अभी नहीं';

  @override
  String get dfThanks => 'धन्यवाद — इससे बहुत मदद मिलती है।';

  @override
  String get lbHomeFreePowerUp => 'पावर-अप';

  @override
  String get lbHomeFreePowerUpSub => 'फ्री · छोटा विज्ञापन';

  @override
  String get lbHomePowerUps => 'पावर-अप';

  @override
  String lbHomePowerUpsSub(String count) {
    return '$count तैयार · एक चुनें';
  }

  @override
  String get controlsHintSwipe => 'मुड़ने के लिए स्वाइप करें';

  @override
  String get controlsHintButtons => 'मुड़ने के लिए तीरों पर टैप करें';

  @override
  String get controlsHintTurn => 'मुड़ने के लिए बाएँ या दाएँ टैप करें';

  @override
  String get goNextUp => 'आगे';

  @override
  String goNextSeasonTier(Object tier) {
    return 'सीज़न · टियर $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'कल · दिन $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'आज का बोनस होम पर इंतज़ार कर रहा है · +$coins¢';
  }

  @override
  String get goRemindTitle => 'कल याद दिलाना';

  @override
  String goRemindBody(Object score) {
    return '$score को हराने के लिए एक याद दिलावा। बस इतना ही।';
  }

  @override
  String get goRemindSet => 'कल के लिए रिमाइंडर सेट हो गया';

  @override
  String get settingsSectionMoreGames => 'हमारे और गेम';

  @override
  String get moreGamesTitle => 'और गेम';

  @override
  String get moreGamesSubtitle => 'Snake Classic के निर्माताओं के दूसरे गेम।';

  @override
  String get moreGamesMenuSub => 'पज़ल, रनर, शूटर';

  @override
  String get moreGamesSpaceShooter =>
      'रेट्रो पिक्सल स्पेस शूटर, पुराने फ़ोन जैसा';

  @override
  String get moreGamesSpaceShooterMore =>
      'हरी स्क्रीन, बड़े पिक्सल और हर लेवल के अंत में एक बॉस। कीपैड, जॉयस्टिक या बस अपनी उंगली से चलाओ।';

  @override
  String get moreGamesOurPick => 'हमारी पसंद';

  @override
  String get moreGamesGet => 'मुफ़्त में पाओ';

  @override
  String get moreGamesOffline => 'ऑफ़लाइन चलता है';

  @override
  String moreGamesLevels(int count) {
    return '$count लेवल';
  }

  @override
  String moreGamesModes(int count) {
    return '$count मोड';
  }

  @override
  String get moreGamesDaily => 'हर दिन नई चुनौती';

  @override
  String get moreGamesNoTimers => 'कोई टाइमर नहीं';

  @override
  String get moreGamesSolvable => 'हमेशा हल हो सकता है';

  @override
  String get moreGamesWorldRanks => 'विश्व रैंकिंग';

  @override
  String get moreGamesSunstone => 'मंदिर रनर: स्वाइप करो, कूदो, जगुआर से बचो';

  @override
  String get moreGamesPourfect => 'आरामदायक बॉल सॉर्ट पज़ल, ऑफ़लाइन भी';

  @override
  String get moreGamesScrewOut => 'शांत पज़ल: पेंच खोलो, हर प्लेट छुड़ाओ';

  @override
  String get moreGamesGridwell => 'नॉनोग्राम लॉजिक पज़ल: पिक्सल तस्वीर खोलो';

  @override
  String get moreGamesJadewell =>
      'माहजोंग सॉलिटेयर: टाइल मिलाओ, बोर्ड साफ़ करो';

  @override
  String get moreGamesFeatherwell =>
      'सुकून भरा बर्ड सॉर्ट पज़ल: हर झुंड गाने में नया साज़ जोड़े';

  @override
  String get updatePlayOfferBody =>
      'Snake Classic का नया वर्ज़न तैयार है। अपडेट में लगभग एक मिनट लगता है, और पूरा होने पर गेम अपने आप फिर से शुरू हो जाता है।';

  @override
  String get updateActionUpdateNow => 'अभी अपडेट करें';

  @override
  String get ctrlButtonSize => 'बटन का आकार';

  @override
  String get ctrlSizeSmall => 'छोटा';

  @override
  String get ctrlSizeNormal => 'सामान्य';

  @override
  String get ctrlSizeLarge => 'बड़ा';

  @override
  String get ctrlSizeExtraLarge => 'बहुत बड़ा';

  @override
  String get ctrlSwipeSensitivity => 'स्वाइप संवेदनशीलता';

  @override
  String get ctrlSensitivityLow => 'कम';

  @override
  String get ctrlSensitivityNormal => 'सामान्य';

  @override
  String get ctrlSensitivityHigh => 'ज़्यादा';

  @override
  String get ctrlIntroTitle => 'अपना कंट्रोल चुनें';

  @override
  String get ctrlIntroBody =>
      'स्वाइप, डी-पैड, मोड़ बटन या स्टिक: जैसे आपको आसान लगे, वैसे खेलें। आप कभी भी बदल सकते हैं।';

  @override
  String get ctrlIntroTune =>
      'बटन बड़े करें, डी-पैड की जगह बदलें, या स्वाइप संवेदनशीलता बदलें: सेटिंग्स → कंट्रोल में या पॉज़ मेन्यू से।';

  @override
  String get ctrlIntroPlay => 'खेलें';

  @override
  String get abTitle => 'परिचय';

  @override
  String get abSubtitle => 'गेम, और इसे बनाने वाला इंसान।';

  @override
  String get abTheGame => 'गेम';

  @override
  String get abGameStory =>
      'Snake Classic वही सांप वाला गेम है जिसके साथ आप बड़े हुए, आज के लिए नए रूप में। एक टैप और खेल शुरू: 8 मोड, 11 रंगीन दुनिया, रोज़ नई चुनौती, और लाइव 1 बनाम 1 मुकाबले। न कोई झंझट, न जल्दबाज़ी। बस आप, सांप और अगला सेब।';

  @override
  String get abInside => 'इसमें क्या है';

  @override
  String get abYourStory => 'अब तक की आपकी कहानी';

  @override
  String get abNoGamesYet =>
      'आपकी कहानी पहले गेम से शुरू होती है। चलिए, सेब इंतज़ार कर रहा है।';

  @override
  String get abStatGames => 'गेम';

  @override
  String get abStatBest => 'बेस्ट';

  @override
  String get abStatFood => 'खाए गए सेब';

  @override
  String get abStatTime => 'खेलने का समय';

  @override
  String abPlayingSince(String date) {
    return '$date से खेल रहे हैं';
  }

  @override
  String get abMadeBy => 'बनाने वाले';

  @override
  String get abDevRole => 'स्वतंत्र डेवलपर';

  @override
  String get abDevNote =>
      'नमस्ते, मैं प्रांत हूं। Snake Classic मैं अकेले बनाता हूं, और हर अपडेट खिलाड़ियों की बातों से शुरू होता है। अगर कुछ ठीक न लगे या आपके पास कोई आइडिया हो, तो ज़रूर बताइए।';

  @override
  String get abWebsite => 'वेबसाइट';

  @override
  String get abFeedback => 'फ़ीडबैक भेजें';

  @override
  String get abFeedbackSub => 'आइडिया, बग, कुछ भी';

  @override
  String get abThanks => 'धन्यवाद';

  @override
  String get abThanksBody =>
      'खेलने, रेटिंग देने और लिखने वाले हर व्यक्ति का धन्यवाद। आप ही वजह हैं कि सांप बढ़ता जा रहा है।';

  @override
  String get crChipHowToPlay => 'कैसे खेलें';

  @override
  String get tuTitle => 'नई थीम अनलॉक हुई';

  @override
  String tuBody(String theme) {
    return '$theme अगले 24 घंटे तक आपकी है। अभी आज़माएँ, या बाद में सेटिंग्स या स्टोर से चुनें।';
  }

  @override
  String get tuTry => 'आज़माएँ';

  @override
  String get tuLater => 'बाद में';

  @override
  String get storeProOneTime =>
      'एक बार भुगतान करना चाहते हैं? विज्ञापन हटाएँ एक बार की खरीद है।';

  @override
  String get storeProDownloads => '50,000+ डाउनलोड। धन्यवाद!';

  @override
  String storeProRating(String rating) {
    return 'Google Play पर $rating ★';
  }

  @override
  String lbPopShorter(int count) {
    return '$count छोटा';
  }

  @override
  String get hintBonus => 'सुनहरा खाना: 25 अंक';

  @override
  String get hintSpecial => 'तारा: 50 अंक';

  @override
  String get hintGolden => 'सुनहरा सेब: 100 अंक!';

  @override
  String get hintBerry => 'नीली बेरी: आप 3 छोटे हो गए';

  @override
  String get hintSpeed => 'स्पीड: तेज़ चाल, हर निवाले पर दोगुने अंक';

  @override
  String get hintShield => 'ढाल: दीवारों और खुद के आर-पार जाएँ';

  @override
  String get hintScore => 'हर निवाले पर दोगुने अंक';

  @override
  String get hintSlow => 'स्लो-मो: मुड़ने का ज़्यादा समय';

  @override
  String get hintMagnet => 'चुंबक: पास का खाना आपकी ओर आता है';

  @override
  String get hintRewind => 'रिवाइंड: अगली टक्कर रद्द हो जाएगी';

  @override
  String lbLevelGift(String level) {
    return 'लेवल $level · बोनस पावर-अप';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'स्पीड · 2× · ${secs}s';
  }

  @override
  String get goTipTap =>
      'सुझाव: जिस तरफ़ मुड़ना है, बोर्ड पर उसी तरफ़ टैप करें।';

  @override
  String get goTipWall => 'सुझाव: दीवार से कुछ खाने पहले ही मुड़ें।';

  @override
  String get goTipTail => 'सुझाव: सिर और पूँछ के बीच थोड़ी जगह रखें।';

  @override
  String goTryMode(String mode) {
    return '$mode आज़माएँ';
  }

  @override
  String get pfTitle => 'हमें बताएं क्या दिक्कत है';

  @override
  String get pfRowSubtitle => 'आपका संदेश सीधे डेवलपर तक जाता है';

  @override
  String get pfControls => 'कंट्रोल';

  @override
  String get pfAds => 'विज्ञापन';

  @override
  String get pfPerformance => 'धीमा या अटकता है';

  @override
  String get pfOther => 'कुछ और';

  @override
  String get pfMessage => 'क्या हुआ?';

  @override
  String get pfMessageOptional => 'क्या हुआ? (वैकल्पिक)';

  @override
  String get pfSentWith =>
      'साथ में गेम वर्शन, फ़ोन मॉडल और कंट्रोल सेटिंग भेजी जाती है।';

  @override
  String get pfFailed => 'सेव नहीं हो पाया। फिर कोशिश करें।';

  @override
  String get ccQuestion => 'कंट्रोल कैसे लगे?';

  @override
  String get ccGood => 'अच्छे';

  @override
  String get ccNotGreat => 'ठीक नहीं';

  @override
  String get ccPickTitle => 'अपने लिए सही कंट्रोल चुनें';

  @override
  String get ccPickBody =>
      'बदलने के लिए किसी कंट्रोल पर टैप करें। तुरंत सेव हो जाता है।';

  @override
  String get ccPickDone => 'हो गया';

  @override
  String get raceTitle => 'अपने रिकॉर्ड से रेस';

  @override
  String get raceLine =>
      'अपने सबसे अच्छे गेम के पारदर्शी सांप का पीछा करें। वही खाना, कोई पावर-अप नहीं।';

  @override
  String get raceSetPace => 'रफ़्तार तय करें';

  @override
  String raceAhead(String gap) {
    return '$gap आगे';
  }

  @override
  String raceBehind(String gap) {
    return '$gap पीछे';
  }

  @override
  String get raceEven => 'बराबरी पर';

  @override
  String get raceAgain => 'फिर से रेस';

  @override
  String get raceCourse => 'ट्रैक';

  @override
  String get raceRival => 'मुकाबला';

  @override
  String get raceRivalBest => 'आपकी सबसे अच्छी रेस';

  @override
  String get raceRivalLast => 'पिछली रेस';

  @override
  String get raceNoRun => 'अभी कोई रेस नहीं';

  @override
  String get raceNewFood => 'इस ट्रैक पर खाने का नया क्रम';

  @override
  String get raceNewFoodConfirm =>
      'इससे यहां का आपका रिकॉर्ड मिट जाएगा। पक्का करने के लिए फिर टैप करें।';

  @override
  String get raceStart => 'रेस करें';

  @override
  String get raceTookLead => 'आप आगे निकल गए';

  @override
  String get raceRivalDone => 'आपकी पुरानी रेस यहीं खत्म हुई थी';

  @override
  String get raceNewBest => 'नया रिकॉर्ड! खेलते रहें';

  @override
  String raceWonBy(String n) {
    return 'आप $n से जीते';
  }

  @override
  String raceLostBy(String n) {
    return 'आप $n से हारे';
  }

  @override
  String get raceTied => 'बराबरी';

  @override
  String raceStreak(String n) {
    return 'लगातार जीत: $n';
  }

  @override
  String get raceYou => 'आप';

  @override
  String get shareAppTitle => 'SNAKE CLASSIC शेयर करें';

  @override
  String get shareAppSub => 'गेम किसी दोस्त को भेजें';

  @override
  String get shareAppText => 'Snake Classic में मेरा स्कोर तोड़कर दिखाओ!';

  @override
  String get shareScoreLabel => 'मेरा स्कोर शेयर करें';

  @override
  String shareScoreText(String score) {
    return 'Snake Classic में मेरा स्कोर $score है। क्या तुम इसे तोड़ सकते हो?';
  }

  @override
  String get shareRoomLabel => 'रूम कोड शेयर करें';

  @override
  String shareRoomText(String code) {
    return 'Snake Classic में मुझसे मुकाबला करो! मेरा रूम कोड है $code';
  }

  @override
  String get updCheckTitle => 'अपडेट देखें';

  @override
  String updCheckVersion(String version) {
    return 'वर्शन $version';
  }

  @override
  String get updCheckChecking => 'जाँच हो रही है…';

  @override
  String get updCheckUpToDate => 'आपके पास सबसे नया वर्शन है';

  @override
  String get updCheckFailed => 'जाँच नहीं हो सकी। बाद में फिर कोशिश करें।';

  @override
  String get notifBlockedTitle => 'नोटिफ़िकेशन बंद हैं';

  @override
  String get notifBlockedSub =>
      'आपका फ़ोन इन्हें रोक रहा है। चालू करने के लिए टैप करें।';

  @override
  String get updateFailedTitle => 'अपडेट पूरा नहीं हुआ';

  @override
  String get updateFailedBody =>
      'आपकी प्रगति सुरक्षित है और आप खेलना जारी रख सकते हैं। फिर कोशिश करें, या Google Play से अपडेट करें।';

  @override
  String get updateOpenPlay => 'Google Play खोलें';

  @override
  String get continueRunTitle => 'अपना गेम जारी रखें?';

  @override
  String continueRunBody(String score, String level) {
    return 'स्कोर $score, लेवल $level. आपका साँप वहीं है जहाँ आपने छोड़ा था।';
  }

  @override
  String get continueRunNew => 'नया गेम';

  @override
  String get mazesTitle => 'भूलभुलैया';

  @override
  String get mazesHow =>
      '20 भूलभुलैया, हर एक में 3 जान। तीनों बचाएँ और 3 सितारे पाएँ।';

  @override
  String mazeName(String n) {
    return 'भूलभुलैया $n';
  }

  @override
  String mazeGoal(String n) {
    return 'पार करने के लिए $n खाएँ';
  }

  @override
  String get mazeCleared => 'भूलभुलैया पार';

  @override
  String get mazeNext => 'अगली';

  @override
  String get mazeAll => 'सभी भूलभुलैया';

  @override
  String mazeStars(String n) {
    return '3 में से $n सितारे';
  }

  @override
  String get mazeLocked => 'पहले पिछली भूलभुलैया पार करें';

  @override
  String get stepTitle => 'स्टेप मोड';

  @override
  String get stepHow =>
      'साँप तभी चलता है जब आप चलाते हैं। चालें ख़त्म होने से पहले सेब तक पहुँचें।';

  @override
  String get stepStart => 'एक स्वाइप या टैप = एक चाल';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चालें',
      one: '$n चाल',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'चालें ख़त्म';

  @override
  String get stepOutLine => 'चालें ख़त्म। सेब इंतज़ार करता रहा।';

  @override
  String get stepBoxedTitle => 'फँस गए';

  @override
  String get stepBoxedLine => 'हर तरफ़ साँप। पूरा आपका ही।';

  @override
  String get goalsTitle => 'पहले लक्ष्य';

  @override
  String goalEat(int n) {
    return '$n सेब खाएँ';
  }

  @override
  String goalScore(int n) {
    return 'एक गेम में $n अंक बनाएँ';
  }

  @override
  String get goalPowerUp => 'एक पावर-अप पकड़ें';

  @override
  String goalPlay(int n) {
    return '$n गेम खेलें';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n और बाकी',
      one: 'आख़िरी लक्ष्य',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लक्ष्य पूरा! $n और बाकी',
      one: 'लक्ष्य पूरा! बस आख़िरी बाकी',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'सभी 6 पहले लक्ष्य पूरे करें और अंकुर साँप पाएँ';

  @override
  String get goalsAllDone => 'सभी पहले लक्ष्य पूरे';

  @override
  String get goalsEarned => 'अंकुर साँप आपका हुआ';

  @override
  String get skinSprout => 'अंकुर साँप';

  @override
  String get skinSproutDesc => 'सिर पर दो पत्तियों वाला छोटा हरा साँप';

  @override
  String get streakForgiven => 'एक दिन छूटे तो कोई बात नहीं';

  @override
  String goBestThenMode(String mode) {
    return 'नया रिकॉर्ड! अब $mode आज़माएँ';
  }

  @override
  String get practiceTitle => 'वही पल फिर आज़माएँ';

  @override
  String get practiceHow => 'अभ्यास। यहाँ कुछ नहीं गिना जाता।';

  @override
  String get practiceMadeIt => 'कर दिखाया';

  @override
  String get practiceAgain => 'फिर आज़माएँ';

  @override
  String get practiceBack => 'वापस';

  @override
  String get dailyBoardTitle => 'आज का बोर्ड';

  @override
  String get dailyBoardHow =>
      'सबके लिए एक ही बोर्ड और एक ही खाना। आपका सबसे अच्छा गेम गिना जाता है।';

  @override
  String get dailyBoardToday => 'आज';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खिलाड़ी',
      one: '$n खिलाड़ी',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'आज का बेस्ट: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return '$total में से $rankवाँ स्थान';
  }

  @override
  String get dailyBoardSee => 'रैंकिंग देखें';

  @override
  String get dailyBoardNotPlayed => 'यहाँ आपका कोई गेम नहीं';

  @override
  String get dailyBoardWaiting => 'आपका सबसे अच्छा गेम अभी भेजा नहीं गया';

  @override
  String get dailyBoardEmpty => 'यह बोर्ड किसी ने नहीं खेला';
}
