// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get settingsSectionLanguage => 'NGÔN NGỮ';

  @override
  String get languageSystemDefault => 'Mặc định hệ thống';

  @override
  String get languageSystemDefaultSubtitle => 'Theo ngôn ngữ của thiết bị';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get mpOpponent => 'Đối thủ';

  @override
  String get mpTimeUpDraw => 'Hết giờ — hòa nhau!';

  @override
  String get mpTimeUpYouWon => 'Hết giờ — bạn cao điểm hơn.';

  @override
  String get mpTimeUpYouLost => 'Hết giờ — đối thủ cao điểm hơn.';

  @override
  String get mpMutualCrashDraw => 'Cả hai rắn cùng đâm — hòa nhau!';

  @override
  String get mpMutualCrashYouWon =>
      'Cả hai rắn cùng đâm — bạn thắng nhờ điểm cao hơn.';

  @override
  String get mpMutualCrashYouLost =>
      'Cả hai rắn cùng đâm — đối thủ thắng nhờ điểm cao hơn.';

  @override
  String get mpMatchCancelled => 'Trận đấu đã bị hủy.';

  @override
  String get mpLastSnakeStanding => 'Đối thủ đã đâm. Bạn là chú rắn cuối cùng!';

  @override
  String get mpDeathWall => 'Bạn đã đâm vào tường.';

  @override
  String get mpDeathSelf => 'Bạn đã đâm vào chính mình.';

  @override
  String get mpDeathOpponent => 'Bạn đã đâm vào đối thủ.';

  @override
  String get mpDeathHeadOn => 'Đâm đầu trực diện!';

  @override
  String get mpDeathForfeit => 'Mất kết nối quá lâu — bạn bị xử thua.';

  @override
  String get mpBetterLuck => 'Chúc bạn may mắn lần sau!';

  @override
  String get mpRewardProcessing => 'Đang xử lý phần thưởng…';

  @override
  String mpCoinReward(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count xu',
    );
    return '$_temp0';
  }

  @override
  String get mpLeaveGameTitle => 'Rời trận?';

  @override
  String get mpLeaveGameBody =>
      'Trận đấu vẫn tiếp tục trên máy chủ — rời đi là bị xử thua.';

  @override
  String get mpLeave => 'Rời đi';

  @override
  String get mpReconnecting => 'ĐANG KẾT NỐI LẠI…';

  @override
  String get mpReconnectingBody => 'Trận đấu vẫn đang diễn ra trên máy chủ.';

  @override
  String get mpGetReady => 'SẴN SÀNG';

  @override
  String get mpDroppingIntoArena => 'Đang đưa bạn vào đấu trường…';

  @override
  String get mpWaitingPlayer => 'Đang chờ…';

  @override
  String get mpOut => 'LOẠI';

  @override
  String get mpLength => 'ĐỘ DÀI';

  @override
  String get mpReconnectingInline => 'đang kết nối lại…';

  @override
  String get puSpeedBoost => 'Tăng tốc';

  @override
  String get puInvincibility => 'Bất tử';

  @override
  String get puScoreMultiplier => 'Nhân điểm';

  @override
  String get puSlowMotion => 'Làm chậm';

  @override
  String get homeNoAdReady => 'Chưa có quảng cáo — thử lại sau vài giây nhé.';

  @override
  String get homeFreeSpeedBoostTitle => 'Tăng tốc miễn phí';

  @override
  String get homeFreeSpeedBoostBody =>
      'Xem một quảng cáo ngắn để thêm bổ trợ Tăng tốc miễn phí vào hành trang. Bổ trợ sẽ kích hoạt sau 5 giây đầu của ván tới.';

  @override
  String get homeNotNow => 'Để sau';

  @override
  String get homeWatchAd => 'Xem quảng cáo';

  @override
  String get homeFreeSpeedBoostAdded =>
      'Đã thêm Tăng tốc miễn phí vào hành trang!';

  @override
  String get homeAdNotFinished =>
      'Quảng cáo chưa hết — hãy xem hết để nhận thưởng.';

  @override
  String get homeStartPlaying => 'BẮT ĐẦU CHƠI';

  @override
  String get settingsSectionVisual => 'HÌNH ẢNH';

  @override
  String get settingsSectionNotifications => 'THÔNG BÁO';

  @override
  String get settingsSectionUserProfile => 'HỒ SƠ NGƯỜI CHƠI';

  @override
  String get settingsSectionHelp => 'HƯỚNG DẪN';

  @override
  String get settingsSectionLegal => 'PHÁP LÝ';

  @override
  String get settingsSectionPremium => 'TÍNH NĂNG CAO CẤP';

  @override
  String get settingsSnapMovement => 'Di chuyển từng ô';

  @override
  String get settingsSnapMovementSubtitle =>
      'Rắn đi từng ô như bản gốc. Vừa bấm là rẽ ngay.';

  @override
  String get gameTurnLeft => 'Rẽ trái';

  @override
  String get gameTurnRight => 'Rẽ phải';

  @override
  String get gameTurnControls => 'Nút rẽ';

  @override
  String get gameJoystick => 'Cần gạt';

  @override
  String get gameJoystickHint => 'Đẩy để lái';

  @override
  String get wtControlOptionsTitle => 'Không thích vuốt?';

  @override
  String get wtControlOptionsMsg =>
      'Thích bấm nút hơn? Tạm dừng rồi chọn D-Pad, hai Nút rẽ lớn hoặc Cần gạt di động. Bật Di chuyển từng ô nếu muốn rắn rẽ ngay khi bạn bấm. Tất cả cũng có trong Cài đặt → Điều khiển.';

  @override
  String get insTurnButtons => 'Nút rẽ';

  @override
  String get insTurnButtonsDesc =>
      'Hai nút lớn ở hai góc: rẽ trái, rẽ phải. Không bao giờ quay ngược';

  @override
  String get insJoystick => 'Cần gạt';

  @override
  String get insJoystickDesc =>
      'Chạm bất kỳ đâu trong vùng điều khiển rồi trượt lên, xuống, trái hoặc phải';

  @override
  String get insSnap => 'Di chuyển từng ô';

  @override
  String get insSnapDesc => 'Rắn đi từng ô như bản gốc, vừa bấm là rẽ ngay';

  @override
  String get settingsOnScreenControls => 'Nút trên màn hình';

  @override
  String get settingsOnScreenControlsDesc =>
      'D-Pad, Nút rẽ hoặc Cần gạt — chọn trong Bố cục nút';

  @override
  String get settingsDPadPosition => 'Vị trí D-Pad';

  @override
  String get settingsDesktopControls => 'Điều khiển trên máy tính/web';

  @override
  String get settingsArrowKeys => 'Phím mũi tên';

  @override
  String get settingsWasdKeys => 'Phím WASD';

  @override
  String get settingsSpacebar => 'Phím cách';

  @override
  String get settingsMouseClick => 'Nhấp chuột';

  @override
  String get settingsChangeDirection => 'Đổi hướng';

  @override
  String get settingsPauseResume => 'Tạm dừng/Chơi tiếp';

  @override
  String get settingsTouchControlsIfAvailable => 'Điều khiển cảm ứng (nếu có)';

  @override
  String get settingsTouchControls => 'Điều khiển cảm ứng';

  @override
  String get settingsSwipeGestures => 'Cử chỉ vuốt';

  @override
  String get settingsTapScreen => 'Chạm màn hình';

  @override
  String get settingsSwipeUp => 'Vuốt lên ↑';

  @override
  String get settingsSwipeDown => 'Vuốt xuống ↓';

  @override
  String get settingsSwipeLeft => 'Vuốt trái ←';

  @override
  String get settingsSwipeRight => 'Vuốt phải →';

  @override
  String get settingsMoveSnakeUp => 'Cho rắn đi lên';

  @override
  String get settingsMoveSnakeDown => 'Cho rắn đi xuống';

  @override
  String get settingsMoveSnakeLeft => 'Cho rắn sang trái';

  @override
  String get settingsMoveSnakeRight => 'Cho rắn sang phải';

  @override
  String get settingsGameModeLocked => 'Chơi xong ván này để đổi chế độ chơi';

  @override
  String get settingsEasyNote =>
      'Xu, XP và thành tựu vẫn được tính ở mức Dễ — chỉ kỷ lục và bảng xếp hạng là không.';

  @override
  String get settingsDifficultyLocked => 'Chơi xong ván này để đổi độ khó.';

  @override
  String get settingsBoardSizeLocked => 'Chơi xong ván này để đổi cỡ bàn chơi';

  @override
  String get settingsCrashFeedbackSubtitle => 'Thời gian hiện lý do va chạm';

  @override
  String get settingsScreenShake => 'Rung màn hình';

  @override
  String get settingsScreenShakeSubtitle =>
      'Rung màn hình khi va chạm và có sự kiện trong ván';

  @override
  String get settingsBrowseThemes => 'XEM CÁC CHỦ ĐỀ';

  @override
  String get settingsSnakeTrail => 'Hiệu ứng vệt sáng';

  @override
  String get settingsSnakeTrailSubtitle => 'Bật vệt sáng lấp lánh phía sau rắn';

  @override
  String get settingsSectionDisplay => 'MÀN HÌNH';

  @override
  String get settingsDisplayHz => 'Hz';

  @override
  String settingsDisplayUpTo(String rate) {
    return 'tối đa $rate Hz';
  }

  @override
  String get settingsDisplayReading => 'Đang đọc màn hình…';

  @override
  String get settingsDisplayCurrentCaption =>
      'Tần số quét hiện tại của màn hình.';

  @override
  String settingsDisplaySystemCapNote(String rate) {
    return 'Điện thoại đang giữ Snake Classic ở $rate Hz. Để tăng lên, hãy đặt tần số quét màn hình ở mức Cao trong cài đặt màn hình của điện thoại.';
  }

  @override
  String get settingsDisplayBatteryNote =>
      'Đang bật tiết kiệm pin, nên màn hình có thể giữ tần số tiêu chuẩn cho đến khi bạn tắt chế độ này.';

  @override
  String get settingsDisplayThermalNote =>
      'Thiết bị đang ấm lên. Máy có thể giữ tần số thấp hơn một lúc để hạ nhiệt, điều này là bình thường.';

  @override
  String get settingsDisplaySingleRateNote =>
      'Màn hình này chỉ có một tần số quét nên không có gì để mở thêm. Trò chơi đã mượt hết mức có thể trên thiết bị này.';

  @override
  String get settingsDisplayFooter =>
      'Snake Classic chạy ở 60 Hz trừ khi bạn bật tần số cao hơn trong mục Âm thanh & cảm giác. Tần số cao trông mượt hơn nhưng tốn pin hơn, và chế độ tiết kiệm pin của thiết bị luôn được ưu tiên.';

  @override
  String get settingsDisplaySupportedTitle => 'MÀN HÌNH NÀY';

  @override
  String get settingsNotifDailyReminder => 'Nhắc nhở hằng ngày';

  @override
  String get settingsNotifTournament => 'Thông báo giải đấu';

  @override
  String get settingsNotifAchievement => 'Mở khóa thành tựu';

  @override
  String get settingsNotifSocial => 'Tin từ bạn bè';

  @override
  String get settingsNotifSpecialEvents => 'Sự kiện đặc biệt';

  @override
  String get settingsNotSet => 'Chưa đặt';

  @override
  String get settingsUsername => 'Tên người chơi';

  @override
  String get settingsGuestAccount => 'Tài khoản khách';

  @override
  String get accountSwitchTitle => 'Đăng nhập vào tài khoản đã có?';

  @override
  String get accountSwitchBody =>
      'Nếu tài khoản này từng chơi Snake Classic, tiến trình của nó sẽ được khôi phục và là tiến trình bạn giữ. Xu, điểm và thống kê trên thiết bị này sẽ không được chuyển sang.\n\nNếu muốn giữ tiến trình trên thiết bị này, hãy dùng một tài khoản bạn chưa từng chơi.';

  @override
  String get accountSwitchConfirm => 'Vẫn đăng nhập';

  @override
  String get settingsAuthenticatedAccount => 'Tài khoản đã xác thực';

  @override
  String get accountNotBackedUpTitle => 'Chưa được sao lưu';

  @override
  String get accountNotBackedUpBody =>
      'Tiến trình này gắn với bản cài đặt hiện tại. Hãy đăng nhập để lấy lại sau khi cài lại hoặc đổi điện thoại.';

  @override
  String get settingsChangeUsername => 'ĐỔI TÊN NGƯỜI CHƠI';

  @override
  String get settingsGuestSignInHint =>
      'Đăng nhập để giữ tiến trình và chơi cùng bạn bè';

  @override
  String get settingsUsernameVisibleHint =>
      'Tên của bạn hiện với bạn bè và trên bảng xếp hạng';

  @override
  String get settingsReplayTutorial => 'XEM LẠI HƯỚNG DẪN';

  @override
  String get settingsReplayTutorialSubtitle =>
      'Xem lại phần giới thiệu sảnh hoặc hướng dẫn chơi';

  @override
  String get settingsAboutCredits => 'THÔNG TIN & TÁC GIẢ';

  @override
  String get settingsAboutCreditsSubtitle => 'Phiên bản, tác giả và liên kết';

  @override
  String get settingsRateApp => 'ĐÁNH GIÁ SNAKE CLASSIC';

  @override
  String get settingsRateAppSubtitleIos =>
      'Thích trò chơi? Hãy để lại đánh giá trên App Store';

  @override
  String get settingsRateAppSubtitle =>
      'Thích trò chơi? Hãy để lại đánh giá nhé!';

  @override
  String get settingsAdPrivacy => 'QUYỀN RIÊNG TƯ & QUẢNG CÁO';

  @override
  String get settingsAdPrivacySubtitle =>
      'Quản lý đồng ý quảng cáo cá nhân hóa';

  @override
  String get settingsAdPrivacyUnavailable =>
      'Hiện chưa có tùy chọn quyền riêng tư quảng cáo.';

  @override
  String get settingsReplayDialogTitle => 'Xem lại hướng dẫn';

  @override
  String get settingsReplayDialogBody => 'Bạn muốn xem lại phần hướng dẫn nào?';

  @override
  String get settingsHomeTour => 'Giới thiệu sảnh';

  @override
  String get settingsGameTutorial => 'Hướng dẫn chơi';

  @override
  String get settingsPrivacyPolicyTitle => 'Chính sách quyền riêng tư';

  @override
  String get settingsPrivacyPolicyButton => 'CHÍNH SÁCH QUYỀN RIÊNG TƯ';

  @override
  String get settingsTermsTitle => 'Điều khoản sử dụng';

  @override
  String get settingsTermsButton => 'ĐIỀU KHOẢN SỬ DỤNG';

  @override
  String get legalAutoRenewDisclosureAppStore =>
      'Khoản thanh toán được tính vào tài khoản App Store của bạn khi xác nhận mua. Gói đăng ký tự động gia hạn với cùng mức giá và thời hạn, trừ khi bạn hủy ít nhất 24 giờ trước khi kết thúc kỳ hiện tại. Sau khi mua, bạn có thể quản lý hoặc hủy bất cứ lúc nào trong phần cài đặt tài khoản.';

  @override
  String get legalAutoRenewDisclosureGooglePlay =>
      'Khoản thanh toán được tính vào tài khoản Google Play của bạn khi xác nhận mua. Gói đăng ký tự động gia hạn với cùng mức giá và thời hạn, trừ khi bạn hủy ít nhất 24 giờ trước khi kết thúc kỳ hiện tại. Sau khi mua, bạn có thể quản lý hoặc hủy bất cứ lúc nào trong phần cài đặt gói đăng ký của Google Play.';

  @override
  String get legalTermsEulaLink => 'Điều khoản sử dụng (EULA)';

  @override
  String get settingsChangeUsernameTitle => 'Đổi tên người chơi';

  @override
  String get settingsCurrentLabel => 'Hiện là:';

  @override
  String get settingsUsernameDialogBody =>
      'Chọn một tên riêng đại diện cho bạn trong trò chơi.';

  @override
  String get settingsEnterNewUsername => 'Nhập tên mới';

  @override
  String get settingsUsernameRules =>
      '• 3-20 ký tự\n• Bắt đầu bằng chữ cái\n• Chỉ gồm chữ cái, chữ số và dấu gạch dưới';

  @override
  String get settingsUsernameUpdateFailed => 'Không cập nhật được tên';

  @override
  String settingsUsernameUpdated(String name) {
    return 'Đã đổi tên thành “$name”';
  }

  @override
  String get settingsUpdate => 'Cập nhật';

  @override
  String get settingsProTitle => 'Snake Classic Pro';

  @override
  String get settingsPremiumStatus => 'Trạng thái Pro';

  @override
  String get settingsActiveSubscription => 'Gói đang hoạt động';

  @override
  String get settingsUnlockPremium => 'Mở khóa tính năng cao cấp';

  @override
  String settingsRenews(String date) {
    return 'Gia hạn $date';
  }

  @override
  String get settingsProBadge => 'PRO';

  @override
  String get settingsUpgradeToPro => 'Nâng cấp Pro';

  @override
  String get settingsRestorePurchases => 'Khôi phục giao dịch';

  @override
  String get settingsPurchaseHistory => 'Lịch sử mua hàng';

  @override
  String get settingsSnakeCosmetics => 'Trang trí cho rắn';

  @override
  String get settingsBattlePass => 'Vé mùa';

  @override
  String settingsTier(int tier) {
    return 'Bậc $tier';
  }

  @override
  String get settingsRestoring => 'Đang khôi phục giao dịch...';

  @override
  String get settingsRestored => 'Đã khôi phục giao dịch!';

  @override
  String get settingsRestoreFailed =>
      'Không khôi phục được giao dịch. Vui lòng thử lại.';

  @override
  String get settingsNoPurchases => 'Chưa có giao dịch nào';

  @override
  String get settingsUnknown => 'Không rõ';

  @override
  String settingsStatusLine(String status) {
    return 'Kết quả: $status';
  }

  @override
  String settingsDateLine(String date) {
    return 'Ngày: $date';
  }

  @override
  String settingsPurchaseNumber(int number) {
    return 'Giao dịch #$number';
  }

  @override
  String get settingsDataParseError => 'Lỗi đọc dữ liệu';

  @override
  String get settingsClose => 'Đóng';

  @override
  String get settingsHistoryLoadFailed => 'Không tải được lịch sử mua hàng';

  @override
  String get settingsUnknownDate => 'Không rõ ngày';

  @override
  String get mpLobbyNoFriends =>
      'Chưa có bạn bè — hãy thêm bạn ở màn hình Bạn bè!';

  @override
  String mpLobbyInviteFriendTo(Object code) {
    return 'Mời bạn bè vào phòng $code';
  }

  @override
  String mpLobbyInviteSent(Object name) {
    return '🎮 Đã gửi lời mời đến $name!';
  }

  @override
  String get mpLobbyInviteFailed => 'Không gửi được lời mời — hãy thử lại';

  @override
  String get mpLobbyOffline =>
      'Bạn đang offline. Chơi nhiều người cần có mạng.';

  @override
  String get mpLobbyGo => 'VÀO!';

  @override
  String get mpLobbyGetReady => 'Chuẩn bị nào!';

  @override
  String get mpLobbyRoomCodeCopied => 'Đã sao chép mã phòng!';

  @override
  String get mpLobbyFinding => 'ĐANG TÌM...';

  @override
  String get mpLobbySearching => 'ĐANG TÌM NGƯỜI CHƠI...';

  @override
  String mpLobbyModePlayers(num count, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count người',
    );
    return '$mode • $_temp0';
  }

  @override
  String mpLobbyQueuePosition(Object position) {
    return 'Vị trí trong hàng: $position';
  }

  @override
  String get mpLobbyConnectionLostTitle => 'MẤT KẾT NỐI';

  @override
  String get mpLobbyConnectionLostBody =>
      'Bạn bị mất mạng trong lúc tìm trận.\nHãy kiểm tra Wi-Fi hoặc dữ liệu di động rồi thử lại.';

  @override
  String get mpLobbyTimedOutTitle => 'CHƯA TÌM ĐƯỢC TRẬN';

  @override
  String get mpLobbyTimedOutBody =>
      'Lần tìm này lâu hơn bình thường.\nHãy thử lại — thường chỉ mất chưa đầy một phút.';

  @override
  String get mpLobbyWaitingForConnection =>
      'Mất kết nối — đang chờ kết nối lại…';

  @override
  String get mpLobbyUnreachableTitle => 'KHÔNG KẾT NỐI ĐƯỢC MÁY CHỦ';

  @override
  String get mpLobbyUnreachableBody =>
      'Không thể kết nối đến máy chủ.\nHãy kiểm tra mạng rồi thử lại.';

  @override
  String get mpLobbyGoBack => 'QUAY LẠI';

  @override
  String get mpLobbyTryAgain => 'THỬ LẠI';

  @override
  String get mpLobbyJoinRoom => 'VÀO PHÒNG';

  @override
  String get mpLobbyEnterRoomCode => 'Nhập mã phòng';

  @override
  String get mpLobbyWaitingForPlayer => 'Đang chờ người chơi...';

  @override
  String get mpLobbyStartGame => 'BẮT ĐẦU';

  @override
  String get mpLobbyWaitingForHost => 'Đang chờ chủ phòng bắt đầu...';

  @override
  String get mpLobbyReadyDone => 'SẴN SÀNG!';

  @override
  String get mpModeClassicDesc => 'Trận đấu rắn truyền thống';

  @override
  String get mpModeSpeedDesc => 'Tốc độ tăng dần theo thời gian';

  @override
  String get mpModeSurvivalDesc => 'Rắn sống cuối cùng sẽ thắng';

  @override
  String get mpModePowerUpDesc => 'Bổ trợ ở khắp nơi!';

  @override
  String get mpStatusWaiting => 'Đang chờ';

  @override
  String get mpStatusReady => 'Sẵn sàng';

  @override
  String get mpStatusPlaying => 'Đang đấu';

  @override
  String get mpStatusCrashed => 'Đã đâm';

  @override
  String get mpStatusDisconnected => 'Mất kết nối';

  @override
  String get goNoAdAvailable => 'Hiện chưa có quảng cáo, thử lại sau chút nhé';

  @override
  String goCoinsDoubled(Object count) {
    return '🎉 Nhân đôi xu — +$count xu thưởng!';
  }

  @override
  String goAdBonusCoins(Object count) {
    return '🎉 +$count xu thưởng vì đã xem!';
  }

  @override
  String goClaimedTotal(Object count) {
    return 'Đã nhận $count xu từ thử thách hằng ngày!';
  }

  @override
  String get goRibbonTournamentSubmitted => 'ĐÃ GỬI ĐIỂM GIẢI ĐẤU!';

  @override
  String get goRibbonTournamentFailed => 'CHƯA GỬI ĐƯỢC ĐIỂM — KIỂM TRA MẠNG';

  @override
  String get goRibbonTournamentSubmitting => 'ĐANG GỬI ĐIỂM GIẢI ĐẤU…';

  @override
  String goAdNoticeRewarded(Object count) {
    return 'Quảng cáo ngắn trước ván tới · +$count xu';
  }

  @override
  String get goAdNoticeInterstitial => 'Có quảng cáo ngắn trước ván tới';

  @override
  String get adBreakStarting => 'Quảng cáo sắp chạy…';

  @override
  String get storeTabPro => 'Pro';

  @override
  String get storeTabCoins => 'Xu';

  @override
  String get storeTabThemes => 'Chủ đề';

  @override
  String get storeTabSkins => 'Skin';

  @override
  String get storeTabTrails => 'Vệt sáng';

  @override
  String get storeTabPowerUps => 'Bổ trợ';

  @override
  String storeBonusMultiplier(Object multiplier) {
    return 'XU x$multiplier';
  }

  @override
  String get storeSubscribeBeforePromoEnds =>
      'Đăng ký trước khi Pro miễn phí kết thúc';

  @override
  String get storeMonthly => 'Gói tháng';

  @override
  String get storeYearly => 'Gói năm';

  @override
  String get storePerMonth => '/tháng';

  @override
  String get storePerYear => '/năm';

  @override
  String storeFreeTrialBadge(Object days) {
    return 'Dùng thử miễn phí $days ngày';
  }

  @override
  String get storeStartFreeTrial => 'Bắt đầu dùng thử miễn phí';

  @override
  String storePlanDisplayName(Object title) {
    return '$title';
  }

  @override
  String get storeVerifyingEllipsis => 'Đang xác minh…';

  @override
  String get storeYoureOnFreePro => 'Bạn đang dùng Pro miễn phí!';

  @override
  String get storeFreePro => 'Pro miễn phí';

  @override
  String get storeProMonthly => 'Pro gói tháng';

  @override
  String get storeKeepPro => 'Giữ Pro — Đăng ký';

  @override
  String get storePromoBadge => 'ƯU ĐÃI';

  @override
  String get storeEndingSoon => 'Sắp kết thúc';

  @override
  String storeEndsInDh(Object days, Object hours) {
    return 'Còn $days ngày $hours giờ';
  }

  @override
  String storeEndsInHm(Object hours, Object minutes) {
    return 'Còn $hours giờ $minutes phút';
  }

  @override
  String storeEndsInM(Object minutes) {
    return 'Còn $minutes phút';
  }

  @override
  String storeInitiatingPurchase(Object name) {
    return 'Đang bắt đầu mua $name...';
  }

  @override
  String get storeSubNotAvailable =>
      'Chưa có gói đăng ký này. Vui lòng thử lại sau.';

  @override
  String get storePurchaseFailed => 'Mua không thành công. Hãy thử lại.';

  @override
  String get storePurchasePending =>
      'Đang chờ thanh toán. Món bạn mua sẽ mở khóa ngay khi cửa hàng xác nhận.';

  @override
  String get storeBuyCoins => 'Mua Xu Rắn';

  @override
  String get storeEarnFreeCoins => 'Kiếm xu miễn phí';

  @override
  String get storeEarnPlay => 'Chơi một ván';

  @override
  String get storeEarnPlayReward => '5 xu mỗi ván';

  @override
  String get storeEarnDaily => 'Đăng nhập hằng ngày';

  @override
  String get storeEarnDailyReward => '10-50 xu mỗi ngày';

  @override
  String get storeEarnAchievements => 'Thành tựu';

  @override
  String get storeEarnAchievementsReward => '25-100 xu';

  @override
  String get storeEarnTournaments => 'Giải đấu';

  @override
  String get storeEarnTournamentsReward => 'Từ 100 xu';

  @override
  String get storePopularBadge => 'PHỔ BIẾN';

  @override
  String storeBuyItem(Object name) {
    return 'Mua $name';
  }

  @override
  String storeBuyCoinsBody(Object coins, Object price) {
    return 'Mua $coins với giá $price?';
  }

  @override
  String storeBuyForPrice(Object price) {
    return 'Mua - $price';
  }

  @override
  String storeInitiatingFor(Object name) {
    return 'Đang bắt đầu mua $name...';
  }

  @override
  String get storeProductNotAvailable =>
      'Chưa có sản phẩm này. Vui lòng thử lại sau.';

  @override
  String get storeUnlockedWithPro => 'Đã mở khóa nhờ Pro';

  @override
  String get storeIncludedWithPro => 'Có trong Snake Classic Pro';

  @override
  String get storeProBannerThemesOwned =>
      'Mọi chủ đề ở đây đều có trong gói của bạn.';

  @override
  String get storeProBannerThemesUpsell =>
      'Đăng ký Pro để mở khóa mọi chủ đề ở đây — không cần mua lẻ.';

  @override
  String get storeProBannerSkinsOwned =>
      'Mọi skin ở đây đều có trong gói của bạn.';

  @override
  String get storeProBannerSkinsUpsell =>
      'Đăng ký Pro để mở khóa mọi skin ở đây — không cần mua lẻ.';

  @override
  String get storeProBannerTrailsOwned =>
      'Mọi vệt sáng ở đây đều có trong gói của bạn.';

  @override
  String get storeProBannerTrailsUpsell =>
      'Đăng ký Pro để mở khóa mọi vệt sáng ở đây — không cần mua lẻ.';

  @override
  String get storePremiumThemes => 'Chủ đề cao cấp';

  @override
  String get storeFreeThemes => 'Miễn phí';

  @override
  String get storeFreeThemesSubtitle =>
      'Luôn có sẵn — đổi lại lúc nào cũng được.';

  @override
  String get storeAllThemesBundle => 'Gói trọn bộ chủ đề';

  @override
  String get storeAllThemesBundleSubtitle =>
      'Cả 6 chủ đề cao cấp · tiết kiệm 33%';

  @override
  String get storeRemoveAdsTitle => 'Gỡ quảng cáo';

  @override
  String get storeRemoveAdsSubtitle =>
      'Mua một lần · không còn banner hay quảng cáo bật lên. Quảng cáo nhận thưởng vẫn tùy bạn chọn.';

  @override
  String get storeRemoveAdsOwned => 'ĐÃ GỠ QUẢNG CÁO';

  @override
  String get storePillVerifying => 'XÁC MINH…';

  @override
  String get storePillOwned => 'ĐÃ CÓ';

  @override
  String storeCoinPrice(String coins) {
    return '$coins¢';
  }

  @override
  String get storePillFree => 'MIỄN PHÍ';

  @override
  String get storePillActive => 'ĐÃ CHỌN';

  @override
  String get storePillApply => 'ÁP DỤNG';

  @override
  String get storeThemeDescClassic => 'Diện mạo nguyên bản';

  @override
  String get storeThemeDescModern => 'Gọn gàng, tối giản';

  @override
  String get storeThemeDescNeon => 'Những đêm neon rực rỡ';

  @override
  String get storeThemeDescRetro => 'Arcade neon thập niên 80';

  @override
  String get storeThemeDescSpace => 'Trời sao vũ trụ';

  @override
  String get storeThemeDescOcean => 'Sắc xanh biển sâu';

  @override
  String get storeThemeDescCyberpunk => 'Xanh lơ rực & hồng';

  @override
  String get storeThemeDescForest => 'Rừng xanh ngọc lục bảo';

  @override
  String get storeThemeDescDesert => 'Hẻm núi + xanh xương rồng';

  @override
  String get storeThemeDescCrystal => 'Xanh pha lê băng giá';

  @override
  String get storeThemeDescMiamiNights => 'Hoàng hôn neon và đêm rợp bóng cọ';

  @override
  String get promoMiamiTitle => 'CHỦ ĐỀ MỚI';

  @override
  String promoMiamiBody(String date) {
    return 'Màn ra mắt game lớn nhất năm xứng đáng có một buổi hoàng hôn. Miami Nights đã đến: neon, hàng cọ và chú rắn hồng. Miễn phí cho mọi người đến $date.';
  }

  @override
  String promoMiamiSure(String date) {
    return 'Chắc chứ? Bây giờ không tốn gì cả, và bạn được chơi đến $date. Sau đó chủ đề sẽ được bán.';
  }

  @override
  String get promoMiamiSureYes => 'OK, thử luôn';

  @override
  String get promoMiamiSureNo => 'Không, cảm ơn';

  @override
  String get promoMiamiTry => 'Thử miễn phí';

  @override
  String promoSleightherBody(String date) {
    return 'Tuyết, cây thông và dây đèn ngay trên bàn chơi. Sleighther miễn phí cho mọi người đến $date, rồi sẽ biến mất.';
  }

  @override
  String storeThemeFreeUntil(String date) {
    return 'Miễn phí đến $date';
  }

  @override
  String storeUnlockFor(Object name, Object price) {
    return 'Mở $name với giá $price?';
  }

  @override
  String storeVerifyingPurchase(Object name) {
    return 'Đang xác minh giao dịch $name…';
  }

  @override
  String get storeThemeNotAvailable =>
      'Chưa có chủ đề này. Vui lòng thử lại sau.';

  @override
  String get storeItemNotAvailable => 'Chưa có món này. Vui lòng thử lại sau.';

  @override
  String storeEquippedToast(Object name) {
    return 'Đã chọn $name';
  }

  @override
  String storeCoinCosmeticBody(String name, String coins) {
    return 'Mở khóa $name vĩnh viễn với $coins xu?';
  }

  @override
  String storeCoinCosmeticBought(String name) {
    return 'Đã mua và chọn $name!';
  }

  @override
  String storeCoinCosmeticNeedMore(String coins) {
    return 'Bạn cần thêm $coins xu.';
  }

  @override
  String get storeCoinCosmeticSyncing =>
      'Số xu mới nhất của bạn vẫn đang đồng bộ. Thử lại sau chút nhé.';

  @override
  String get storeCoinCosmeticPriceChanged =>
      'Giá vừa thay đổi. Hãy xem giá mới rồi thử lại.';

  @override
  String get storeWeeklyPicks => 'Lựa chọn tuần này';

  @override
  String storeWeeklyPicksLine(String date) {
    return 'Ai cũng thấy cùng món, cùng giá. Món mới vào $date.';
  }

  @override
  String get storeWeeklySale => 'GIẢM GIÁ';

  @override
  String get storeCoinLadder => 'Thêm món mua bằng xu';

  @override
  String coinGoalAffordable(String item) {
    return 'Đủ xu mua: $item';
  }

  @override
  String coinGoalMissing(String coins, String item) {
    return '$coins¢ tới $item';
  }

  @override
  String get storeCoinCosmeticNeedsConnection =>
      'Mua bằng xu cần có kết nối mạng.';

  @override
  String get storePriceNoticeOfflineChip => 'OFFLINE';

  @override
  String get storePriceNoticeUsdChip => 'USD';

  @override
  String get storeOfflineNotice =>
      'Bạn đang offline. Mua hàng cần có kết nối mạng.';

  @override
  String get storeOfflineUsdNotice =>
      'Bạn đang offline nên giá hiện bằng đô la Mỹ và có thể khác giá tại nơi bạn ở. Mua hàng cần có kết nối mạng.';

  @override
  String get storeUsdPricesNotice =>
      'Không tải được giá từ cửa hàng nên giá hiện bằng đô la Mỹ và có thể khác giá tại nơi bạn ở.';

  @override
  String get storePurchaseNeedsConnection =>
      'Hiện không kết nối được cửa hàng. Hãy kiểm tra mạng rồi thử lại.';

  @override
  String get storeCoinCosmeticBusy =>
      'Cửa hàng đang bận. Bạn chưa bị trừ gì, hãy thử lại nhé.';

  @override
  String get storeCoinCosmeticUnavailable =>
      'Hiện không thể mua món này bằng xu.';

  @override
  String get dbItemSpeedBoost => 'Tăng tốc';

  @override
  String get dbItemXpBoost => '2× XP mùa giải · 24 giờ';

  @override
  String get dbItemThemeDay => 'Chủ đề cao cấp · 1 ngày';

  @override
  String get storeTrialStart => 'Thử 1 ngày · 2 quảng cáo';

  @override
  String get storeTrialOneLeft => 'Thử 1 ngày · còn 1 quảng cáo';

  @override
  String get storeTrialHalfToast =>
      'Xem thêm một quảng cáo là được dùng 1 ngày.';

  @override
  String storeTrialUnlockedToast(String name) {
    return 'Bạn được dùng $name trong 24 giờ!';
  }

  @override
  String get storePreview => 'Xem trước';

  @override
  String get storePreviewTitle => 'Xem trước';

  @override
  String get storePreviewInGame => 'Trong ván';

  @override
  String get storePreviewHome => 'Sảnh';

  @override
  String get storePreviewNote =>
      'Chỉ xem thôi. Không có gì thay đổi cho đến khi bạn mua hoặc áp dụng.';

  @override
  String storeTrialAgainIn(int days) {
    return 'Thử lại sau $days ngày';
  }

  @override
  String storeTrialEndsIn(int hours) {
    return 'Còn dùng được $hours giờ · mua để giữ luôn';
  }

  @override
  String bpXpBoostActive(int hours) {
    return '2× XP · còn $hours giờ';
  }

  @override
  String get storeFreeSpeedBoostInventory =>
      '🎉 Đã thêm Tăng tốc miễn phí vào kho đồ!';

  @override
  String get storeWatchAdTitle => 'Xem quảng cáo — nhận Tăng tốc miễn phí';

  @override
  String get storeWatchAdReady => 'Thêm 1 Tăng tốc vào hành trang';

  @override
  String get storeWatchAdNotReady => 'Hiện chưa có quảng cáo';

  @override
  String get puSpeedBoostDesc =>
      'Rắn nhanh hơn và 2× điểm trong 9 giây (trong giải đấu không có điểm thưởng).';

  @override
  String get puInvincibilityDesc =>
      'Đi xuyên tường và chính mình trong 8 giây.';

  @override
  String get puScoreMultiplierDesc => 'Gấp đôi điểm trong 13 giây.';

  @override
  String get puSlowMotionDesc =>
      'Làm chậm ván chơi để lái chuẩn hơn (10 giây).';

  @override
  String get puMagnet => 'Hút mồi';

  @override
  String get puMagnetDesc => 'Hút mồi ở gần vào miệng rắn (10 giây).';

  @override
  String get puRewind => 'Tua lại';

  @override
  String get puRewindDesc =>
      'Giữ sẵn đến khi bạn va chạm, rồi đưa bạn lùi lại 2 giây. Mỗi ván một lần.';

  @override
  String get storePowerUpsInfo =>
      'Mua bằng xu, rồi lắp một bổ trợ ở mục HÀNH TRANG trên màn hình Chuẩn bị trước ván — kích hoạt sau 5 giây chơi.';

  @override
  String get storePowerUps => 'Bổ trợ';

  @override
  String get storePowerUpBundles => 'Gói bổ trợ';

  @override
  String get storeBundlesSubtitle =>
      'Mở khóa nhiều loại bổ trợ với giá ưu đãi.';

  @override
  String storeOwnedCountBadge(Object count) {
    return 'x$count';
  }

  @override
  String get storeInsufficientCoins => 'Không đủ xu!';

  @override
  String storeBuyPowerUpBody(Object cost, Object name) {
    return 'Mua 1 $name với $cost xu?';
  }

  @override
  String storeBuyCostCoins(Object cost) {
    return 'Mua - $cost xu';
  }

  @override
  String get storePurchaseFailedRetry => 'Mua không thành công. Hãy thử lại.';

  @override
  String storeAddedToLoadout(Object name) {
    return 'Đã thêm $name vào hành trang!';
  }

  @override
  String storeCoinsAmount(Object count) {
    return '$count xu';
  }

  @override
  String get storeBuyUpper => 'MUA';

  @override
  String get storeNeedCoins => 'KHÔNG ĐỦ XU';

  @override
  String storeBundleUnlocked(Object name) {
    return 'Đã mở khóa $name!';
  }

  @override
  String get modeClassic => 'Cổ điển';

  @override
  String get modeZen => 'Chế độ Zen';

  @override
  String get modeSpeedChallenge => 'Thử thách tốc độ';

  @override
  String get modeMultiFood => 'Nhiều mồi';

  @override
  String get modeSurvival => 'Sinh tồn';

  @override
  String get modeTimeAttack => 'Đua thời gian';

  @override
  String get modePowerUpMadness => 'Bão bổ trợ';

  @override
  String get modePerfectGame => 'Ván hoàn hảo';

  @override
  String get modeClassicDesc => 'Rắn săn mồi cổ điển có tường';

  @override
  String get modeZenDesc => 'Không tường - rắn đi xuyên qua mép màn hình';

  @override
  String get modeSpeedChallengeDesc =>
      'Tốc độ tăng chóng mặt, thử thách tối đa';

  @override
  String get modeMultiFoodDesc => 'Nhiều mồi xuất hiện cùng lúc';

  @override
  String get modeSurvivalDesc => 'Sống sót lâu nhất có thể với số mạng có hạn';

  @override
  String get modeTimeAttackDesc => 'Ghi thật nhiều điểm trong thời gian có hạn';

  @override
  String get modePowerUpMadnessDesc =>
      'Bổ trợ xuất hiện dày đặc — cứ tận hưởng sự hỗn loạn';

  @override
  String get modePerfectGameDesc =>
      'Không bao giờ cắt qua đường đã đi. Chạm lại một ô cũ là hết ván.';

  @override
  String get diffEasy => 'Dễ';

  @override
  String get diffNormal => 'Thường';

  @override
  String get diffHard => 'Khó';

  @override
  String get diffEasyDesc =>
      'Rắn chậm hơn để làm quen. Điểm không lên bảng xếp hạng.';

  @override
  String get diffNormalDesc => 'Nhịp độ gốc của Snake Classic.';

  @override
  String get diffHardDesc => 'Vào đã nhanh, càng chơi càng nhanh.';

  @override
  String get themeClassic => 'Cổ điển';

  @override
  String get themeModern => 'Hiện đại';

  @override
  String get themeNeon => 'Neon';

  @override
  String get themeRetro => 'Retro';

  @override
  String get themeSpace => 'Vũ trụ';

  @override
  String get themeOcean => 'Biển';

  @override
  String get themeCyberpunk => 'Cyberpunk';

  @override
  String get themeForest => 'Rừng';

  @override
  String get themeDesert => 'Sa mạc';

  @override
  String get themeCrystal => 'Pha lê';

  @override
  String get themeMiamiNights => 'Miami Nights';

  @override
  String get themeSleighther => 'Sleighther';

  @override
  String get storeThemeDescSleighther =>
      'Chủ đề mùa đông có hạn: tuyết rơi và dây đèn';

  @override
  String get sleightherNotifTitle => 'Sleighther đã đến ❄️';

  @override
  String sleightherNotifBody(String date) {
    return 'Chủ đề mùa đông miễn phí, chỉ đến $date. Chạm để thử.';
  }

  @override
  String get dpadLeft => 'Trái';

  @override
  String get dpadCenter => 'Giữa';

  @override
  String get dpadRight => 'Phải';

  @override
  String get mpModeClassicBattle => 'Đấu cổ điển';

  @override
  String get mpModeSpeedRun => 'Đua tốc độ';

  @override
  String get mpModeSurvivalMode => 'Chế độ sinh tồn';

  @override
  String get mpModePowerUpMadnessName => 'Bão bổ trợ';

  @override
  String get commonClose => 'Đóng';

  @override
  String get commonRetry => 'Thử lại';

  @override
  String get pfSigningOut => 'Đang đăng xuất...';

  @override
  String get pfStatistics => 'Thống kê';

  @override
  String get pfReplays => 'Bản ghi';

  @override
  String get pfLoadingStats => 'Đang tải thống kê...';

  @override
  String get pfPowerUps => 'Bổ trợ';

  @override
  String get pfUpgradeTitle => 'Nâng cấp lên Google';

  @override
  String get pfUpgradeSubtitle => 'Lưu tiến trình và đồng bộ giữa các thiết bị';

  @override
  String get pfBenefitSync => 'Đồng bộ tiến trình';

  @override
  String get pfBenefitSyncSub => 'giữa các thiết bị';

  @override
  String get pfBenefitLeaderboards => 'Bảng xếp hạng quốc tế';

  @override
  String get pfBenefitLeaderboardsSub => 'đua tài toàn thế giới';

  @override
  String get pfBenefitSocial => 'Bạn bè & kết nối';

  @override
  String get pfBenefitSocialSub => 'giao lưu với người khác';

  @override
  String get pfSignInGoogle => 'Đăng nhập bằng Google';

  @override
  String get pfSignInApple => 'Đăng nhập bằng Apple';

  @override
  String pfReplaysSaved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã lưu $count bản ghi',
    );
    return '$_temp0';
  }

  @override
  String get pfAccountManagement => 'Quản lý tài khoản';

  @override
  String get pfSignOut => 'Đăng xuất';

  @override
  String get pfDeleteAccount => 'Xóa tài khoản';

  @override
  String get pfDangerZone => 'VÙNG NGUY HIỂM';

  @override
  String get pfDangerZoneNote =>
      'Xóa vĩnh viễn tài khoản và tiến trình của bạn. Không thể hoàn tác.';

  @override
  String get pfAppleUpgradeSuccess => 'Đã nâng cấp lên tài khoản Apple! 🎉';

  @override
  String get pfAppleIdInUse =>
      'Apple ID đó đã có tài khoản. Hãy đăng xuất rồi đăng nhập bằng Apple.';

  @override
  String get pfUpgradeFailed => 'Không nâng cấp được tài khoản. Hãy thử lại.';

  @override
  String get pfUpgradeError => 'Đã xảy ra lỗi khi nâng cấp tài khoản.';

  @override
  String get pfGoogleUpgradeSuccess => 'Đã nâng cấp lên tài khoản Google! 🎉';

  @override
  String get pfDeleteAccountTitle => 'Xóa tài khoản?';

  @override
  String pfDeleteAccountBody(Object storeName) {
    return 'Thao tác này xóa vĩnh viễn tài khoản của bạn và mọi thứ gắn với nó:\n\n• Kỷ lục và thống kê\n• Xu và các món đã mua\n• Chủ đề, skin, vệt sáng và bổ trợ\n• Tiến trình vé mùa và thử thách\n• Thứ hạng trên bảng xếp hạng và bạn bè\n\nKhông thể hoàn tác. Gói đăng ký đang hoạt động phải được hủy riêng trong phần cài đặt $storeName.';
  }

  @override
  String get pfAppStore => 'App Store';

  @override
  String get pfDeviceAppStore => 'cửa hàng ứng dụng của thiết bị';

  @override
  String get pfAccountDeleted => 'Tài khoản của bạn đã bị xóa vĩnh viễn.';

  @override
  String get pfDeleteFailed =>
      'Không xóa được tài khoản. Hãy kiểm tra mạng rồi thử lại.';

  @override
  String get pfDeleteForever => 'Xóa vĩnh viễn';

  @override
  String get pfSignOutBody =>
      'Bạn có chắc muốn đăng xuất?\n\nTiến trình sẽ được lưu nếu bạn đã đăng nhập bằng Google.';

  @override
  String get pfSignedOut => 'Đã đăng xuất 👋';

  @override
  String get stLoading => 'Đang tải thống kê...';

  @override
  String get stPerformanceOverview => 'Tổng quan thành tích';

  @override
  String get stTotalGames => 'Tổng số ván';

  @override
  String get stWinStreak => 'Chuỗi thắng';

  @override
  String get stGameActivity => 'Hoạt động chơi';

  @override
  String get stLongestGame => 'Ván dài nhất';

  @override
  String get stHighestLevel => 'Cấp cao nhất';

  @override
  String get stPerfectGames => 'Ván hoàn hảo';

  @override
  String get stFoodPowerUps => 'Mồi & bổ trợ';

  @override
  String get stPowerUpsUsed => 'Bổ trợ đã dùng';

  @override
  String get stFavoriteFood => 'Mồi yêu thích';

  @override
  String get stFavoritePowerUp => 'Bổ trợ yêu thích';

  @override
  String get stPerformanceTrends => 'Xu hướng thành tích';

  @override
  String get stOverallTrend => 'Xu hướng chung';

  @override
  String get stRecentAverage => 'Trung bình gần đây';

  @override
  String get stBestRecent => 'Cao nhất gần đây';

  @override
  String get stConsistency => 'Độ ổn định';

  @override
  String get stPlayPatterns => 'Thói quen chơi (7 ngày qua)';

  @override
  String get stWeeklyTime => 'Thời gian tuần này';

  @override
  String get stMostActiveDay => 'Ngày chơi nhiều nhất';

  @override
  String get stDailyActivity => 'Hoạt động mỗi ngày';

  @override
  String get stAchievementProgress => 'Tiến độ thành tựu';

  @override
  String get stResetStatistics => 'ĐẶT LẠI THỐNG KÊ';

  @override
  String get stResetTitle => 'Đặt lại thống kê?';

  @override
  String get stResetBody =>
      'Toàn bộ thống kê chơi của bạn sẽ bị xóa vĩnh viễn. Không thể hoàn tác.';

  @override
  String get stReset => 'Đặt lại';

  @override
  String get stNA => 'N/A';

  @override
  String get stExcellent => 'Xuất sắc';

  @override
  String get stGood => 'Tốt';

  @override
  String get stFair => 'Tạm ổn';

  @override
  String get stPoor => 'Kém';

  @override
  String get stNone => 'Chưa có';

  @override
  String stProgressLastGames(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ván gần nhất',
    );
    return 'Tiến độ ($_temp0)';
  }

  @override
  String stPercentComplete(Object percent) {
    return 'Đạt $percent';
  }

  @override
  String get stInsights => 'Nhận xét lối chơi';

  @override
  String get stInsightPlayMore =>
      'Chơi thêm vài ván để nhận nhận xét về lối chơi!';

  @override
  String get stInsightImproving => 'Giỏi lắm! Thành tích của bạn đang đi lên.';

  @override
  String get stInsightAboveAverage =>
      'Các ván gần đây cao hơn hẳn mức trung bình của bạn.';

  @override
  String get stInsightDeclined =>
      'Gần đây thành tích của bạn giảm nhẹ. Luyện thêm chút nhé.';

  @override
  String get stInsightPractice =>
      'Hãy tập trung tránh va chạm và tính trước đường đi.';

  @override
  String get stInsightStable =>
      'Thành tích của bạn khá ổn định. Hãy thử sức cao hơn!';

  @override
  String get stInsightPotential =>
      'Bạn đủ sức đạt điểm cao - hãy chơi đều tay hơn.';

  @override
  String get stInsightSolid =>
      'Bạn đang giữ phong độ tốt trong các ván gần đây.';

  @override
  String get frTitle => 'Bạn bè';

  @override
  String get frBlockedUsers => 'Người đã chặn';

  @override
  String get frSearchHint => 'Tìm theo tên hoặc email...';

  @override
  String get frSearching => 'Đang tìm...';

  @override
  String get frSearchTitle => 'Tìm bạn bè';

  @override
  String get frSearchSubtitle => 'Nhập tên hoặc email để tìm bạn bè';

  @override
  String get frNoUsersFound => 'Không tìm thấy ai';

  @override
  String get frNoUsersFoundSub => 'Hãy thử tên hoặc email khác';

  @override
  String get frRequests => 'Lời mời';

  @override
  String get frSearch => 'Tìm kiếm';

  @override
  String get frNoCacheYet => 'Chưa có dữ liệu lưu';

  @override
  String frUpdatedAgo(Object ago) {
    return 'Cập nhật $ago';
  }

  @override
  String frRefreshFailed(Object base) {
    return '$base · làm mới thất bại, chạm để thử lại';
  }

  @override
  String get frJustNow => 'vừa xong';

  @override
  String frSecondsAgo(Object count) {
    return '${count}s trước';
  }

  @override
  String frMinutesAgo(Object count) {
    return '$count phút trước';
  }

  @override
  String frHoursAgo(Object count) {
    return '$count giờ trước';
  }

  @override
  String frDaysAgo(Object count) {
    return '$count ngày trước';
  }

  @override
  String get frLoadingFriends => 'Đang tải bạn bè...';

  @override
  String get frNoFriendsYet => 'Chưa có bạn bè';

  @override
  String get frNoFriendsSub => 'Tìm người chơi khác để kết bạn nhé!';

  @override
  String get frNoRequests => 'Không có lời mời kết bạn';

  @override
  String get frNoRequestsSub => 'Lời mời kết bạn sẽ hiện ở đây';

  @override
  String get frChallengeMenu => 'Thách đấu một trận';

  @override
  String get frViewProfile => 'Xem hồ sơ';

  @override
  String get frRemoveFriend => 'Xóa bạn';

  @override
  String get frBlockUser => 'Chặn người này';

  @override
  String frReceivedHeader(Object count) {
    return 'Đã nhận ($count)';
  }

  @override
  String frSentHeader(Object count) {
    return 'Đã gửi ($count)';
  }

  @override
  String frGamesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ván',
    );
    return '$_temp0';
  }

  @override
  String frSentDate(Object date) {
    return 'Đã gửi $date';
  }

  @override
  String get frPending => 'Đang chờ';

  @override
  String get frCancelRequest => 'Hủy lời mời';

  @override
  String get frReject => 'Từ chối';

  @override
  String get frAccept => 'Đồng ý';

  @override
  String get frAlreadyFriends => '✓ Bạn bè';

  @override
  String get frAddFriend => 'Kết bạn';

  @override
  String get frSendRequestFailed =>
      'Không gửi được lời mời kết bạn — hãy kiểm tra mạng rồi thử lại';

  @override
  String get frAcceptFailed =>
      'Không đồng ý được lời mời — hãy kiểm tra mạng rồi thử lại';

  @override
  String get frRejectFailed =>
      'Không từ chối được lời mời — hãy kiểm tra mạng rồi thử lại';

  @override
  String get frCancelFailed =>
      'Không hủy được lời mời — hãy kiểm tra mạng rồi thử lại';

  @override
  String get frBlockFailed =>
      'Không chặn được người này — hãy kiểm tra mạng rồi thử lại';

  @override
  String get frSignInSocial =>
      'Đăng nhập để kết bạn và dùng các tính năng kết nối';

  @override
  String get frRequestSent => 'Đã gửi lời mời kết bạn!';

  @override
  String get frRequestAccepted => 'Đã đồng ý kết bạn!';

  @override
  String get frRequestRejected => 'Đã từ chối lời mời kết bạn';

  @override
  String get frRequestCancelled => 'Đã hủy lời mời kết bạn';

  @override
  String frChallengeSent(Object name) {
    return '🎮 Đã thách đấu $name!';
  }

  @override
  String get frChallengeFailed => 'Không gửi được lời thách đấu — hãy thử lại';

  @override
  String frBlocked(Object name) {
    return 'Đã chặn $name';
  }

  @override
  String frUnblocked(Object name) {
    return 'Đã bỏ chặn $name';
  }

  @override
  String get frUnblockFailed => 'Không bỏ chặn được — hãy thử lại';

  @override
  String frRemoved(Object name) {
    return 'Đã xóa $name khỏi bạn bè';
  }

  @override
  String frBlockTitle(Object name) {
    return 'Chặn $name?';
  }

  @override
  String get frBlockBody =>
      'Người này sẽ bị xóa khỏi danh sách bạn bè, không thể gửi lời mời kết bạn hay thách đấu bạn. Họ sẽ không nhận được thông báo.';

  @override
  String get frBlock => 'Chặn';

  @override
  String get frNoBlocked => 'Bạn chưa chặn ai.';

  @override
  String get frUnblock => 'Bỏ chặn';

  @override
  String frHighScoreLine(Object score) {
    return 'Kỷ lục: $score';
  }

  @override
  String frTotalGamesLine(Object count) {
    return 'Tổng số ván: $count';
  }

  @override
  String frLevelLine(Object level) {
    return 'Cấp: $level';
  }

  @override
  String frStatusLine(Object status) {
    return 'Lời nhắn: “$status”';
  }

  @override
  String frRemoveBody(Object name) {
    return 'Xóa $name khỏi danh sách bạn bè?';
  }

  @override
  String get frRemove => 'Xóa';

  @override
  String get frLeaderboardSubtitle => 'Đua điểm với bạn bè';

  @override
  String get frLoadingLeaderboard => 'Đang tải bảng xếp hạng...';

  @override
  String frRankBadge(Object rank) {
    return '#$rank';
  }

  @override
  String get frLeaderboardEmptySub =>
      'Kết bạn để xem bảng xếp hạng riêng của các bạn!';

  @override
  String get frAddFriends => 'Thêm bạn bè';

  @override
  String get tnTitle => 'Giải đấu';

  @override
  String get tnActive => 'Đang mở';

  @override
  String get tnHistory => 'Lịch sử';

  @override
  String get tnMyStats => 'Thống kê của tôi';

  @override
  String get tnLoading => 'Đang tải giải đấu...';

  @override
  String get tnNoActive => 'Chưa có giải đấu nào';

  @override
  String get tnNoActiveSub => 'Quay lại sau để xem giải đấu mới nhé!';

  @override
  String get tnNoHistory => 'Chưa có lịch sử giải đấu';

  @override
  String get tnNoHistorySub => 'Hãy tham gia giải đấu để xem lịch sử của bạn!';

  @override
  String get tnNoStats => 'Chưa có thống kê giải đấu';

  @override
  String get tnNoStatsSub => 'Hãy tham gia giải đấu để theo dõi tiến bộ!';

  @override
  String tnPlayersCount(Object current, Object max) {
    return '$current/$max người';
  }

  @override
  String get tnJoined => 'Đã tham gia';

  @override
  String tnBestScoreChip(Object score) {
    return 'Kỷ lục: $score';
  }

  @override
  String tnRankReward(Object rank, Object reward) {
    return 'Hạng #$rank - $reward';
  }

  @override
  String tnRewardsAvailable(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Có $count phần thưởng',
    );
    return '$_temp0';
  }

  @override
  String get tnViewDetails => 'Xem chi tiết →';

  @override
  String get tnOverviewCard => 'Tổng quan giải đấu';

  @override
  String get tnWins => 'Vô địch';

  @override
  String get tnTopThree => 'Số lần vào top 3';

  @override
  String get tnBestScore => 'Điểm cao nhất';

  @override
  String get tnDetailedStats => 'Thống kê chi tiết';

  @override
  String get tnTotalAttempts => 'Tổng lượt chơi';

  @override
  String get tnWinRate => 'Tỷ lệ thắng';

  @override
  String tnPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get tnAvgPerformance => 'Mức trung bình';

  @override
  String tnTopPercent(Object percent) {
    return 'Top $percent%';
  }

  @override
  String get tnNotFound => 'Không tìm thấy giải đấu';

  @override
  String get tnLoadFailed => 'Không tải được giải đấu';

  @override
  String get tnLoadingTournament => 'Đang tải giải đấu...';

  @override
  String get tnGoBack => 'Quay lại';

  @override
  String get tnParticipating => 'Bạn đang tham gia!';

  @override
  String tnBestAttempts(Object count, Object score) {
    return 'Cao nhất: $score • Số lượt: $count';
  }

  @override
  String tnRankChip(Object rank) {
    return 'Hạng #$rank';
  }

  @override
  String get tnOverview => 'Tổng quan';

  @override
  String get tnLeaderboard => 'Bảng xếp hạng';

  @override
  String get tnRules => 'Thể lệ';

  @override
  String get tnLeaderboardFailed => 'Không tải được bảng xếp hạng';

  @override
  String get tnCheckConnection => 'Hãy kiểm tra mạng rồi thử lại.';

  @override
  String get tnNoParticipants => 'Chưa có ai tham gia';

  @override
  String get tnBeFirst => 'Hãy là người đầu tiên!';

  @override
  String get tnDescription => 'Mô tả';

  @override
  String get tnRewards => 'Phần thưởng';

  @override
  String tnAttemptsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lượt',
    );
    return '$_temp0';
  }

  @override
  String get tnRulesHeader => 'Thể lệ giải đấu';

  @override
  String get tnScoringSystem => 'Cách tính điểm';

  @override
  String get tnScoringBody =>
      'Điểm cao nhất của bạn trong thời gian diễn ra giải đấu sẽ được dùng để xếp hạng chung cuộc. Bạn có thể chơi nhiều lần để cải thiện điểm.';

  @override
  String get tnJoining => 'ĐANG VÀO…';

  @override
  String get tnJoin => 'THAM GIA GIẢI ĐẤU';

  @override
  String get tnPlayNow => 'CHƠI NGAY';

  @override
  String get tnProUnlimited => 'Pro · Vé không giới hạn';

  @override
  String tnEntriesRemaining(Object count) {
    return 'Số vé còn lại: $count';
  }

  @override
  String get tnNoEntries => 'Hết vé — chạm THAM GIA để mua';

  @override
  String tnStarts(Object time) {
    return 'Mở sau $time';
  }

  @override
  String get tnRule1 =>
      'Chơi trong thời gian diễn ra giải đấu thì điểm mới được tính';

  @override
  String get tnRule2 => 'Có thể chơi nhiều lần - chỉ tính điểm cao nhất';

  @override
  String get tnRule3 => 'Cần đăng nhập để tham gia';

  @override
  String get tnRule4 => 'Thứ hạng chung cuộc được chốt khi giải đấu kết thúc';

  @override
  String get tnRuleSpeed => 'Tốc độ tăng nhanh sau mỗi 10 điểm';

  @override
  String get tnRuleSurvival =>
      'Điểm tính theo thời gian sống sót, không theo số mồi đã ăn';

  @override
  String get tnRuleNoWalls =>
      'Rắn đi xuyên qua mép màn hình thay vì đâm vào tường';

  @override
  String get tnRulePowerUps => 'Bổ trợ xuất hiện mỗi 5 giây';

  @override
  String get tnRulePerfect => 'Va chạm bất kỳ là hết ván ngay';

  @override
  String get tnRuleClassic => 'Áp dụng luật rắn săn mồi thông thường';

  @override
  String get tnJoinSuccess => 'Đã tham gia giải đấu!';

  @override
  String get tnJoinFailed => 'Không tham gia được giải đấu';

  @override
  String get tnJoinError => 'Lỗi khi tham gia giải đấu';

  @override
  String get tnTierBronze => 'Đồng';

  @override
  String get tnTierSilver => 'Bạc';

  @override
  String get tnTierGold => 'Vàng';

  @override
  String get tnEntryRequired => 'Cần có vé';

  @override
  String tnEntryNeeded(Object tier) {
    return 'Bạn cần một vé $tier để tham gia giải đấu này.';
  }

  @override
  String tnCurrentEntries(Object count, Object tier) {
    return 'Số vé $tier hiện có: $count';
  }

  @override
  String get tnProUnlimitedNote =>
      'Người đăng ký Pro được vào giải đấu không giới hạn.';

  @override
  String get tnFreeBronzeAdded => '🎉 Đã thêm một vé Đồng miễn phí!';

  @override
  String get tnFreeEntryAd => 'Vé miễn phí (quảng cáo)';

  @override
  String tnBuyEntry(Object price, Object tier) {
    return 'Mua vé $tier - $price';
  }

  @override
  String get acLocked => 'Chưa mở';

  @override
  String acPercentComplete(Object percent) {
    return 'Hoàn thành $percent%';
  }

  @override
  String get acEmpty => 'Chưa có thành tựu nào';

  @override
  String acXpReward(Object xp) {
    return '+$xp XP';
  }

  @override
  String get rpRecent => 'Gần đây';

  @override
  String get rpBest => 'Kỷ lục';

  @override
  String get rpCrashes => 'Va chạm';

  @override
  String get rpLoading => 'Đang tải bản ghi...';

  @override
  String get rpNoRecent => 'Chưa có bản ghi gần đây';

  @override
  String get rpNoBest => 'Chưa có bản ghi kỷ lục';

  @override
  String get rpNoCrashes => 'Chưa có bản ghi va chạm';

  @override
  String get rpEmptySub => 'Chơi vài ván để có bản ghi nhé!';

  @override
  String get rpScore => 'Điểm';

  @override
  String get rpDuration => 'Thời lượng';

  @override
  String get rpFood => 'Mồi';

  @override
  String get rpFrames => 'Khung hình';

  @override
  String get rpMaxLength => 'Dài nhất';

  @override
  String get rpWatch => 'Xem';

  @override
  String get rpYesterday => 'Hôm qua';

  @override
  String get rpDeleteTitle => 'Xóa bản ghi';

  @override
  String rpDeleteBody(Object date) {
    return 'Xóa bản ghi ngày $date?';
  }

  @override
  String get rpDelete => 'Xóa';

  @override
  String get rpDeleted => 'Đã xóa bản ghi';

  @override
  String get rpDeleteFailed => 'Không xóa được bản ghi';

  @override
  String get lbWeeklySub =>
      'Xếp theo điểm ván cao nhất của bạn trong tuần (đặt lại Chủ nhật)';

  @override
  String get lbLoadingGlobal => 'Đang tải bảng xếp hạng quốc tế...';

  @override
  String get lbLoadingWeekly => 'Đang tải bảng xếp hạng tuần...';

  @override
  String get lbNoScores => 'Chưa có điểm nào';

  @override
  String get lbNoWeekly => 'Tuần này chưa có điểm nào';

  @override
  String get lbPlayThisWeek => 'Chơi trong tuần này để có tên ở đây!';

  @override
  String get lbAnonymous => 'Ẩn danh';

  @override
  String get lbPts => 'điểm';

  @override
  String bpClaimedToast(Object name) {
    return 'Đã nhận $name!';
  }

  @override
  String get bpLoading => 'Đang tải vé mùa...';

  @override
  String get bpXpEarned => 'Nhận +50 XP vé mùa!';

  @override
  String bpHoursLeft(Object hours) {
    return 'Còn $hours giờ';
  }

  @override
  String get bpSeasonCompleteUpper => 'HOÀN TẤT MÙA GIẢI';

  @override
  String get bpSeasonCosmicSerpent => 'Mùa giải Mãng Xà Vũ Trụ';

  @override
  String get bpUnlockedEverything =>
      'Bạn đã mở khóa mọi bậc trong mùa giải này.';

  @override
  String bpTierN(Object tier) {
    return 'Bậc $tier';
  }

  @override
  String get bpUnlockWithPro => 'MỞ KHÓA VỚI PRO';

  @override
  String get bpAvailableNow => 'NHẬN ĐƯỢC NGAY';

  @override
  String bpTierAbbrev(Object tier) {
    return 'B$tier';
  }

  @override
  String get bpClaim => 'NHẬN';

  @override
  String get bpPremiumWaiting => 'Phần thưởng cao cấp đang chờ';

  @override
  String get bpSubscribeToClaim => 'Đăng ký Pro để nhận.';

  @override
  String get bpHideTiers => 'Ẩn các bậc';

  @override
  String bpViewAllTiers(Object count) {
    return 'Xem cả $count bậc';
  }

  @override
  String bpTierUpperN(Object tier) {
    return 'BẬC $tier';
  }

  @override
  String get bpUnlocked => 'Đã mở khóa';

  @override
  String bpReachTier(Object tier) {
    return 'Đạt bậc $tier để mở khóa';
  }

  @override
  String get bpBetweenSeasons => 'Đang chờ mùa giải mới';

  @override
  String get bpNoSeasonBody =>
      'Hiện không có vé mùa nào — mùa giải tiếp theo sẽ tự động bắt đầu. Quay lại sớm nhé.';

  @override
  String get bpCheckNewSeason => 'Kiểm tra mùa giải mới';

  @override
  String get pbActiveSub => 'Bạn được dùng mọi tính năng cao cấp';

  @override
  String get pbYourPlan => 'Gói của bạn';

  @override
  String get pbPlanMonthly => 'Gói tháng';

  @override
  String get pbPlanYearly => 'Gói năm';

  @override
  String pbRenewsOn(Object date) {
    return 'Gia hạn $date';
  }

  @override
  String get pbSwitchToYearly => 'Chuyển sang gói năm';

  @override
  String get pbSwitchToMonthly => 'Chuyển sang gói tháng';

  @override
  String get pbSwitchToYearlyBlurb =>
      'Bắt đầu từ hôm nay. Phần còn lại của tháng này được khấu trừ, và một năm rẻ hơn 12 tháng.';

  @override
  String get pbSwitchToMonthlyBlurb =>
      'Bắt đầu khi năm đã trả tiền kết thúc. Hôm nay không bị tính phí.';

  @override
  String get pbManageSubscription => 'Quản lý gói đăng ký';

  @override
  String get pbManageBlurb => 'Hủy hoặc cập nhật thanh toán trong cửa hàng';

  @override
  String get pbSwitchedToYearly => 'Đã chuyển sang gói năm';

  @override
  String get pbSwitchedToMonthly => 'Gói tháng bắt đầu khi kỳ này kết thúc';

  @override
  String get pbAllUnlocked => 'Mọi thứ dưới đây là của bạn';

  @override
  String get pbFeatLucky => 'Thợ săn may mắn — Nhiều mồi đặc biệt hơn';

  @override
  String get pbFeatLuckyDesc =>
      '+50% cơ hội xuất hiện mồi đặc biệt hiếm 50 điểm trong mọi ván';

  @override
  String get pbFeatPowerUps => 'Nhiều bổ trợ hơn trong ván';

  @override
  String get pbFeatPowerUpsDesc => '+30% tỷ lệ xuất hiện bổ trợ trên bàn chơi';

  @override
  String get pbFeatTournament => 'Giải đấu';

  @override
  String get pbFeatTournamentDesc =>
      'Vào mọi giải đấu miễn phí khi còn dùng Pro, thêm một vé Đồng, Bạc và Vàng mỗi kỳ thanh toán — của bạn mãi mãi';

  @override
  String get pbNotAvailable => 'Hiện chưa có gói đăng ký cao cấp';

  @override
  String get eaTitleSignIn => 'Đăng nhập bằng email';

  @override
  String get eaExplainer =>
      'Thêm email và mật khẩu vào tài khoản để bạn có thể mua hàng, khôi phục khi cài lại và đăng nhập từ mọi thiết bị.';

  @override
  String get eaLinkExisting => 'Liên kết có sẵn';

  @override
  String get eaSignIn => 'Đăng nhập';

  @override
  String get eaCreateAccount => 'Tạo tài khoản';

  @override
  String get eaForgotPassword => 'Quên mật khẩu?';

  @override
  String get eaLinkToExisting => 'Liên kết với tài khoản có sẵn';

  @override
  String get eaMinChars => 'Ít nhất 8 ký tự';

  @override
  String eaMinCharsN(Object count) {
    return 'Ít nhất $count ký tự';
  }

  @override
  String get eaCreateAndLink => 'Tạo & liên kết tài khoản';

  @override
  String get eaEmail => 'Email';

  @override
  String get eaEmailRequired => 'Cần nhập email';

  @override
  String get eaEmailInvalid => 'Hãy nhập email hợp lệ';

  @override
  String get eaPassword => 'Mật khẩu';

  @override
  String get eaPasswordRequired => 'Cần nhập mật khẩu';

  @override
  String get eaForgotFirst =>
      'Hãy nhập email ở trên trước, rồi chạm Quên mật khẩu.';

  @override
  String eaResetSent(Object email) {
    return 'Đã gửi email đặt lại mật khẩu đến $email.';
  }

  @override
  String get eaErrInvalidEmail => 'Địa chỉ email đó không hợp lệ.';

  @override
  String get eaErrDisabled => 'Tài khoản này đã bị vô hiệu hóa.';

  @override
  String get eaErrNoAccount => 'Không tìm thấy tài khoản với email đó.';

  @override
  String get eaErrWrongCreds => 'Sai email hoặc mật khẩu.';

  @override
  String get eaErrEmailInUse =>
      'Đã có tài khoản dùng email đó. Hãy thử đăng nhập.';

  @override
  String get eaErrWeakPassword => 'Mật khẩu quá yếu. Hãy dùng ít nhất 8 ký tự.';

  @override
  String get eaErrNotEnabled =>
      'Đăng nhập bằng email/mật khẩu chưa được bật. Hãy liên hệ hỗ trợ.';

  @override
  String get eaErrTooMany => 'Thử quá nhiều lần. Hãy đợi vài phút rồi thử lại.';

  @override
  String get eaErrNetwork => 'Lỗi mạng. Hãy kiểm tra kết nối.';

  @override
  String get eaErrAlreadyLinked =>
      'Tài khoản này đã liên kết với email/mật khẩu.';

  @override
  String get eaErrRecentLogin =>
      'Để bảo mật, hãy đăng nhập lại trước khi liên kết.';

  @override
  String get eaErrGeneric => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get faChooseHow => 'Chọn cách bạn muốn chơi:';

  @override
  String get faSigningIn => 'Đang đăng nhập...';

  @override
  String get faSignInEmail => 'Đăng nhập bằng email';

  @override
  String get faContinueGuest => 'Tiếp tục với tư cách khách';

  @override
  String get faReviewNote =>
      'Vui lòng xem Chính sách quyền riêng tư và Điều khoản sử dụng trước khi tiếp tục';

  @override
  String get faAgreeCheckbox =>
      'Tôi đã đọc và đồng ý với Chính sách quyền riêng tư và Điều khoản sử dụng';

  @override
  String get faContinueToSignIn => 'Tiếp tục đăng nhập';

  @override
  String get faAppleFailed =>
      'Không đăng nhập được bằng Apple. Vui lòng thử lại.';

  @override
  String get faGoogleFailed =>
      'Không đăng nhập được bằng Google. Vui lòng thử lại.';

  @override
  String get faUnexpected => 'Đã xảy ra lỗi không mong muốn. Vui lòng thử lại.';

  @override
  String get faGuestFailed =>
      'Không vào được với tư cách khách. Vui lòng thử lại.';

  @override
  String get ldInitializing => 'Đang khởi động Snake Classic...';

  @override
  String get ldStepCore => 'Đang khởi động hệ thống...';

  @override
  String get ldStepProfile => 'Đang tạo hồ sơ của bạn...';

  @override
  String get ldStepPrefs => 'Đang tải tùy chọn của bạn...';

  @override
  String get ldStepCloud => 'Đang đồng bộ đám mây...';

  @override
  String get ldStepGameData => 'Đang tải dữ liệu trò chơi...';

  @override
  String get ldStepAudio => 'Đang cài đặt âm thanh...';

  @override
  String get ldStepAds => 'Đang chuẩn bị phần thưởng...';

  @override
  String get ldStepSetup => 'Đang kiểm tra thiết lập...';

  @override
  String get ldWelcome => 'Chào mừng bạn!';

  @override
  String get ldReady => 'Sẵn sàng chơi!';

  @override
  String ldInitFailed(Object error) {
    return 'Khởi động thất bại: $error';
  }

  @override
  String get ldRetrying => 'Đang thử khởi động lại...';

  @override
  String get ldInitFailedUpper => 'KHỞI ĐỘNG THẤT BẠI';

  @override
  String get ldRetryUpper => 'THỬ LẠI';

  @override
  String get pgPreparing => 'CHUẨN BỊ ĐẤU TRƯỜNG';

  @override
  String get pgTournamentMode => 'CHẾ ĐỘ GIẢI ĐẤU';

  @override
  String get pgDPadControls => 'Điều khiển D-Pad';

  @override
  String get pgSwipeControls => 'Điều khiển bằng vuốt';

  @override
  String get pgLevel => 'CẤP';

  @override
  String get pgBest => 'KỶ LỤC';

  @override
  String get pgGames => 'SỐ VÁN';

  @override
  String get pgTapToStart => 'CHẠM BẤT KỲ ĐÂU ĐỂ BẮT ĐẦU';

  @override
  String get wtWelcomeTitle => 'Chào mừng bạn đến chơi!';

  @override
  String get wtWelcomeMsg =>
      'Cùng học cách chơi Snake Classic nhé. Phần hướng dẫn nhanh này chỉ bạn những điều cơ bản.';

  @override
  String get wtHudTitle => 'Thông tin ván';

  @override
  String get wtHudMsg =>
      'Thanh trên cùng hiện điểm, cấp và kỷ lục của bạn. Hãy theo dõi tiến bộ khi chơi!';

  @override
  String get wtControlsTitle => 'Điều khiển';

  @override
  String get wtControlsMsg =>
      'Đổi hướng bằng cách vuốt trên bàn chơi, dùng D-Pad, Nút rẽ hoặc Cần gạt trên màn hình, hay các phím mũi tên. Chọn kiểu bạn thích trong Cài đặt → Điều khiển hoặc ở menu tạm dừng.';

  @override
  String get wtPracticeRightTitle => 'Thử nào — rẽ PHẢI';

  @override
  String get wtPracticeRightMsg =>
      'Rẽ phải để tiếp tục. Vuốt, D-Pad hay phím mũi tên đều được.';

  @override
  String get wtPracticeUpTitle => 'Hay lắm — giờ rẽ LÊN';

  @override
  String get wtPracticeUpMsg => 'Rẽ lên để tiếp tục.';

  @override
  String get wtFoodTitle => 'Ăn để lớn';

  @override
  String get wtFoodMsg =>
      'Lái rắn đi ăn mồi xuất hiện trên bàn chơi. Mỗi miếng mồi làm rắn dài thêm!';

  @override
  String get wtComboTitle => 'Tạo combo';

  @override
  String get wtComboMsg =>
      'Ăn mồi liên tục mà không chết để tạo combo. 5 miếng được 1,5×, 10 miếng được 2×, 20 miếng được 3×. Biểu tượng lửa cạnh điểm số nóng dần và nhấp nháy khi combo tăng.';

  @override
  String get wtPowerUpsTitle => 'Bổ trợ';

  @override
  String get wtPowerUpsMsg =>
      'Thỉnh thoảng có biểu tượng lấp lánh xuất hiện — ăn vào là kích hoạt. Vòng tròn quanh biểu tượng cạn dần khi sắp hết hiệu lực, và đồng hồ dừng lại khi bạn tạm dừng.';

  @override
  String get wtWallsTitle => 'Tránh tường nhé!';

  @override
  String get wtWallsMsg => 'Đừng chạm mép bàn chơi - đâm vào tường là hết ván!';

  @override
  String get wtSelfTitle => 'Đừng đâm vào mình!';

  @override
  String get wtSelfMsg =>
      'Rắn càng dài, bạn càng phải cẩn thận để không đâm vào thân mình!';

  @override
  String get wtPauseTitle => 'Tạm dừng bất cứ lúc nào';

  @override
  String get wtPauseMsg =>
      'Chạm biểu tượng tạm dừng để dừng ván chơi. Từ đó bạn có thể chơi tiếp, chơi lại, mở Hướng dẫn, xem lại phần này, đổi kiểu điều khiển hoặc bật Di chuyển từng ô.';

  @override
  String get wtReadyTitle => 'Bạn đã sẵn sàng!';

  @override
  String get wtReadyMsg =>
      'Chúc may mắn! Mở Hướng dẫn trong menu tạm dừng bất cứ lúc nào để đọc về combo, bổ trợ, chế độ chơi và va chạm. Vào Hồ sơ để xem các thành tựu bạn mở khóa.';

  @override
  String get wtStartPlaying => 'Bắt đầu chơi!';

  @override
  String get wtSkipTutorial => 'Bỏ qua hướng dẫn';

  @override
  String get wtSwipeRightUpper => 'RẼ PHẢI';

  @override
  String get wtSwipeLeftUpper => 'RẼ TRÁI';

  @override
  String get wtSwipeUpUpper => 'RẼ LÊN';

  @override
  String get wtSwipeDownUpper => 'RẼ XUỐNG';

  @override
  String get wtSwipeAnywhereScreen => 'Vuốt, D-Pad hoặc phím mũi tên';

  @override
  String get wtSwipeAnywhere => 'Đến lượt bạn!';

  @override
  String get wtGotIt => 'Đã hiểu!';

  @override
  String get wtNext => 'Tiếp';

  @override
  String get wtSkip => 'Bỏ qua';

  @override
  String get wtWaiting => 'Đang chờ...';

  @override
  String get hwDailyTitle => 'Thử thách mỗi ngày';

  @override
  String get hwDailyMsg =>
      'Hoàn thành thử thách hằng ngày để nhận xu thưởng và quà. Mỗi ngày đều có thử thách mới!';

  @override
  String get hudTournamentBadge => 'GIẢI ĐẤU';

  @override
  String get poStore => 'Cửa hàng';

  @override
  String get poSnapOn => 'TỪNG Ô: BẬT';

  @override
  String get poSnapOff => 'TỪNG Ô: TẮT';

  @override
  String get updateReadyTitle => 'Bản cập nhật sẵn sàng';

  @override
  String get updateReadyRestart => 'Khởi động lại';

  @override
  String get poUpdateReady => 'KHỞI ĐỘNG LẠI ĐỂ CẬP NHẬT';

  @override
  String get poHowToPlay => 'CÁCH CHƠI';

  @override
  String get poGameGuide => 'HƯỚNG DẪN';

  @override
  String get dcTitle => 'Thử thách mỗi ngày';

  @override
  String get dcNoChallenges => 'Chưa có thử thách nào';

  @override
  String get dcAllComplete => 'Đã hoàn thành hết!';

  @override
  String dcBonusCoins(Object count) {
    return '+$count thưởng';
  }

  @override
  String crVersionLine(Object build, Object version) {
    return 'v$version · bản $build';
  }

  @override
  String get crTagline => 'Rắn săn mồi cổ điển, phiên bản mới.';

  @override
  String get crChipModes => 'Chế độ';

  @override
  String get crChipAchievements => 'Thành tựu';

  @override
  String get crChipDaily => 'Mỗi ngày';

  @override
  String get crChipLeaderboards => 'Bảng xếp hạng';

  @override
  String get crChipCosmetics => 'Trang trí';

  @override
  String get crCraftedBy => 'Tác giả';

  @override
  String crCopyright(Object year) {
    return '© $year Pranta Dutta · Đã đăng ký bản quyền';
  }

  @override
  String get gbSpeedNormal => 'Thường';

  @override
  String get gbSpeedFast => 'Nhanh';

  @override
  String get gbSpeedFaster => 'Nhanh hơn';

  @override
  String get gbSpeedBlazing => 'Siêu tốc';

  @override
  String get gbSpeedInsane => 'Điên rồ';

  @override
  String get gbSpeedMax => 'MAX';

  @override
  String get gbLength => 'Độ dài';

  @override
  String get gbSpeed => 'Tốc độ';

  @override
  String get rarityCommon => 'Thường';

  @override
  String get rarityRare => 'Hiếm';

  @override
  String get rarityEpic => 'Sử thi';

  @override
  String get rarityLegendary => 'Huyền thoại';

  @override
  String get rarityDiamond => 'Kim cương';

  @override
  String get achTitleFirstBite => 'Miếng đầu tiên';

  @override
  String get achDescFirstBite => 'Ghi điểm đầu tiên';

  @override
  String get achTitleGettingStarted => 'Khởi đầu';

  @override
  String get achDescGettingStarted => 'Ghi 100 điểm';

  @override
  String get achTitleHighScorer => 'Tay ghi điểm';

  @override
  String get achDescHighScorer => 'Ghi 500 điểm trong một ván';

  @override
  String get achTitleMasterScorer => 'Cao thủ ghi điểm';

  @override
  String get achDescMasterScorer => 'Ghi 1000 điểm trong một ván';

  @override
  String get achTitleLegendaryScorer => 'Huyền thoại ghi điểm';

  @override
  String get achDescLegendaryScorer => 'Ghi 2000 điểm trong một ván';

  @override
  String get achTitleFirstGame => 'Ván đầu tiên';

  @override
  String get achDescFirstGame => 'Chơi ván đầu tiên';

  @override
  String get achTitleRegularPlayer => 'Khách quen';

  @override
  String get achDescRegularPlayer => 'Chơi 10 ván';

  @override
  String get achTitleDedicatedPlayer => 'Chăm chỉ';

  @override
  String get achDescDedicatedPlayer => 'Chơi 50 ván';

  @override
  String get achTitleSnakeEnthusiast => 'Người mê rắn';

  @override
  String get achDescSnakeEnthusiast => 'Chơi 100 ván';

  @override
  String get achTitleSnakeAddict => 'Nghiện rắn';

  @override
  String get achDescSnakeAddict => 'Chơi 500 ván';

  @override
  String get achTitleSurvivor => 'Sống sót';

  @override
  String get achDescSurvivor => 'Sống sót 60 giây';

  @override
  String get achTitleEndurance => 'Bền bỉ';

  @override
  String get achDescEndurance => 'Sống sót 2 phút';

  @override
  String get achTitleMarathon => 'Marathon';

  @override
  String get achDescMarathon => 'Sống sót 5 phút';

  @override
  String get achTitleNoWalls => 'Né tường';

  @override
  String get achDescNoWalls => 'Chơi 5 ván không đâm vào tường';

  @override
  String get achTitleSpeedster => 'Tay đua';

  @override
  String get achDescSpeedster => 'Đạt cấp 10 (tốc độ tối đa)';

  @override
  String get achTitlePerfectionist => 'Cầu toàn';

  @override
  String get achDescPerfectionist => 'Chơi xong một ván không đâm vào mình';

  @override
  String get achTitleAllFoodTypes => 'Sành ăn';

  @override
  String get achDescAllFoodTypes => 'Ăn đủ 3 loại mồi trong một ván';

  @override
  String get achTitleHalfGrand => 'Năm nghìn';

  @override
  String get achDescHalfGrand => 'Ghi 5.000 điểm trong một ván';

  @override
  String get achTitleScoreSniper => 'Xạ thủ điểm số';

  @override
  String get achDescScoreSniper => 'Ghi 10.000 điểm trong một ván';

  @override
  String get achTitleFiveDigitClub => 'Hội năm chữ số';

  @override
  String get achDescFiveDigitClub => 'Ghi 25.000 điểm trong một ván';

  @override
  String get achTitleScoreTycoon => 'Đại gia điểm số';

  @override
  String get achDescScoreTycoon => 'Ghi 50.000 điểm trong một ván';

  @override
  String get achTitleScoreGod => 'Thần điểm số';

  @override
  String get achDescScoreGod => 'Ghi 100.000 điểm trong một ván';

  @override
  String get achTitlePointCollector => 'Nhà sưu tầm điểm';

  @override
  String get achDescPointCollector => 'Tích lũy tổng cộng 10.000 điểm';

  @override
  String get achTitlePointHoarder => 'Kho điểm';

  @override
  String get achDescPointHoarder => 'Tích lũy tổng cộng 100.000 điểm';

  @override
  String get achTitleHalfMillionClub => 'Hội nửa triệu';

  @override
  String get achDescHalfMillionClub => 'Tích lũy tổng cộng 500.000 điểm';

  @override
  String get achTitlePointMillionaire => 'Triệu phú điểm số';

  @override
  String get achDescPointMillionaire => 'Tích lũy tổng cộng 1.000.000 điểm';

  @override
  String get achTitleDecamillionaire => 'Mười triệu điểm';

  @override
  String get achDescDecamillionaire => 'Tích lũy tổng cộng 10.000.000 điểm';

  @override
  String get achTitleSnakeVeteran => 'Lão làng rắn';

  @override
  String get achDescSnakeVeteran => 'Chơi 1.000 ván';

  @override
  String get achTitleSnakeLegend => 'Huyền thoại rắn';

  @override
  String get achDescSnakeLegend => 'Chơi 5.000 ván';

  @override
  String get achTitleIronWill => 'Ý chí thép';

  @override
  String get achDescIronWill => 'Sống sót 10 phút trong một ván';

  @override
  String get achTitleEternalSnake => 'Rắn vĩnh cửu';

  @override
  String get achDescEternalSnake => 'Sống sót 20 phút trong một ván';

  @override
  String get achTitleTimeLord => 'Chúa tể thời gian';

  @override
  String get achDescTimeLord => 'Sống sót 30 phút trong một ván';

  @override
  String get achTitleFirstBiteSnack => 'Khai vị';

  @override
  String get achDescFirstBiteSnack => 'Ăn 5 mồi trong một ván';

  @override
  String get achTitleHungrySnake => 'Rắn đói';

  @override
  String get achDescHungrySnake => 'Ăn 20 mồi trong một ván';

  @override
  String get achTitleFamished => 'Đói meo';

  @override
  String get achDescFamished => 'Ăn 50 mồi trong một ván';

  @override
  String get achTitleRavenous => 'Đói cồn cào';

  @override
  String get achDescRavenous => 'Ăn 100 mồi trong một ván';

  @override
  String get achTitleInsatiable => 'Ăn không no';

  @override
  String get achDescInsatiable => 'Ăn 200 mồi trong một ván';

  @override
  String get achTitleBlackHoleStomach => 'Bụng hố đen';

  @override
  String get achDescBlackHoleStomach => 'Ăn 500 mồi trong một ván';

  @override
  String get achTitleFoodieApprentice => 'Thực khách tập sự';

  @override
  String get achDescFoodieApprentice => 'Ăn tổng cộng 100 mồi';

  @override
  String get achTitleFoodiePro => 'Thực khách sành sỏi';

  @override
  String get achDescFoodiePro => 'Ăn tổng cộng 1.000 mồi';

  @override
  String get achTitleFoodieMaster => 'Bậc thầy ẩm thực';

  @override
  String get achDescFoodieMaster => 'Ăn tổng cộng 10.000 mồi';

  @override
  String get achTitleFoodieGod => 'Thần ăn';

  @override
  String get achDescFoodieGod => 'Ăn tổng cộng 50.000 mồi';

  @override
  String get achTitleQuickPlayer => 'Chơi chút thôi';

  @override
  String get achDescQuickPlayer => 'Chơi tổng cộng 1 giờ';

  @override
  String get achTitleEngagedPlayer => 'Bị cuốn hút';

  @override
  String get achDescEngagedPlayer => 'Chơi tổng cộng 10 giờ';

  @override
  String get achTitleHardcorePlayer => 'Game thủ thứ thiệt';

  @override
  String get achDescHardcorePlayer => 'Chơi tổng cộng 50 giờ';

  @override
  String get achTitleSnakeObsessed => 'Mê rắn quên lối về';

  @override
  String get achDescSnakeObsessed => 'Chơi tổng cộng 100 giờ';

  @override
  String get achTitleTouchGrass => 'Ra ngoài đi bạn';

  @override
  String get achDescTouchGrass =>
      'Chơi tổng cộng 250 giờ — hay là ra ngoài hít thở chút?';

  @override
  String get achTitleLevel5 => 'Tập sự';

  @override
  String get achDescLevel5 => 'Đạt cấp 5';

  @override
  String get achTitleLevel10 => 'Lành nghề';

  @override
  String get achDescLevel10 => 'Đạt cấp 10';

  @override
  String get achTitleLevel25 => 'Chuyên gia';

  @override
  String get achDescLevel25 => 'Đạt cấp 25';

  @override
  String get achTitleLevel50 => 'Cao thủ';

  @override
  String get achDescLevel50 => 'Đạt cấp 50';

  @override
  String get achTitleLevel100 => 'Đại cao thủ';

  @override
  String get achDescLevel100 => 'Đạt cấp 100';

  @override
  String get achTitleClassicInitiate => 'Tân binh Cổ điển';

  @override
  String get achDescClassicInitiate => 'Chơi xong 10 ván Cổ điển';

  @override
  String get achTitleClassicVeteran => 'Lão làng Cổ điển';

  @override
  String get achDescClassicVeteran => 'Chơi xong 100 ván Cổ điển';

  @override
  String get achTitleClassic1000 => 'Sành Cổ điển';

  @override
  String get achDescClassic1000 => 'Ghi 1.000 điểm ở chế độ Cổ điển';

  @override
  String get achTitleClassic5000 => 'Bậc thầy Cổ điển';

  @override
  String get achDescClassic5000 => 'Ghi 5.000 điểm ở chế độ Cổ điển';

  @override
  String get achTitleZenInitiate => 'Tân binh Zen';

  @override
  String get achDescZenInitiate => 'Chơi xong 10 ván Zen';

  @override
  String get achTitleZenGarden => 'Vườn Zen';

  @override
  String get achDescZenGarden => 'Ghi 500 điểm ở chế độ Zen';

  @override
  String get achTitleZenMaster => 'Thiền sư';

  @override
  String get achDescZenMaster => 'Ghi 5.000 điểm ở chế độ Zen';

  @override
  String get achTitleSpeedInitiate => 'Khát tốc độ';

  @override
  String get achDescSpeedInitiate => 'Chơi xong 10 ván Thử thách tốc độ';

  @override
  String get achTitleSpeedrunner => 'Speedrunner';

  @override
  String get achDescSpeedrunner => 'Ghi 500 điểm ở Thử thách tốc độ';

  @override
  String get achTitleLightning => 'Tia chớp';

  @override
  String get achDescLightning => 'Ghi 2.000 điểm ở Thử thách tốc độ';

  @override
  String get achTitleMultifoodInitiate => 'Thế giới mồi';

  @override
  String get achDescMultifoodInitiate => 'Chơi xong 10 ván Nhiều mồi';

  @override
  String get achTitleBuffet => 'Buffet';

  @override
  String get achDescBuffet => 'Ghi 1.000 điểm ở Nhiều mồi';

  @override
  String get achTitleSmorgasbord => 'Đại tiệc';

  @override
  String get achDescSmorgasbord => 'Ghi 5.000 điểm ở Nhiều mồi';

  @override
  String get achTitleSurvivalInitiate => 'Tân binh Sinh tồn';

  @override
  String get achDescSurvivalInitiate => 'Chơi xong 10 ván Sinh tồn';

  @override
  String get achTitleSurvivalPro => 'Cao thủ Sinh tồn';

  @override
  String get achDescSurvivalPro => 'Sống sót 5 phút ở chế độ Sinh tồn';

  @override
  String get achTitleLastSnakeStanding => 'Chú rắn cuối cùng';

  @override
  String get achDescLastSnakeStanding => 'Ghi 2.500 điểm ở Sinh tồn';

  @override
  String get achTitleTimeattackInitiate => 'Tay đua thời gian';

  @override
  String get achDescTimeattackInitiate => 'Chơi xong 10 ván Đua thời gian';

  @override
  String get achTitleBeatTheClock => 'Thắng đồng hồ';

  @override
  String get achDescBeatTheClock => 'Sống sót trọn 3 phút ở Đua thời gian';

  @override
  String get achTitleTimeattackMaster => 'Cao thủ Đua thời gian';

  @override
  String get achDescTimeattackMaster => 'Ghi 3.000 điểm ở Đua thời gian';

  @override
  String get achTitleComboStarter => 'Combo mở màn';

  @override
  String get achDescComboStarter => 'Đạt combo 5x trong một ván';

  @override
  String get achTitleComboMaster => 'Cao thủ combo';

  @override
  String get achDescComboMaster => 'Đạt combo 10x trong một ván';

  @override
  String get achTitleComboPro => 'Chuyên gia combo';

  @override
  String get achDescComboPro => 'Đạt combo 20x trong một ván';

  @override
  String get achTitleComboGod => 'Thần combo';

  @override
  String get achDescComboGod => 'Đạt combo 50x trong một ván';

  @override
  String get achTitleComboLegend => 'Huyền thoại combo';

  @override
  String get achDescComboLegend => 'Đạt combo 100x trong một ván';

  @override
  String get achTitleGrowingSnake => 'Rắn đang lớn';

  @override
  String get achDescGrowingSnake => 'Nuôi rắn dài đến 20';

  @override
  String get achTitleBigSnake => 'Rắn lớn';

  @override
  String get achDescBigSnake => 'Nuôi rắn dài đến 50';

  @override
  String get achTitleHugeSnake => 'Rắn khủng';

  @override
  String get achDescHugeSnake => 'Nuôi rắn dài đến 100';

  @override
  String get achTitleMassiveSnake => 'Rắn khổng lồ';

  @override
  String get achDescMassiveSnake => 'Nuôi rắn dài đến 200';

  @override
  String get achTitleAnaconda => 'Anaconda';

  @override
  String get achDescAnaconda => 'Nuôi rắn dài đến 500';

  @override
  String get achTitleFirstPowerUp => 'Tiếp sức!';

  @override
  String get achDescFirstPowerUp => 'Nhặt bổ trợ đầu tiên';

  @override
  String get achTitlePowerPlayer => 'Biết dùng sức';

  @override
  String get achDescPowerPlayer => 'Nhặt tổng cộng 10 bổ trợ';

  @override
  String get achTitlePowerHungry => 'Khát sức mạnh';

  @override
  String get achDescPowerHungry => 'Nhặt tổng cộng 50 bổ trợ';

  @override
  String get achTitlePowerAddict => 'Nghiện bổ trợ';

  @override
  String get achDescPowerAddict => 'Nhặt tổng cộng 200 bổ trợ';

  @override
  String get achTitlePowerMaster => 'Bậc thầy bổ trợ';

  @override
  String get achDescPowerMaster => 'Nhặt tổng cộng 1.000 bổ trợ';

  @override
  String get achTitleVarietyPack => 'Đủ mọi món';

  @override
  String get achDescVarietyPack =>
      'Nhặt mỗi loại trong 4 loại bổ trợ ít nhất một lần';

  @override
  String get achTitleSpeedDemon => 'Quỷ tốc độ';

  @override
  String get achDescSpeedDemon => 'Nhặt 25 bổ trợ Tăng tốc';

  @override
  String get achTitleImmortalStreak => 'Chuỗi bất tử';

  @override
  String get achDescImmortalStreak => 'Nhặt 25 bổ trợ Bất tử';

  @override
  String get achTitleSpecialDiet => 'Thực đơn riêng';

  @override
  String get achDescSpecialDiet => 'Ăn tổng cộng 50 mồi đặc biệt';

  @override
  String get achTitleBonusHunter => 'Thợ săn thưởng';

  @override
  String get achDescBonusHunter => 'Ăn tổng cộng 100 mồi thưởng';

  @override
  String get achTitleUntouchable5 => 'Bất khả chạm';

  @override
  String get achDescUntouchable5 =>
      'Hoàn thành 5 ván hoàn hảo (không va chạm, từ 30s)';

  @override
  String get achTitleUntouchable20 => 'Không tì vết';

  @override
  String get achDescUntouchable20 => 'Hoàn thành 20 ván hoàn hảo';

  @override
  String get achTitleUntouchable50 => 'Huyền thoại bất khả chạm';

  @override
  String get achDescUntouchable50 => 'Hoàn thành 50 ván hoàn hảo';

  @override
  String get achTitleHotStreak => 'Chuỗi nóng';

  @override
  String get achDescHotStreak => '5 ván liên tiếp có điểm >0 và kéo dài từ 30s';

  @override
  String get achTitleOnFire => 'Bùng cháy';

  @override
  String get achDescOnFire => 'Chuỗi 10 ván (mỗi ván từ 30s)';

  @override
  String get achTitleUnstoppable => 'Không thể cản';

  @override
  String get achDescUnstoppable => 'Chuỗi 25 ván (mỗi ván từ 30s)';

  @override
  String get achTitleDailyThree => 'Chơi mỗi ngày';

  @override
  String get achDescDailyThree => 'Chơi 3 ngày liên tiếp';

  @override
  String get achTitleWeekWarrior => 'Chiến binh tuần';

  @override
  String get achDescWeekWarrior => 'Chơi 7 ngày liên tiếp';

  @override
  String get achTitleVelocity => 'Vận tốc';

  @override
  String get achDescVelocity => 'Đạt cấp 15 trong một ván';

  @override
  String get achTitleMachSpeed => 'Tốc độ Mach';

  @override
  String get achDescMachSpeed => 'Đạt cấp 20 trong một ván';

  @override
  String get achTitleCosmicSnake => 'Rắn vũ trụ';

  @override
  String get achDescCosmicSnake => 'Đạt cấp 25 trong một ván';

  @override
  String get achTitleModeExplorer => 'Khám phá chế độ';

  @override
  String get achDescModeExplorer => 'Chơi ít nhất một ván ở 3 chế độ khác nhau';

  @override
  String get achTitleAllModePlayer => 'Chơi đủ chế độ';

  @override
  String get achDescAllModePlayer =>
      'Chơi ít nhất một ván ở mọi chế độ (8 chế độ)';

  @override
  String get achTitleNightOwl => 'Cú đêm';

  @override
  String get achDescNightOwl => 'Chơi xong một ván từ nửa đêm đến 5 giờ sáng';

  @override
  String get achTitleEarlyBird => 'Dậy sớm';

  @override
  String get achDescEarlyBird => 'Chơi xong một ván từ 5 đến 8 giờ sáng';

  @override
  String get achTitleWeekendWarrior => 'Chiến binh cuối tuần';

  @override
  String get achDescWeekendWarrior => 'Chơi xong 10 ván vào cuối tuần';

  @override
  String get ppuMegaSpeedBoost => 'Siêu Tăng tốc';

  @override
  String get ppuMegaInvincibility => 'Siêu Bất tử';

  @override
  String get ppuMegaScoreMultiplier => 'Siêu Nhân điểm';

  @override
  String get ppuMegaSlowMotion => 'Siêu Làm chậm';

  @override
  String get ppuTeleport => 'Dịch chuyển';

  @override
  String get ppuSizeReducer => 'Thu nhỏ';

  @override
  String get ppuScoreShield => 'Khiên điểm';

  @override
  String get ppuComboMultiplier => 'Nhân combo';

  @override
  String get ppuTimeWarp => 'Bẻ cong thời gian';

  @override
  String get ppuMagneticFood => 'Mồi nam châm';

  @override
  String get ppuGhostMode => 'Hóa bóng ma';

  @override
  String get ppuDoubleTrouble => 'Rắc rối nhân đôi';

  @override
  String get ppuLuckyCharm => 'Bùa may mắn';

  @override
  String get ppuPowerSurge => 'Bùng nổ sức mạnh';

  @override
  String get bundleMegaPack => 'Gói siêu sức mạnh';

  @override
  String get bundleMegaPackDesc =>
      'Phiên bản nâng cấp của các bổ trợ quen thuộc';

  @override
  String get skinClassic => 'Cổ điển';

  @override
  String get skinGolden => 'Rắn vàng';

  @override
  String get skinRainbow => 'Rắn cầu vồng';

  @override
  String get skinGalaxy => 'Rắn thiên hà';

  @override
  String get skinDragon => 'Rắn rồng';

  @override
  String get skinElectric => 'Rắn điện';

  @override
  String get skinFire => 'Rắn lửa';

  @override
  String get skinIce => 'Rắn băng';

  @override
  String get skinShadow => 'Rắn bóng tối';

  @override
  String get skinNeon => 'Rắn neon';

  @override
  String get skinCrystal => 'Rắn pha lê';

  @override
  String get skinCosmic => 'Rắn vũ trụ';

  @override
  String get skinClassicDesc => 'Diện mạo rắn nguyên bản';

  @override
  String get skinGoldenDesc =>
      'Rắn vàng óng ánh, lấp lánh theo từng chuyển động';

  @override
  String get skinRainbowDesc => 'Rắn đủ màu, chuyển sắc như cầu vồng';

  @override
  String get skinGalaxyDesc => 'Rắn vũ trụ với hoa văn đầy sao';

  @override
  String get skinDragonDesc => 'Rắn vảy rồng dũng mãnh với sức mạnh huyền bí';

  @override
  String get skinElectricDesc => 'Lách tách năng lượng điện';

  @override
  String get skinFireDesc => 'Cháy rực với hoa văn lửa';

  @override
  String get skinIceDesc => 'Vẻ đẹp băng giá lấp lánh pha lê';

  @override
  String get skinShadowDesc => 'Rắn bóng tối đầy bí ẩn';

  @override
  String get skinNeonDesc => 'Rực sáng ánh đèn neon cyberpunk';

  @override
  String get skinCrystalDesc => 'Rắn pha lê trong suốt với hiệu ứng lăng kính';

  @override
  String get skinCosmicDesc => 'Rắn làm từ bụi sao và vật chất vũ trụ';

  @override
  String get trailNone => 'Không có vệt';

  @override
  String get trailParticle => 'Vệt lấp lánh';

  @override
  String get trailGlow => 'Vệt phát sáng';

  @override
  String get trailRainbow => 'Vệt cầu vồng';

  @override
  String get trailFire => 'Vệt lửa';

  @override
  String get trailElectric => 'Vệt điện';

  @override
  String get trailStar => 'Vệt sao';

  @override
  String get trailCosmic => 'Vệt vũ trụ';

  @override
  String get trailNeon => 'Vệt neon';

  @override
  String get trailShadow => 'Vệt bóng tối';

  @override
  String get trailCrystal => 'Vệt pha lê';

  @override
  String get trailDragon => 'Vệt rồng';

  @override
  String get trailNoneDesc => 'Rắn gọn gàng, không có vệt sáng';

  @override
  String get trailParticleDesc => 'Để lại những hạt sáng lấp lánh';

  @override
  String get trailGlowDesc => 'Vệt sáng mờ dần phía sau rắn';

  @override
  String get trailRainbowDesc => 'Vệt cầu vồng rực rỡ sắc màu';

  @override
  String get trailFireDesc => 'Vệt lửa rực cháy với tàn lửa bay';

  @override
  String get trailElectricDesc => 'Vệt điện lách tách cùng tia chớp';

  @override
  String get trailStarDesc => 'Sao lấp lánh theo đường rắn đi';

  @override
  String get trailCosmicDesc => 'Bụi vũ trụ và tinh vân';

  @override
  String get trailNeonDesc => 'Ánh neon rực rỡ kiểu cyberpunk';

  @override
  String get trailShadowDesc => 'Vệt tối mờ ảo như khói';

  @override
  String get trailCrystalDesc => 'Những mảnh pha lê tan dần';

  @override
  String get trailDragonDesc => 'Vệt hơi thở rồng huyền bí';

  @override
  String get coinPackSmall => 'Gói khởi đầu';

  @override
  String get coinPackMedium => 'Gói tiết kiệm';

  @override
  String get coinPackLarge => 'Gói cao cấp';

  @override
  String get coinPackMega => 'Gói tối thượng';

  @override
  String coinsAmount(Object coins) {
    return '$coins xu';
  }

  @override
  String coinsAmountBonus(Object coins, Object bonus) {
    return '$coins + $bonus thưởng';
  }

  @override
  String get boardSmall => 'Nhỏ';

  @override
  String get boardClassic => 'Cổ điển';

  @override
  String get boardLarge => 'Lớn';

  @override
  String get boardHuge => 'Rất lớn';

  @override
  String get boardEpic => 'Cực lớn';

  @override
  String get boardMassive => 'Khổng lồ';

  @override
  String get boardUltimate => 'Tối đa';

  @override
  String get boardSmallDesc => 'Ván nhanh, không gian hẹp';

  @override
  String get boardClassicDesc => 'Trải nghiệm rắn nguyên bản';

  @override
  String get boardLargeDesc => 'Thêm chỗ để lớn';

  @override
  String get boardHugeDesc => 'Rộng rãi và đầy thử thách';

  @override
  String get boardEpicDesc => 'Bàn chơi lớn cho người chơi giỏi';

  @override
  String get boardMassiveDesc => 'Bàn chơi khổng lồ cho những ván hoành tráng';

  @override
  String get boardUltimateDesc => 'Bàn chơi lớn nhất có thể';

  @override
  String get crashLabelSkip => 'Bỏ qua';

  @override
  String get crashLabelUntilTap => 'Đến khi chạm';

  @override
  String get tgmClassic => 'Cổ điển';

  @override
  String get tgmSpeedRun => 'Đua tốc độ';

  @override
  String get tgmSurvival => 'Sinh tồn';

  @override
  String get tgmNoWalls => 'Không tường';

  @override
  String get tgmPowerUpMadness => 'Bão bổ trợ';

  @override
  String get tgmPerfectGame => 'Ván hoàn hảo';

  @override
  String get tgmClassicDesc => 'Luật rắn săn mồi thông thường';

  @override
  String get tgmSpeedRunDesc => 'Tốc độ tăng nhanh liên tục';

  @override
  String get tgmSurvivalDesc => 'Sống sót lâu nhất có thể';

  @override
  String get tgmNoWallsDesc => 'Rắn đi xuyên qua mép màn hình';

  @override
  String get tgmPowerUpMadnessDesc => 'Bổ trợ xuất hiện liên tục';

  @override
  String get tgmPerfectGameDesc =>
      'Không được sai - va chạm một lần là hết ván';

  @override
  String get ttDaily => 'Thử thách ngày';

  @override
  String get ttWeekly => 'Giải đấu tuần';

  @override
  String get ttSpecial => 'Sự kiện đặc biệt';

  @override
  String get tsUpcoming => 'Sắp mở';

  @override
  String get tsActive => 'Đang mở';

  @override
  String get tsEnded => 'Kết thúc';

  @override
  String get cdEasy => 'Dễ';

  @override
  String get cdMedium => 'Vừa';

  @override
  String get cdHard => 'Khó';

  @override
  String get usOnline => 'Online';

  @override
  String get usOffline => 'Offline';

  @override
  String get usPlaying => 'Đang chơi';

  @override
  String get bprXpBoost => 'Tăng XP';

  @override
  String get bprCoins => 'Xu';

  @override
  String get bprTheme => 'Chủ đề';

  @override
  String get bprSkin => 'Skin rắn';

  @override
  String get bprTrail => 'Vệt sáng';

  @override
  String get bprPowerUp => 'Bổ trợ';

  @override
  String get bprTournamentEntry => 'Vé giải đấu';

  @override
  String get bprTitle => 'Danh hiệu';

  @override
  String get bprAvatar => 'Avatar';

  @override
  String get bprSpecial => 'Thưởng đặc biệt';

  @override
  String get bprnStarDust => 'Bụi sao';

  @override
  String get bprnEnergyPack => 'Gói năng lượng';

  @override
  String get bprnBronzeEntry => 'Vé Đồng';

  @override
  String get bprnSilverEntry => 'Vé Bạc';

  @override
  String get bprnStargazer => 'Người ngắm sao';

  @override
  String get bprnVoyager => 'Lữ khách';

  @override
  String get bprnNebulaTheme => 'Chủ đề Tinh vân';

  @override
  String get bprnStardustTrail => 'Vệt bụi sao';

  @override
  String get bprnLegendaryCrate => 'Rương huyền thoại';

  @override
  String get bprnMegaXp => 'Siêu XP';

  @override
  String get bprnCosmicCharge => 'Nạp lực vũ trụ';

  @override
  String get bprnNovaBurst => 'Sao bùng nổ';

  @override
  String get bprnGalaxySkin => 'Skin Thiên hà';

  @override
  String get bprnCrystalSerpent => 'Mãng xà pha lê';

  @override
  String get bprnPlasmaWake => 'Vệt plasma';

  @override
  String get bprnCosmicAura => 'Hào quang vũ trụ';

  @override
  String get bprnCyberpunkTheme => 'Chủ đề Cyberpunk';

  @override
  String get bprnCrystalTheme => 'Chủ đề Pha lê';

  @override
  String get bprnSeasonTrophy => 'Cúp mùa giải';

  @override
  String get bprnCosmicCrown => 'Vương miện vũ trụ';

  @override
  String get bprnCosmicLegend => 'Huyền thoại vũ trụ';

  @override
  String get bprnStarCommander => 'Chỉ huy tinh tú';

  @override
  String bpRewardQtyCoins(Object quantity) {
    return '$quantity xu';
  }

  @override
  String bpRewardTypeQty(Object type, Object quantity) {
    return '$type x$quantity';
  }

  @override
  String bpRewardDescFree(Object type) {
    return 'Thưởng miễn phí: $type';
  }

  @override
  String bpRewardDescPremium(Object type) {
    return 'Thưởng cao cấp độc quyền: $type';
  }

  @override
  String get insHowToPlay => 'CÁCH CHƠI';

  @override
  String get insObjective => 'MỤC TIÊU';

  @override
  String get insObjectiveBody =>
      'Ăn để lớn. Đâm vào tường hoặc thân mình là hết ván, và rắn càng sống lâu càng nhanh.';

  @override
  String get insControls => 'ĐIỀU KHIỂN';

  @override
  String get insSwipeUp => 'Vuốt lên ↑';

  @override
  String get insSwipeUpDesc => 'Cho rắn đi lên';

  @override
  String get insSwipeDown => 'Vuốt xuống ↓';

  @override
  String get insSwipeDownDesc => 'Cho rắn đi xuống';

  @override
  String get insSwipeLeft => 'Vuốt trái ←';

  @override
  String get insSwipeLeftDesc => 'Cho rắn sang trái';

  @override
  String get insSwipeRight => 'Vuốt phải →';

  @override
  String get insSwipeRightDesc => 'Cho rắn sang phải';

  @override
  String get insArrowKeys => 'Phím mũi tên';

  @override
  String get insArrowKeysDesc => 'Đổi hướng';

  @override
  String get insWasd => 'WASD';

  @override
  String get insWasdDesc => 'Đổi hướng';

  @override
  String get insSpacebar => 'Phím cách';

  @override
  String get insSpacebarDesc => 'Tạm dừng/Chơi tiếp';

  @override
  String get insFoodTypes => 'CÁC LOẠI MỒI';

  @override
  String get insNormalFood => 'Mồi thường';

  @override
  String get insBonusFood => 'Mồi thưởng';

  @override
  String get insSpecialFood => 'Mồi đặc biệt';

  @override
  String get insRules => 'LUẬT';

  @override
  String get insRule1 => 'Ăn mồi để lớn và ghi điểm.';

  @override
  String get insRule2 => 'Rắn nhanh dần khi dài ra và khi bạn lên cấp.';

  @override
  String get insRule3 => 'Đâm vào tường hoặc thân mình là hết ván.';

  @override
  String get insRule4 =>
      'Không quay đầu: rắn không thể đi ngược vào chính mình.';

  @override
  String get insRule5 =>
      'Lỡ va chạm? HỒI SINH ở màn hình hết ván sẽ đưa bạn trở lại: xem một quảng cáo ngắn hoặc trả xu trước khi hết giờ.';

  @override
  String get insProTips => 'MẸO HAY';

  @override
  String get insTip1 => 'Lúc đầu, đi sát mép và chừa trống phần giữa.';

  @override
  String get insTip2 => 'Tính trước hai lần rẽ, đừng chỉ một.';

  @override
  String get insTip3 => 'Dùng Làm chậm để thoát khỏi chỗ hẹp.';

  @override
  String get insTip4 => 'Ăn liên tục: combo ×3 nhân ba điểm mỗi miếng mồi.';

  @override
  String dchClaimedReward(Object coins, Object xp) {
    return 'Đã nhận $coins xu và $xp XP!';
  }

  @override
  String dchClaimedCoins(Object coins) {
    return 'Đã nhận $coins xu!';
  }

  @override
  String get dchWatchTo2x => 'XEM ĐỂ NHẬN 2×';

  @override
  String dchDoubledBonus(Object coins) {
    return '🎉 Nhân đôi! +$coins xu thưởng!';
  }

  @override
  String get dchAllCompleteTitle => 'Hoàn thành mọi thử thách!';

  @override
  String get dchBonusClaimed => 'Đã nhận quà thưởng thêm';

  @override
  String get dchBonusPending =>
      'Còn quà thưởng thêm — nhận một thử thách bất kỳ';

  @override
  String get dchCheckBack => 'Quay lại sau để có thử thách hằng ngày mới!';

  @override
  String get dchAbout => 'Về thử thách hằng ngày';

  @override
  String get dchAbout1 => 'Thử thách mới vào nửa đêm mỗi ngày';

  @override
  String get dchAbout2 => 'Hoàn thành thử thách để kiếm xu';

  @override
  String get dchAbout3 => 'Nhận XP để lên cấp hồ sơ';

  @override
  String get dchAbout4 => 'Hoàn thành cả 3 để nhận quà thưởng thêm!';

  @override
  String get dchAllBonusTitle => 'Thưởng trọn bộ thử thách';

  @override
  String get dchAllBonusDesc => 'Hoàn thành mọi thử thách của hôm nay.';

  @override
  String get wqNoQuests => 'Chưa có nhiệm vụ tuần — quay lại vào thứ Hai nhé';

  @override
  String get wqTitle => 'Nhiệm vụ tuần';

  @override
  String get rvNotFound => 'Không tìm thấy bản ghi';

  @override
  String get rvLoadFailed => 'Không tải được bản ghi';

  @override
  String get rvLoadingTitle => 'Đang tải bản ghi...';

  @override
  String get rvLoading => 'Đang tải bản ghi...';

  @override
  String get rvGoBack => 'Quay lại';

  @override
  String get rvScore => 'Điểm';

  @override
  String get rvLevel => 'Cấp';

  @override
  String get rvFrame => 'Khung hình';

  @override
  String get rvTime => 'T.gian';

  @override
  String get rvNoFrameData => 'Không có dữ liệu';

  @override
  String get rvSpeedLabel => 'Tốc độ: ';

  @override
  String rvAteFood(Object type) {
    return '🍎 Đã ăn mồi: $type';
  }

  @override
  String rvCollectedPowerUp(Object type) {
    return '⚡ Đã nhặt bổ trợ: $type';
  }

  @override
  String get unEmpty => 'Tên không được để trống';

  @override
  String get unSetFailed => 'Không đặt được tên';

  @override
  String get unPickTitle => 'Chọn tên của bạn';

  @override
  String get unPickBody =>
      'Đây là tên hiện trên bảng xếp hạng. Chúng tôi đã chọn sẵn một tên cho bạn — cứ giữ hoặc đổi tùy thích.';

  @override
  String get unLabel => 'Tên người chơi';

  @override
  String get unSaving => 'ĐANG LƯU...';

  @override
  String get unContinue => 'TIẾP TỤC';

  @override
  String get unChangeAnytime =>
      'Bạn có thể đổi tên bất cứ lúc nào trong Cài đặt.';

  @override
  String unMinLength(Object min) {
    return 'Tên phải có ít nhất $min ký tự';
  }

  @override
  String unMaxLength(Object max) {
    return 'Tên không được dài quá $max ký tự';
  }

  @override
  String get unPattern =>
      'Tên phải bắt đầu bằng chữ cái và chỉ gồm chữ cái, chữ số và dấu gạch dưới';

  @override
  String get unReserved => 'Tên này đã được dành riêng, không thể dùng';

  @override
  String get unTaken => 'Tên này đã có người dùng';

  @override
  String get unUpdateFailed => 'Không cập nhật được tên';

  @override
  String pcVersionLine(Object version) {
    return 'Phiên bản $version · vui lòng xem và đồng ý để tiếp tục';
  }

  @override
  String get pcTabPrivacy => 'Chính sách quyền riêng tư';

  @override
  String get pcTabTerms => 'Điều khoản sử dụng';

  @override
  String get pcAgree =>
      'Tôi đã đọc và đồng ý với Chính sách quyền riêng tư và Điều khoản sử dụng mới';

  @override
  String get pcContinue => 'Tiếp tục';

  @override
  String lgAvailableAt(Object url) {
    return 'Tài liệu này có tại $url.';
  }

  @override
  String get lgUnavailable =>
      'Hiện chưa xem được tài liệu này. Vui lòng thử lại sau.';

  @override
  String get auTitle => 'Đăng ký tài khoản để mua hàng';

  @override
  String get auBody =>
      'Tài khoản khách có thể chơi và lưu tiến trình trên máy, nhưng không thể mua hàng hay đăng ký gói. Hãy liên kết tài khoản để mở tính năng mua hàng — xu, vật phẩm trang trí và kỷ lục của bạn vẫn được giữ nguyên.';

  @override
  String get auSignInTitle => 'Lưu tiến trình';

  @override
  String get auSignInBody =>
      'Liên kết tài khoản để giữ an toàn cho xu, vật phẩm trang trí và kỷ lục, rồi chơi trên mọi thiết bị. Những gì bạn đang có sẽ không bị mất.';

  @override
  String get auApple => 'Tiếp tục với Apple';

  @override
  String get auAppleSub =>
      'Đăng nhập bằng Apple ID. Email của bạn có thể được giữ kín.';

  @override
  String get auGoogle => 'Tiếp tục với Google';

  @override
  String get auGoogleSub => 'Cách nhanh nhất. Đăng nhập bằng tài khoản Google.';

  @override
  String get auLinked => 'Đã liên kết tài khoản. Giờ bạn có thể mua hàng.';

  @override
  String get auEmail => 'Tạo tài khoản bằng email';

  @override
  String get auEmailSub =>
      'Dùng email bất kỳ và mật khẩu bạn chọn. Khôi phục trên mọi thiết bị.';

  @override
  String get auNotNow => 'Để sau';

  @override
  String get auErrCredentialInUse =>
      'Thông tin đăng nhập đó đã liên kết với tài khoản khác. Hãy thử đăng nhập bằng nó.';

  @override
  String get auErrAlreadyLinked => 'Tài khoản này đã được liên kết.';

  @override
  String get auErrRequiresRecentLogin =>
      'Để bảo mật, hãy đăng nhập lại trước khi liên kết.';

  @override
  String get auErrNetwork => 'Lỗi mạng. Hãy kiểm tra kết nối.';

  @override
  String get auErrGeneric => 'Liên kết không thành công. Hãy thử lại.';

  @override
  String get sroSettingUpTitle => 'Đang thiết lập tài khoản…';

  @override
  String get sroSettingUpBody =>
      'Đang chuẩn bị mọi thứ cho lần chơi đầu tiên. Việc này chỉ diễn ra một lần.';

  @override
  String get sroLoadingTitle => 'Đang tải dữ liệu trước đây…';

  @override
  String get sroLoadingBody =>
      'Đang lấy thống kê, thành tựu, xu và những món đã mở khóa từ đám mây.';

  @override
  String get sroRestoringTitle => 'Đang khôi phục tiến trình…';

  @override
  String get sroRestoringBody =>
      'Đang đưa mọi thứ vào thiết bị này. Đừng đóng ứng dụng nhé.';

  @override
  String get sroDoneTitle => 'Xong rồi!';

  @override
  String get sroDoneBody => 'Đã khôi phục tiến trình của bạn.';

  @override
  String get sroFailedTitle => 'Không khôi phục được dữ liệu';

  @override
  String get sroFailedBody =>
      'Hiện không kết nối được với đám mây. Hãy kiểm tra mạng rồi thử lại. Bạn cũng có thể tiếp tục mà không khôi phục — chúng tôi sẽ thử lại vào lần tới bạn mở ứng dụng.';

  @override
  String get sroTryAgain => 'Thử lại';

  @override
  String get sroContinueAnyway => 'Vẫn tiếp tục';

  @override
  String get ssiOfflinePending => 'Offline - Thay đổi sẽ đồng bộ khi có mạng';

  @override
  String get ssiSyncing => 'Đang đồng bộ...';

  @override
  String get ssiAllSynced => 'Đã đồng bộ mọi dữ liệu';

  @override
  String ssiFailedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục đồng bộ thất bại',
    );
    return '$_temp0';
  }

  @override
  String ssiPendingCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục đang chờ đồng bộ',
    );
    return '$_temp0';
  }

  @override
  String get ssiOffline => 'Offline';

  @override
  String get rvoLoadingAd => 'Đang tải quảng cáo…';

  @override
  String get tbTimesUp => 'HẾT GIỜ!';

  @override
  String tbKeepGoing(Object seconds) {
    return 'Chơi tiếp · ${seconds}s';
  }

  @override
  String tbWatchAd(Object seconds) {
    return 'Xem quảng cáo — +${seconds}s';
  }

  @override
  String get tbEndRun => 'Kết thúc ván';

  @override
  String get dbTitle => 'Thưởng mỗi ngày';

  @override
  String get dbClaimToday => 'Nhận phần thưởng hôm nay nào!';

  @override
  String get dbComeBack => 'Mai quay lại nhé!';

  @override
  String dbDayChip(Object day) {
    return 'N$day';
  }

  @override
  String get dbTodaysReward => 'Thưởng hôm nay';

  @override
  String get dbAlreadyClaimed => 'Hôm nay đã nhận rồi';

  @override
  String get dbClaim => 'NHẬN THƯỞNG';

  @override
  String get dbClaim2x => 'NHẬN 2× — XEM QUẢNG CÁO';

  @override
  String get npPrimerTitle => 'Đừng bỏ lỡ!';

  @override
  String get npPrimerBody =>
      'Mỗi ngày chúng tôi chỉ gửi vài thông báo — nhắc thử thách hằng ngày và các sự kiện đặc biệt.\n\nKhông spam, hứa luôn. 🐍';

  @override
  String get npMaybeLater => 'Để sau';

  @override
  String get npAllSet => '🎉 Xong rồi!';

  @override
  String get npTurnOn => 'Bật';

  @override
  String get npSoftTitle => 'Muốn cập nhật tin?';

  @override
  String get npSoftBody =>
      'Bật thông báo để được nhắc về thử thách hằng ngày và chuỗi ngày chơi — cùng những tin lớn như các đợt tặng Pro MIỄN PHÍ và sự kiện đặc biệt.\n\nChỉ vài thông báo mỗi ngày, không spam. 🐍';

  @override
  String get npNotNow => 'Để sau';

  @override
  String get npEnable => 'Bật thông báo';

  @override
  String get aroUnlocked => 'MỞ KHÓA THÀNH TỰU';

  @override
  String get aroTapToContinue => 'Chạm để tiếp tục';

  @override
  String get aroSkip => 'BỎ QUA';

  @override
  String aroSkipCount(Object count) {
    return 'BỎ QUA ($count)';
  }

  @override
  String get luLevelUp => 'LÊN CẤP!';

  @override
  String luReached(Object level) {
    return 'Bạn đã đạt cấp $level';
  }

  @override
  String get luNice => 'TUYỆT';

  @override
  String get cfTapContinue => 'Chạm bất kỳ đâu để tiếp tục';

  @override
  String get cfTapSkip => 'Chạm bất kỳ đâu để bỏ qua';

  @override
  String get xgTitle => 'Thoát ván chơi?';

  @override
  String get xgBody => 'Bạn có chắc muốn thoát? Tiến trình của ván này sẽ mất.';

  @override
  String get xgExit => 'Thoát';

  @override
  String get rgTitle => 'Chơi lại từ đầu?';

  @override
  String get rgBody =>
      'Bạn có chắc muốn chơi lại từ đầu? Ván hiện tại sẽ bị bỏ.';

  @override
  String get rgRestart => 'Chơi lại';

  @override
  String get ccTitle => 'Bạn muốn chơi kiểu nào?';

  @override
  String get ccBody =>
      'Chọn một kiểu — đổi lại bất cứ lúc nào trong Cài đặt → Điều khiển.';

  @override
  String get ccSwipe => 'Cử chỉ vuốt';

  @override
  String get ccSwipeSub => 'Vuốt bất kỳ đâu trên bàn chơi để rẽ.';

  @override
  String get ccDpad => 'Dùng D-Pad';

  @override
  String get ccDpadSub => 'Nút chỉ hướng trên màn hình.';

  @override
  String rcCoinsAdded(Object coins) {
    return '🎉 +$coins xu đã vào ví của bạn!';
  }

  @override
  String rcWatchAd(Object coins) {
    return 'Xem quảng cáo — +$coins xu';
  }

  @override
  String get rcNoAd => 'Hiện chưa có quảng cáo';

  @override
  String get raOptIn => 'Tùy bạn chọn — xem để nhận thưởng';

  @override
  String get compassSemantics => 'Chỉ báo hướng vuốt';

  @override
  String homeBonusDoubled(Object coins) {
    return '🎉 Nhân đôi thưởng mỗi ngày — +$coins xu!';
  }

  @override
  String get nsNewNotification => 'Bạn có thông báo mới';

  @override
  String get nsAchievementUnlocked => '🏆 Mở khóa thành tựu!';

  @override
  String get nsDailyReminderTitle => '🐍 Đến giờ chơi Snake Classic rồi!';

  @override
  String get nsDailyReminderBody =>
      'Hoàn thành thử thách hằng ngày và leo bảng xếp hạng nào!';

  @override
  String get mpErrMatchmaking => 'Tìm trận không thành công. Hãy thử lại.';

  @override
  String get mpErrCreateFailed => 'Không tạo được ván đấu';

  @override
  String get mpErrJoinFailed =>
      'Không vào được trận. Phòng có thể đã đầy hoặc không tồn tại.';

  @override
  String get mpErrReadyFailed => 'Không cập nhật được trạng thái sẵn sàng';

  @override
  String get mpErrStartFailed => 'Không bắt đầu được trận';

  @override
  String get mpErrStartTimeout => 'Bắt đầu trận quá lâu. Hãy thử lại.';

  @override
  String get mpErrReconnectFailed => 'Không kết nối lại được với trận đấu.';

  @override
  String get mpErrConnectionLost =>
      'Mất kết nối — không thể tiếp tục trận đấu.';

  @override
  String get mpErrMatchEndedAway => 'Trận đấu đã kết thúc khi bạn vắng mặt.';

  @override
  String get mpErrWaitingReady => 'Đang chờ mọi người sẵn sàng';

  @override
  String get mpErrOnlyHost => 'Chỉ chủ phòng mới có thể bắt đầu trận';

  @override
  String get mpErrSessionExpired => 'Phiên chơi đã hết hạn. Hãy tạo trận mới';

  @override
  String get mpErrAlreadyStarted => 'Trận này đã bắt đầu';

  @override
  String get mpErrNeedTwoPlayers => 'Trận đấu cần đúng 2 người chơi';

  @override
  String get mpErrSignIn => 'Hãy đăng nhập để chơi nhiều người';

  @override
  String get mpErrReconnectExpired => 'Đã hết thời gian kết nối lại';

  @override
  String get mpErrCheckInternet => 'Mất kết nối. Hãy kiểm tra mạng của bạn';

  @override
  String get mpErrUnableJoin => 'Không vào được phòng. Hãy thử lại';

  @override
  String get mpErrGeneric => 'Đã xảy ra lỗi. Hãy thử lại';

  @override
  String stDurSeconds(Object s) {
    return '${s}s';
  }

  @override
  String stDurMinutes(Object m) {
    return '${m}p';
  }

  @override
  String stDurHours(Object h) {
    return '${h}h';
  }

  @override
  String stDurMinSec(Object m, Object s) {
    return '${m}p ${s}s';
  }

  @override
  String stDurHourMin(Object h, Object m) {
    return '${h}h ${m}p';
  }

  @override
  String wqClaimable(Object count) {
    return '$count quà chờ nhận';
  }

  @override
  String wqClaimToast(Object coins, Object xp) {
    return '+$coins xu, +$xp XP vé mùa';
  }

  @override
  String get insPoints10 => '10 điểm';

  @override
  String get insPoints25 => '25 điểm';

  @override
  String get insPoints50 => '50 điểm';

  @override
  String get unRules =>
      '• 3-20 ký tự\n• Bắt đầu bằng chữ cái\n• Chỉ gồm chữ cái, chữ số và dấu gạch dưới';

  @override
  String get dcTitleScoreEasy => 'Điểm khởi động';

  @override
  String get dcTitleScoreMedium => 'Tay chơi có nghề';

  @override
  String get dcTitleScoreHard => 'Cao thủ ghi điểm';

  @override
  String get dcTitleFoodEasy => 'Rắn đói';

  @override
  String get dcTitleFoodMedium => 'Mở tiệc';

  @override
  String get dcTitleFoodHard => 'Ăn không no';

  @override
  String get dcTitleSurvivalEasy => 'Sống sót';

  @override
  String get dcTitleSurvivalMedium => 'Bền bỉ';

  @override
  String get dcTitleSurvivalHard => 'Bất diệt';

  @override
  String get dcTitleGamesEasy => 'Chơi cho vui';

  @override
  String get dcTitleGamesMedium => 'Chăm chỉ';

  @override
  String get dcTitleGamesHard => 'Nghiện rắn';

  @override
  String get dcTitleModeEasy => 'Mê Cổ điển';

  @override
  String get dcTitleModeMedium => 'Thiền sư';

  @override
  String get dcTitleModeHard => 'Quỷ tốc độ';

  @override
  String dcDescScore(Object target) {
    return 'Ghi ít nhất $target điểm trong một ván';
  }

  @override
  String dcDescFood(Object target) {
    return 'Ăn $target mồi hôm nay';
  }

  @override
  String dcDescSurvival(Object target) {
    return 'Sống sót $target giây trong một ván';
  }

  @override
  String dcDescGames(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Chơi $target ván hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get lbGoCoinsBanked => 'đã cộng vào ví xu · chơi tiếp nào';

  @override
  String lbHomeDailySubShort(String time, String coins) {
    return '$time · +$coins¢';
  }

  @override
  String dcDescMode(num target, Object mode) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Chơi $target ván ở $mode',
    );
    return '$_temp0';
  }

  @override
  String get wqTitleScoreEasy => 'Khởi động tuần';

  @override
  String get wqTitleScoreMedium => 'Phản xạ nhạy hơn';

  @override
  String get wqTitleScoreHard => 'Nhà vô địch điểm';

  @override
  String get wqTitleFoodEasy => 'Ăn vặt cả tuần';

  @override
  String get wqTitleFoodMedium => 'Háu ăn';

  @override
  String get wqTitleFoodHard => 'Không đáy';

  @override
  String get wqTitleGamesEasy => 'Năm ván mỗi tuần';

  @override
  String get wqTitleGamesMedium => 'Thói quen mới nở';

  @override
  String get wqTitleGamesHard => 'Rắn marathon';

  @override
  String get wqTitleSurvivalEasy => 'Trườn hai phút';

  @override
  String get wqTitleSurvivalMedium => 'Trườn năm phút';

  @override
  String get wqTitleSurvivalHard => 'Trườn mười phút';

  @override
  String get wqTitleTournament => 'Khách quen giải đấu';

  @override
  String get wqTitleDailyEasy => 'Chăm mỗi ngày';

  @override
  String get wqTitleDailyMedium => 'Thạo việc mỗi ngày';

  @override
  String wqDescScore(Object target) {
    return 'Ghi $target điểm trong một ván';
  }

  @override
  String wqDescFood(Object target) {
    return 'Ăn $target mồi trong tuần này';
  }

  @override
  String wqDescGames(Object target) {
    return 'Chơi $target ván trong tuần này';
  }

  @override
  String wqDescSurvival(Object target) {
    return 'Sống sót ${target}s trong một ván';
  }

  @override
  String wqDescTournament(num target) {
    String _temp0 = intl.Intl.pluralLogic(
      target,
      locale: localeName,
      other: 'Chơi $target ván giải đấu',
    );
    return '$_temp0';
  }

  @override
  String wqDescDaily(Object target) {
    return 'Hoàn thành $target thử thách hằng ngày tuần này';
  }

  @override
  String tnNameDaily(Object date) {
    return 'Thử thách ngày - $date';
  }

  @override
  String tnNameWeekly(Object week) {
    return 'Giải vô địch tuần - Tuần $week';
  }

  @override
  String tnNameMonthly(Object monthYear) {
    return 'Grand Prix tháng - $monthYear';
  }

  @override
  String get tnDescDaily =>
      'Tranh điểm cao nhất trong thử thách 24 giờ hôm nay! Người chơi dẫn đầu giành xu và vinh quang.';

  @override
  String get tnDescWeekly =>
      'Cuộc so tài đỉnh cao trong tuần! Đọ sức với những người chơi giỏi nhất để giành thưởng lớn.';

  @override
  String get tnDescMonthly =>
      'Giải đấu lớn nhất tháng! Hãy chứng tỏ bạn là bậc thầy rắn.';

  @override
  String tnRewardRank(Object rank) {
    return 'Hạng $rank';
  }

  @override
  String tnRewardCoinDesc(Object rank) {
    return 'Xu thưởng cho hạng $rank';
  }

  @override
  String get achTitleScore1500 => 'Đà tiến';

  @override
  String get achDescScore1500 => 'Ghi 1.500 điểm trong một ván';

  @override
  String get achTitleScore3000 => 'Thừa thắng';

  @override
  String get achDescScore3000 => 'Ghi 3.000 điểm trong một ván';

  @override
  String get achTitleScore7500 => 'Không ngừng';

  @override
  String get achDescScore7500 => 'Ghi 7.500 điểm trong một ván';

  @override
  String get achTitleScore15000 => 'Thợ săn đỉnh cao';

  @override
  String get achDescScore15000 => 'Ghi 15.000 điểm trong một ván';

  @override
  String get achTitleScore35000 => 'Trí óc cỗ máy';

  @override
  String get achDescScore35000 => 'Ghi 35.000 điểm trong một ván';

  @override
  String get achTitleScore75000 => 'Vượt tầm phàm nhân';

  @override
  String get achDescScore75000 => 'Ghi 75.000 điểm trong một ván';

  @override
  String get achTitleScore250000 => 'Một phần tư triệu';

  @override
  String get achDescScore250000 => 'Ghi 250.000 điểm trong một ván';

  @override
  String get achTitleBeyondTime => 'Vượt thời gian';

  @override
  String get achDescBeyondTime => 'Sống sót 45 phút trong một ván';

  @override
  String get achTitleHourbound => 'Tròn một giờ';

  @override
  String get achDescHourbound => 'Sống sót trọn một giờ trong một ván';

  @override
  String get achTitleSnakeDevotee => 'Tín đồ rắn';

  @override
  String get achDescSnakeDevotee => 'Chơi 2.500 ván';

  @override
  String get achTitleTenThousandClub => 'Hội mười nghìn';

  @override
  String get achDescTenThousandClub => 'Chơi 10.000 ván';

  @override
  String get achTitleZenVeteran => 'Lão làng Zen';

  @override
  String get achDescZenVeteran => 'Chơi xong 100 ván Zen';

  @override
  String get achTitleSpeedVeteran => 'Lão làng tốc độ';

  @override
  String get achDescSpeedVeteran => 'Chơi xong 100 ván Thử thách tốc độ';

  @override
  String get achTitleMultifoodVeteran => 'Lão làng Nhiều mồi';

  @override
  String get achDescMultifoodVeteran => 'Chơi xong 100 ván Nhiều mồi';

  @override
  String get achTitleTimeattackVeteran => 'Lão làng Đua thời gian';

  @override
  String get achDescTimeattackVeteran => 'Chơi xong 100 ván Đua thời gian';

  @override
  String get achTitleSurvivalVeteran => 'Lão làng Sinh tồn';

  @override
  String get achDescSurvivalVeteran => 'Chơi xong 100 ván Sinh tồn';

  @override
  String get achTitlePumInitiate => 'Tân binh trong bão';

  @override
  String get achDescPumInitiate => 'Chơi xong 10 ván Bão bổ trợ';

  @override
  String get achTitlePumVeteran => 'Lão làng trong bão';

  @override
  String get achDescPumVeteran => 'Chơi xong 100 ván Bão bổ trợ';

  @override
  String get achTitlePerfectInitiate => 'Kỹ tính';

  @override
  String get achDescPerfectInitiate => 'Chơi xong 10 lần Ván hoàn hảo';

  @override
  String get achTitlePerfectVeteran => 'Kỷ luật';

  @override
  String get achDescPerfectVeteran => 'Chơi xong 100 lần Ván hoàn hảo';

  @override
  String get achTitleZen10000 => 'Zen tràn đầy';

  @override
  String get achDescZen10000 => 'Ghi 10.000 điểm ở chế độ Zen';

  @override
  String get achTitleSpeed5000 => 'Nhòe hình';

  @override
  String get achDescSpeed5000 => 'Ghi 5.000 điểm ở Thử thách tốc độ';

  @override
  String get achTitleMultifood10000 => 'Buffet bất tận';

  @override
  String get achDescMultifood10000 => 'Ghi 10.000 điểm ở Nhiều mồi';

  @override
  String get achTitleTimeattack5000 => 'Chạy đua đồng hồ';

  @override
  String get achDescTimeattack5000 => 'Ghi 5.000 điểm ở Đua thời gian';

  @override
  String get achTitlePum2000 => 'Nạp đầy lực';

  @override
  String get achDescPum2000 => 'Ghi 2.000 điểm ở Bão bổ trợ';

  @override
  String get achTitlePerfect1000 => 'Không một lỗi';

  @override
  String get achDescPerfect1000 => 'Ghi 1.000 điểm ở Ván hoàn hảo';

  @override
  String get achTitleComboSingularity => 'Điểm kỳ dị combo';

  @override
  String get achDescComboSingularity => 'Đạt combo 200x trong một ván';

  @override
  String get achTitleWorldSerpent => 'Mãng xà thế giới';

  @override
  String get achDescWorldSerpent => 'Nuôi rắn dài đến 750';

  @override
  String get achTitleLightspeed => 'Tốc độ ánh sáng';

  @override
  String get achDescLightspeed => 'Đạt cấp 30 trong một ván';

  @override
  String get achTitlePowerOverwhelming => 'Sức mạnh áp đảo';

  @override
  String get achDescPowerOverwhelming => 'Nhặt tổng cộng 5.000 bổ trợ';

  @override
  String get achTitleGreedIsGood => 'Tham cũng tốt';

  @override
  String get achDescGreedIsGood => 'Nhặt 25 bổ trợ Nhân điểm';

  @override
  String get achTitleTimeBender => 'Bẻ cong thời gian';

  @override
  String get achDescTimeBender => 'Nhặt 25 bổ trợ Làm chậm';

  @override
  String get achTitleGastronome => 'Vua ăn';

  @override
  String get achDescGastronome => 'Ăn tổng cộng 100.000 mồi';

  @override
  String get achTitleLivingLegend => 'Huyền thoại sống';

  @override
  String get achDescLivingLegend => 'Tích lũy tổng cộng 50.000.000 điểm';

  @override
  String get achTitlePerpetualMotion => 'Động cơ vĩnh cửu';

  @override
  String get achDescPerpetualMotion => 'Chuỗi 50 ván (mỗi ván từ 30s)';

  @override
  String get achTitleImmaculate => 'Tinh khôi';

  @override
  String get achDescImmaculate => 'Hoàn thành 100 ván hoàn hảo';

  @override
  String get achTitleFortnightFaithful => 'Hai tuần chung thủy';

  @override
  String get achDescFortnightFaithful => 'Chơi 14 ngày liên tiếp';

  @override
  String get achTitleSteadySnake => 'Rắn vững vàng';

  @override
  String get achDescSteadySnake => 'Sống sót từ 30 giây trong 100 ván';

  @override
  String get achTitleMarathonMonth => 'Tinh thần marathon';

  @override
  String get achDescMarathonMonth => 'Sống sót từ 30 giây trong 1.000 ván';

  @override
  String get achTitleLunchtimeLegend => 'Huyền thoại giờ trưa';

  @override
  String get achDescLunchtimeLegend =>
      'Chơi xong một ván từ 12 giờ trưa đến 2 giờ chiều';

  @override
  String get achTitleVersusFirstWin => 'Đối thủ chao đảo';

  @override
  String get achDescVersusFirstWin => 'Thắng trận So tài đầu tiên';

  @override
  String get achTitleVersusWins10 => 'Khách quen đấu tay đôi';

  @override
  String get achDescVersusWins10 => 'Thắng 10 trận So tài';

  @override
  String get achTitleVersusWins50 => 'Vua đấu trường';

  @override
  String get achDescVersusWins50 => 'Thắng 50 trận So tài';

  @override
  String get achTitleVersusHouse5 => 'Khách đến chơi nhà';

  @override
  String get achDescVersusHouse5 => 'Thắng rắn chủ nhà 5 lần';

  @override
  String get achTitleVersusBeatExpert => 'Luật chủ nhà';

  @override
  String get achDescVersusBeatExpert => 'Thắng rắn chủ nhà ở mức mạnh nhất';

  @override
  String get achTitleVersusHumanWin => 'Đối thủ xứng tầm';

  @override
  String get achDescVersusHumanWin => 'Thắng một người chơi thật ở So tài';

  @override
  String get achTitleVersusBlowout => 'Áp đảo';

  @override
  String get achDescVersusBlowout =>
      'Thắng một trận So tài cách biệt từ 50 điểm';

  @override
  String get achTitleCloseCall => 'Suýt nữa thì';

  @override
  String get achDescCloseCall => 'Rẽ thoát va chạm vào phút chót';

  @override
  String get achTitleCloseCall25 => 'Phản xạ mèo';

  @override
  String get achDescCloseCall25 => 'Thoát 25 cú va chạm vào phút chót';

  @override
  String get achTitleCloseCall100 => 'Chín mạng';

  @override
  String get achDescCloseCall100 => 'Thoát 100 cú va chạm vào phút chót';

  @override
  String get achTitleDoubleEscape => 'Thoát hiểm kép';

  @override
  String get achDescDoubleEscape =>
      'Thoát 2 cú va chạm vào phút chót trong một ván';

  @override
  String get achTitleThemeCollector3 => 'Nhà thiết kế';

  @override
  String get achDescThemeCollector3 => 'Sở hữu 3 chủ đề cao cấp';

  @override
  String get achTitleThemeCollector6 => 'Chủ phòng tranh';

  @override
  String get achDescThemeCollector6 => 'Sở hữu 6 chủ đề cao cấp';

  @override
  String get achTitleDressedUp => 'Lên đồ';

  @override
  String get achDescDressedUp => 'Chơi xong một ván có cả skin và vệt sáng';

  @override
  String get achTitleSeasonalStyle => 'Đúng mốt theo mùa';

  @override
  String get achDescSeasonalStyle => 'Chơi xong một ván với chủ đề có hạn';

  @override
  String get achTitleSeasonTier10 => 'Leo hạng mùa giải';

  @override
  String get achDescSeasonTier10 => 'Đạt bậc 10 của mùa giải';

  @override
  String get achTitleSeasonTier30 => 'Đỉnh mùa giải';

  @override
  String get achDescSeasonTier30 => 'Đạt bậc 30 của mùa giải';

  @override
  String get achTitleQuestSweep => 'Quét sạch';

  @override
  String get achDescQuestSweep => 'Hoàn thành mọi nhiệm vụ tuần trong một tuần';

  @override
  String get achTitleChristmasRun => 'Ngày tuyết rơi';

  @override
  String get achDescChristmasRun => 'Chơi xong một ván vào ngày Giáng sinh';

  @override
  String get achTitleNewYearRun => 'Khởi đầu mới';

  @override
  String get achDescNewYearRun => 'Chơi xong một ván vào ngày đầu năm mới';

  @override
  String get legalNoticePrefix => 'Khi chơi, bạn đồng ý với ';

  @override
  String get legalNoticeAnd => ' và ';

  @override
  String get dayOneReminderTitle => 'Chú rắn nhớ bạn rồi 🐍';

  @override
  String dayOneReminderBodyScore(int score) {
    return 'Kỷ lục của bạn là $score. Phá được không?';
  }

  @override
  String get dayOneReminderBodyNoScore =>
      'Làm một ván nhanh nhé? Kỷ lục đầu tiên đang chờ bạn.';

  @override
  String get rvAteFoodUnknown => '🍎 Đã ăn mồi';

  @override
  String get rvCollectedPowerUpUnknown => '⚡ Đã nhặt bổ trợ';

  @override
  String get boardTall => 'Cao';

  @override
  String get boardTallDesc => 'Kín màn hình điện thoại — rộng chỗ để chạy';

  @override
  String get boardTallPlus => 'Cao Plus';

  @override
  String get boardTallPlusDesc => 'Đấu trường dáng điện thoại lớn hơn';

  @override
  String get mpErrReadyTimeout =>
      'Trận đấu chưa bắt đầu — có người chưa sẵn sàng. Chạm Tìm trận để thử lại.';

  @override
  String get mpErrHostDidNotStart =>
      'Chủ phòng không bắt đầu trận. Chạm Tìm trận để thử lại.';

  @override
  String get mpErrNoResult =>
      'Trận đấu đã kết thúc nhưng kết quả không về đến máy này.';

  @override
  String mpLobbyReadyDeadline(int seconds) {
    return 'Sẵn sàng? · ${seconds}s';
  }

  @override
  String get mpLobbyWaitingOpponentReady => 'Đang chờ đối thủ sẵn sàng…';

  @override
  String get gameDirectionalPad => 'Bảng phím hướng';

  @override
  String get gamePauseGame => 'Tạm dừng';

  @override
  String get gameResumeGame => 'Chơi tiếp';

  @override
  String get gameLeaveMatch => 'Rời trận';

  @override
  String get gameSteerUp => 'Đi lên';

  @override
  String get gameSteerDown => 'Đi xuống';

  @override
  String get gameSteerLeft => 'Sang trái';

  @override
  String get gameSteerRight => 'Sang phải';

  @override
  String get mpTurnBlocked => 'Bị chặn';

  @override
  String get insHudPause => 'Nút tạm dừng';

  @override
  String get insHudPauseDesc => 'Tạm dừng hoặc chơi tiếp — góc trên bên phải';

  @override
  String get insDpad => 'D-Pad trên màn hình';

  @override
  String get insDpadDesc => 'Bốn nút mũi tên, mỗi nút một hướng';

  @override
  String get insControlsNote =>
      'Chọn kiểu điều khiển và cỡ nút trong Cài đặt → Điều khiển, hoặc ở menu tạm dừng giữa ván.';

  @override
  String get insVersus => 'So tài';

  @override
  String get insVersusOnline => '1v1 online';

  @override
  String get insVersusOnlineDesc =>
      'Luật cổ điển, hai rắn, một bàn chơi, theo thời gian thực';

  @override
  String get insVersusQuick => 'Đấu nhanh';

  @override
  String get insVersusQuickDesc => 'Tự động tìm đối thủ cho bạn';

  @override
  String get insVersusRoom => 'Phòng riêng';

  @override
  String get insVersusRoomDesc =>
      'Tạo phòng rồi chia sẻ mã, hoặc vào phòng của bạn bè';

  @override
  String get homeVersusCta => 'SO TÀI';

  @override
  String get homeVersusSubtitle => '1v1 Cổ điển · Đấu nhanh hoặc mời bạn bè';

  @override
  String get hwVersusTitle => 'Đấu với người khác';

  @override
  String get hwVersusMsg =>
      'So tài là 1v1 Cổ điển online. Đấu nhanh sẽ tìm đối thủ cho bạn, hoặc bạn tạo phòng riêng và mời bạn bè.';

  @override
  String get hwHelpTitle => 'Còn gì nữa không?';

  @override
  String get hwHelpMsg =>
      'Cài đặt, cùng cúp, bản ghi, giải đấu, bạn bè và luật chơi: tất cả nằm sau bánh răng này.';

  @override
  String get insOnPhone => 'Trên thiết bị này';

  @override
  String get insOnKeyboard => 'Trên bàn phím';

  @override
  String get insSwipe => 'Vuốt';

  @override
  String get insSwipeDesc =>
      'Vuốt bất kỳ đâu trên màn hình: lên, xuống, trái hoặc phải';

  @override
  String get insFoodNote =>
      'Mồi xuất hiện ngẫu nhiên. Càng hiếm càng nhiều điểm.';

  @override
  String get insGoldenApple => 'Táo vàng';

  @override
  String get insGoldenAppleDesc => '100 điểm · biến mất sau vài giây';

  @override
  String get insDietBerry => 'Quả giảm cân';

  @override
  String get insDietBerryDesc => '5 điểm · làm bạn ngắn đi 3';

  @override
  String get rvAteGoldenApple => '✨ Táo vàng!';

  @override
  String get rvAteDietBerry => '🫐 Quả giảm cân: ngắn đi 3';

  @override
  String get insCombos => 'COMBO';

  @override
  String get insCombosBody =>
      'Ăn liên tục để tạo combo: 5 miếng liền được ×1,5 điểm, 10 miếng được ×2, 20 miếng được ×3. Sáu giây không ăn mồi là mất combo (trừ Chế độ Zen).';

  @override
  String get insPowerUps => 'BỔ TRỢ';

  @override
  String get insPowerUpsBody =>
      'Thỉnh thoảng có một bổ trợ hiện trên bàn chơi. Đi qua là có tác dụng ngay.';

  @override
  String get insModes => 'CHẾ ĐỘ CHƠI';

  @override
  String get insModesNote =>
      'Tất cả miễn phí. Đổi chế độ bằng ◀ ▶ ở màn hình sảnh.';

  @override
  String get settingsSectionYourGame => 'CỦA BẠN';

  @override
  String get settingsStatisticsSubtitle => 'Tổng hợp mọi ván bạn đã chơi';

  @override
  String get settingsReplaysSubtitle => 'Xem lại các ván đã lưu';

  @override
  String get updateAvailableTitle => 'Có bản cập nhật';

  @override
  String updateAvailableBody(String version) {
    return 'Snake Classic $version đã có trên App Store. Cập nhật để có tính năng và bản sửa lỗi mới nhất.';
  }

  @override
  String get updateRequiredTitle => 'Cần cập nhật';

  @override
  String get updateRequiredBody =>
      'Phiên bản Snake Classic này không còn được hỗ trợ. Hãy cập nhật từ App Store để chơi tiếp.';

  @override
  String get updateActionUpdate => 'Cập nhật';

  @override
  String get updateActionLater => 'Để sau';

  @override
  String get updateOpenStoreFailed => 'Không mở được App Store';

  @override
  String get updateRequiredBodyPlay =>
      'Phiên bản Snake Classic này không còn được hỗ trợ. Hãy cập nhật từ Google Play để chơi tiếp.';

  @override
  String get updateOpenPlayFailed => 'Không mở được Google Play';

  @override
  String get lbHomeHint => 'LÁI RẮN VÀO MỘT KHỐI. HOẶC CHẠM. TÙY BẠN THÔI.';

  @override
  String get lbDailyAllFed => 'NO NÊ RỒI. MAI QUAY LẠI NHÉ.';

  @override
  String lbModeRow(String index, String count, String mode) {
    return 'CHẾ ĐỘ $index/$count · $mode';
  }

  @override
  String get lbYourBest => 'KỶ LỤC CỦA BẠN';

  @override
  String get lbPlay => 'CHƠI';

  @override
  String lbModeBoard(String mode, String board) {
    return '$mode · $board';
  }

  @override
  String get lbHomeVersus => 'SO TÀI';

  @override
  String lbHomeVersusSub(String rating) {
    return '1v1 · Elo $rating';
  }

  @override
  String lbHomeDaily(String done, String total) {
    return 'MỖI NGÀY $done/$total';
  }

  @override
  String lbHomeDailySub(String time, String coins) {
    return 'đổi mới sau $time · +$coins¢';
  }

  @override
  String get lbHomeSeason => 'MÙA GIẢI';

  @override
  String lbHomeSeasonSub(String tier, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'còn $days ngày',
    );
    return 'Bậc $tier · $_temp0';
  }

  @override
  String get lbHomeRanks => 'XẾP HẠNG';

  @override
  String lbHomeRanksSub(String rank) {
    return '#$rank · đang lên';
  }

  @override
  String lbHomeRanksSubNone(String score) {
    return 'Kỷ lục: $score';
  }

  @override
  String get lbHomeStore => 'CỬA HÀNG';

  @override
  String get lbHomeStoreSub => 'Skin, chủ đề, vệt sáng';

  @override
  String get lbHomeProfile => 'HỒ SƠ';

  @override
  String get lbHomeMenu => 'MENU';

  @override
  String get lbTipLabel => 'MẸO';

  @override
  String get lbTip1 => 'Tường đứng yên. Bạn mới lao vào nó.';

  @override
  String get lbTip2 => 'Combo mất sau 6 giây. Nhai tiếp đi.';

  @override
  String get lbTip3 => 'Chế độ Zen không có tường. Nhưng vẫn có bạn.';

  @override
  String get lbTip4 => 'Ván mức Dễ không lên bảng xếp hạng. Có gì phải ngại.';

  @override
  String get lbTip5 =>
      'Mồi thưởng 25 điểm. Mồi đặc biệt 50. Lòng tham miễn phí.';

  @override
  String get lbTip6 => 'Vuốt sớm một chút. Rắn không thích bất ngờ.';

  @override
  String get lbTip7 => 'Ván hoàn hảo: không đi lại ô cũ lần nào. Chúc may mắn.';

  @override
  String get lbTip8 => 'Người chơi Pro được hồi sinh miễn phí. Nói vậy thôi.';

  @override
  String lbSplashStatus(String pct) {
    return 'ĐANG HÂM NÓNG TÁO… $pct%';
  }

  @override
  String lbSplashFooter(String version) {
    return 'v$version · KHÔNG CHÚ RẮN NÀO BỊ ĐAU';
  }

  @override
  String get lbSetupTitle => 'CHUẨN BỊ';

  @override
  String get lbSetupSubtitle =>
      'Chọn món bạn thích. Chế độ nào cũng miễn phí. Mãi mãi.';

  @override
  String get lbSetupMode => 'CHẾ ĐỘ';

  @override
  String lbSetupModesAside(String count) {
    return '$count CHẾ ĐỘ · KHÔNG THU PHÍ';
  }

  @override
  String get lbSetupBoard => 'BÀN CHƠI';

  @override
  String get lbSetupDifficulty => 'ĐỘ KHÓ';

  @override
  String get lbSetupLoadout => 'HÀNH TRANG';

  @override
  String get lbSetupGet => 'MUA';

  @override
  String get lbBoardTall => 'CAO';

  @override
  String get lbModeLineClassic => 'Tường biết cắn đấy.';

  @override
  String get lbModeLineZen => 'Không tường. Chỉ có chill.';

  @override
  String get lbModeLineSpeed => 'Nhanh. Rồi nhanh hơn.';

  @override
  String get lbModeLineMultiFood => 'Buffet mở cửa rồi.';

  @override
  String get lbModeLineSurvival => '3 mạng. Dùng khéo nhé.';

  @override
  String get lbModeLineTimeAttack => '3 phút. Ăn sạch đi.';

  @override
  String get lbModeLinePowerUp => 'Bổ trợ. Nhiều vô kể.';

  @override
  String get lbModeLinePerfect => 'Đừng dẫm lại ô cũ.';

  @override
  String get lbDiffEasyLine => 'luyện tập · không xếp hạng';

  @override
  String get lbDiffNormalLine => 'nhịp độ cổ điển';

  @override
  String get lbDiffHardLine => 'cho ai thích khoe';

  @override
  String lbComboWarm(String mult) {
    return '×$mult ẤM LÊN';
  }

  @override
  String lbComboHot(String mult) {
    return '×$mult NÓNG · ĂN TIẾP ĐI';
  }

  @override
  String lbComboFire(String mult) {
    return '×$mult BỐC CHÁY';
  }

  @override
  String get lbComboDecay => 'ĂN GÌ ĐI. NGAY.';

  @override
  String get lbComboBroken => 'mất combo. chuyện thường.';

  @override
  String lbLevelUp(String level) {
    return 'CẤP $level · NHANH HƠN RỒI';
  }

  @override
  String lbLevelShort(String level) {
    return 'CẤP $level';
  }

  @override
  String lbPowerInvincible(String secs) {
    return 'BẤT TỬ · ${secs}s';
  }

  @override
  String get lbPowerInvincibleLine => 'tường chỉ để trang trí thôi';

  @override
  String lbPowerSpeed(String secs) {
    return 'TĂNG TỐC · ${secs}s';
  }

  @override
  String get lbPowerSpeedLine => 'bám chắc nhé';

  @override
  String lbPowerSlow(String secs) {
    return 'LÀM CHẬM · ${secs}s';
  }

  @override
  String get lbPowerSlowLine => 'từ từ thôi';

  @override
  String lbPowerScore(String secs) {
    return '2× ĐIỂM · ${secs}s';
  }

  @override
  String lbPowerMagnet(String secs) {
    return 'HÚT MỒI · ${secs}s';
  }

  @override
  String get lbRewindReady => 'SẴN SÀNG TUA LẠI';

  @override
  String perkLevelReached(int level) {
    return 'Đã đạt cấp $level';
  }

  @override
  String get perkPickTitle => 'CHỌN MỘT';

  @override
  String get perkShield => 'Cơ hội nữa';

  @override
  String get perkShieldDesc =>
      'Lần va chạm tới sẽ lùi lại 2 giây thay vì hết ván';

  @override
  String get perkSlow => 'Chậm lại';

  @override
  String get perkSlowDesc => 'Làm chậm trong 20 giây';

  @override
  String get perkDouble => 'Gấp đôi điểm';

  @override
  String get perkDoubleDesc => '2× điểm trong 20 giây';

  @override
  String get perkMagnetDesc => 'Hút mồi ở gần vào miệng rắn trong 20 giây';

  @override
  String lbPowerEnding(String name, String secs) {
    return '$name SẮP HẾT · $secs';
  }

  @override
  String get lbTimeAttackPanic => 'CÒN 10 GIÂY. HOẢNG CÓ TRÁCH NHIỆM NHÉ.';

  @override
  String lbLifeLost(String left) {
    return 'MẤT 1 MẠNG · CÒN $left';
  }

  @override
  String lbHudLen(String len) {
    return 'DÀI $len';
  }

  @override
  String get lbScoreLabel => 'ĐIỂM';

  @override
  String get lbTurnLeft => 'RẼ TRÁI';

  @override
  String get lbTurnRight => 'RẼ PHẢI';

  @override
  String get lbSwipeToSteer => 'VUỐT ĐỂ LÁI';

  @override
  String get lbPauseTitle => 'TẠM DỪNG';

  @override
  String get lbPauseLine => 'Quả táo sẽ đợi. Chắc thế.';

  @override
  String get lbResume => 'CHƠI TIẾP';

  @override
  String get lbResumeSub => '3 · 2 · 1, RỒI CHẠY';

  @override
  String get lbRestart => 'CHƠI LẠI';

  @override
  String get lbRestartSub => 'cùng chế độ';

  @override
  String get lbPauseSettings => 'CÀI ĐẶT';

  @override
  String get lbPauseSettingsSub => 'lái · âm thanh';

  @override
  String get lbQuit => 'THOÁT RA SẢNH';

  @override
  String get lbQuitSub => 'ván kết thúc ở đây';

  @override
  String lbPauseSoFar(String score, String len, String time) {
    return 'ĐẾN GIỜ · $score ĐIỂM · DÀI $len · $time';
  }

  @override
  String get lbCrashWallTitle => 'CỐP!';

  @override
  String lbCrashWall1(String len) {
    return 'Bạn hôn tường khi dài $len.';
  }

  @override
  String get lbCrashWall2 => 'Tường đứng đó trước mà.';

  @override
  String get lbCrashWall3 => 'Tường: xưa nay chưa thua ai.';

  @override
  String get lbCrashWallScore => 'TƯỜNG: 1 · BẠN: 0';

  @override
  String get lbCrashSelfTitle => 'ÁI!';

  @override
  String get lbCrashSelf1 => 'Bạn tự cắn mình. Sao thế?';

  @override
  String get lbCrashSelf2 => 'Đuôi: hình như ngon lắm.';

  @override
  String get lbCrashSelf3 => 'Phát hiện tự ăn mình.';

  @override
  String get lbCrashTimeTitle => 'HẾT GIỜ!';

  @override
  String get lbCrashTime1 => 'Hết giờ. Mấy quả táo chạy thoát rồi.';

  @override
  String lbCrashTime2(String food) {
    return 'Ba phút, $food quả táo. Nể thật.';
  }

  @override
  String get lbCrashStepTitle => 'DẪM RỒI.';

  @override
  String get lbCrashStep1 =>
      'Bạn dẫm lên đường mình đã đi. Ván hoàn hảo không tha đâu.';

  @override
  String get lbCrashQuitTitle => 'BỎ CUỘC.';

  @override
  String get lbCrashQuit1 => 'Bạn tự kết thúc ván. Tụi mình không thấy gì hết.';

  @override
  String get lbCrashGeneric => 'Hết ván.';

  @override
  String lbGameOverHeadline(String line) {
    return '× $line';
  }

  @override
  String get lbReviveTitle => 'THÊM CƠ HỘI?';

  @override
  String lbSeconds(String secs) {
    return '${secs}s';
  }

  @override
  String lbReviveLine(String len, String score) {
    return 'Giữ độ dài $len và cả $score điểm.';
  }

  @override
  String get lbReviveWatch => 'XEM QUẢNG CÁO · MIỄN PHÍ';

  @override
  String lbRevivePay(String cost) {
    return 'TRẢ $cost¢';
  }

  @override
  String lbReviveYouHave(String coins) {
    return 'bạn có $coins';
  }

  @override
  String get lbReviveDecline => 'THÔI, CHO XEM ĐIỂM ĐI';

  @override
  String get lbRevivePro => 'HỒI SINH · MIỄN PHÍ VỚI PRO';

  @override
  String get lbReviveProHint =>
      'Người chơi Pro được hồi sinh miễn phí. Nói vậy thôi.';

  @override
  String get lbGoBest => 'KỶ LỤC';

  @override
  String lbGoBehind(String gap) {
    return '−$gap';
  }

  @override
  String get lbGoBehindLine => 'suýt nữa. (đùa đấy.)';

  @override
  String get lbGoNewBest => 'KỶ LỤC MỚI!';

  @override
  String get lbGoNewBestLine => 'Đóng khung treo đi.';

  @override
  String lbGoRun(String run) {
    return 'VÁN $run';
  }

  @override
  String get lbGoChartTitle => 'VÁN CỦA BẠN, DUỖI THẲNG';

  @override
  String lbGoChartStats(String food, String combo) {
    return '$food MỒI · CAO NHẤT ×$combo';
  }

  @override
  String get lbGoChartCaption => '1 CỘT = 1 MỒI · CÀNG CAO CÀNG NGON';

  @override
  String get lbGoNoBites =>
      'Ván này chưa ăn mồi nào. Biểu đồ bắt đầu từ miếng đầu tiên.';

  @override
  String get lbAgain => 'CHƠI LẠI';

  @override
  String get lbGoContinue => 'CHƠI TIẾP';

  @override
  String lbGoContinueSub(String cost, String len) {
    return '$cost¢ hay quảng cáo · giữ độ dài $len';
  }

  @override
  String lbGoContinueProSub(String len) {
    return 'miễn phí với Pro · giữ độ dài $len';
  }

  @override
  String get lbGoRevive => 'HỒI SINH';

  @override
  String get lbGoReviveWatchAd => 'XEM QUẢNG CÁO';

  @override
  String lbGoReviveOrCoins(String cost) {
    return 'hay $cost¢';
  }

  @override
  String get lbGoReviveFreePro => 'MIỄN PHÍ · PRO';

  @override
  String get lbGoReviveTimedOut => 'HẾT GIỜ';

  @override
  String lbGoEarned(String coins) {
    return 'NHẬN +$coins¢';
  }

  @override
  String lbGoRewardsLine(String ready, String coins, String xp) {
    return '$ready thử thách xong · +$coins¢ · +$xp XP';
  }

  @override
  String get lbGoNothingToClaim => 'chưa có gì để nhận · chơi tiếp nào';

  @override
  String get lbClaim => 'NHẬN';

  @override
  String get lbGoDoubleCoins => '2× XU · QUẢNG CÁO';

  @override
  String get lbGoWatchReplay => 'XEM LẠI VÁN';

  @override
  String get lbHome => 'SẢNH';

  @override
  String get lbDailyTitle => 'MỖI NGÀY';

  @override
  String get lbDailySubtitle => 'Ngày ba bữa phụ. Bác sĩ dặn thế.';

  @override
  String lbDailyProgress(String done, String total) {
    return 'XONG $done/$total';
  }

  @override
  String lbDailyStreak(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'chuỗi: $days ngày',
    );
    return '$_temp0 · đổi mới sau $time';
  }

  @override
  String lbResetsIn(String time) {
    return 'đổi mới sau $time';
  }

  @override
  String get lbClaimAll => 'NHẬN HẾT';

  @override
  String get lbClaimAllDouble => 'NHẬN HẾT ×2';

  @override
  String get lbClaimAllDoubleLine => 'một quảng cáo ngắn, gấp đôi quà';

  @override
  String lbWeeklyTeaser(String done, String total) {
    return 'NHIỆM VỤ TUẦN · $done/$total';
  }

  @override
  String get lbWeeklyTeaserLine => 'quà lớn về vào Chủ nhật';

  @override
  String get lbWeeklyTitle => 'MỖI TUẦN';

  @override
  String get lbWeeklySubtitle => 'Bữa to hơn. Có bảy ngày để ăn hết.';

  @override
  String lbRewardCoinsXp(String coins, String xp) {
    return '$coins¢ · $xp XP';
  }

  @override
  String lbPlayMode(String mode) {
    return 'CHƠI $mode';
  }

  @override
  String get lbTrophiesTitle => 'CÚP';

  @override
  String lbTrophiesSubtitle(String unlocked, String total, String locked) {
    return '$unlocked trên $total. $locked cúp còn lại đang nhìn bạn đấy.';
  }

  @override
  String get lbFilterAll => 'TẤT CẢ';

  @override
  String lbFilterUnlocked(String count) {
    return 'ĐÃ MỞ $count';
  }

  @override
  String lbFilterLocked(String count) {
    return 'CHƯA MỞ $count';
  }

  @override
  String lbTrophiesSummary(String pct, String claimed, String waiting) {
    return 'XONG $pct% · ĐÃ NHẬN $claimed · ĐANG CHỜ $waiting';
  }

  @override
  String get lbClaimed => 'ĐÃ NHẬN';

  @override
  String lbCoinsReward(String coins) {
    return '+$coins¢';
  }

  @override
  String get lbSeasonTitle => 'MÙA GIẢI';

  @override
  String lbSeasonSubtitle(String season, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'còn $days ngày',
    );
    return '$season · $_temp0. Tận dụng nhé.';
  }

  @override
  String lbSeasonEnded(String season) {
    return '$season · đã kết thúc. Sắp có mùa giải mới.';
  }

  @override
  String get lbTier => 'BẬC';

  @override
  String lbTierOf(String max) {
    return '/ $max';
  }

  @override
  String get lbProTrack => 'NHÁNH PRO';

  @override
  String lbXpToTier(String xp, String need, String tier) {
    return '$xp / $need XP ĐẾN BẬC $tier';
  }

  @override
  String lbNextUp(String tier, String track) {
    return 'SẮP TỚI · BẬC $tier · $track';
  }

  @override
  String lbTiersAwayLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Còn $n bậc nữa. Ăn nhanh lên.',
    );
    return '$_temp0';
  }

  @override
  String lbTiersAway(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n BẬC',
    );
    return '$_temp0';
  }

  @override
  String lbXpAd(String xp) {
    return '+$xp XP · XEM QUẢNG CÁO';
  }

  @override
  String get lbYouAreHere => 'BẠN Ở ĐÂY';

  @override
  String get lbFree => 'MIỄN PHÍ';

  @override
  String get lbPro => 'PRO';

  @override
  String get lbRanksTitle => 'XẾP HẠNG';

  @override
  String get lbRanksSubtitle =>
      'Xếp theo ván hay nhất của bạn. Không áp lực đâu.';

  @override
  String get lbTabGlobal => 'QUỐC TẾ';

  @override
  String get lbTabWeekly => 'TUẦN NÀY';

  @override
  String get lbTabFriends => 'BẠN BÈ';

  @override
  String lbRanksYouRow(String rank, String name) {
    return '#$rank · BẠN · $name';
  }

  @override
  String lbRanksYouUnranked(String name) {
    return 'BẠN · $name';
  }

  @override
  String lbRanksGap(String gap, String leader) {
    return 'Kém $leader $gap điểm. Ăn hăng hơn đi.';
  }

  @override
  String get lbRanksLeader => 'Bạn đang #1. Ai cũng đuổi theo bạn.';

  @override
  String get lbRanksEasyOnly =>
      'Ván mức Dễ không được xếp hạng. Mức Thường đang chờ bạn.';

  @override
  String get lbRanksOffline => 'Xếp hạng cần có mạng. Rắn của bạn thì không.';

  @override
  String get lbRanksEmpty => 'Chưa có ai ở đây. Hãy là người đầu tiên.';

  @override
  String lbRunsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ván',
    );
    return '$_temp0';
  }

  @override
  String get lbProfileTitle => 'HỒ SƠ';

  @override
  String get lbProfileSubtitle => 'Rắn của bạn qua các con số.';

  @override
  String get lbFunFact => 'CHUYỆN VUI';

  @override
  String lbFunApples(String apples, int pies) {
    String _temp0 = intl.Intl.pluralLogic(
      pies,
      locale: localeName,
      other: '$pies cái bánh',
    );
    return 'Đã ăn $apples quả táo. Đủ làm chừng $_temp0.';
  }

  @override
  String lbFunMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
    );
    return '$_temp0 trườn bò. Nhớ uống nước nhé.';
  }

  @override
  String lbFunPowerups(int powerups) {
    String _temp0 = intl.Intl.pluralLogic(
      powerups,
      locale: localeName,
      other: 'Đã nhặt $powerups bổ trợ',
    );
    return '$_temp0. Tham ghê, thích đấy.';
  }

  @override
  String get lbSynced => 'ĐÃ ĐỒNG BỘ TIẾN TRÌNH';

  @override
  String get lbSyncedLine => 'Offline à? Cứ chơi đi. Đồng bộ sau cũng được.';

  @override
  String get lbSyncPending => 'ĐANG CHỜ ĐỒNG BỘ';

  @override
  String get lbGuest => 'CHƠI VỚI TƯ CÁCH KHÁCH';

  @override
  String get lbGuestLine => 'Liên kết tài khoản để giữ chú rắn này mãi mãi.';

  @override
  String lbSignedInWith(String provider) {
    return 'ĐĂNG NHẬP · $provider';
  }

  @override
  String get lbStatBest => 'KỶ LỤC';

  @override
  String get lbStatGames => 'SỐ VÁN';

  @override
  String get lbStatPlayTime => 'THỜI GIAN CHƠI';

  @override
  String get lbStatAverage => 'TB/VÁN';

  @override
  String get lbStatFood => 'MỒI ĐÃ ĂN';

  @override
  String get lbStatPowerups => 'BỔ TRỢ';

  @override
  String get lbStats => 'THỐNG KÊ';

  @override
  String get lbReplays => 'BẢN GHI';

  @override
  String get lbFriends => 'BẠN BÈ';

  @override
  String get lbTrophies => 'CÚP';

  @override
  String lbFriendsOn(String count) {
    return '$count ONLINE';
  }

  @override
  String get lbStoreTitle => 'CỬA HÀNG';

  @override
  String get lbStoreSubPro => 'Không quảng cáo. Đủ đồ chất. Tùy bạn.';

  @override
  String get lbStoreSubCoins => 'Xu cho ai thiếu kiên nhẫn.';

  @override
  String get lbStoreSubThemes => 'Bàn chơi mới, tật xấu cũ.';

  @override
  String get lbStoreSubSkins => 'Vẫn chú rắn ấy. Chất hơn nhiều.';

  @override
  String get lbStoreSubTrails => 'Để lại dấu ấn.';

  @override
  String get lbStoreSubPowerups => 'Gian lận tí xíu. Hợp pháp hẳn hoi.';

  @override
  String get lbSnakeCoins => 'XU RẮN';

  @override
  String lbFreeCoins(String coins) {
    return '+$coins¢ TẶNG';
  }

  @override
  String get lbFreeCoinsLine => 'xem quảng cáo ngắn';

  @override
  String get lbProName => 'SNAKE CLASSIC PRO';

  @override
  String get lbProPerkNoAds => 'Không quảng cáo. Không một cái nào.';

  @override
  String get lbProPerkRevive => 'Mỗi ván một lần hồi sinh miễn phí';

  @override
  String lbProPerkThemes(String count) {
    return 'Chơi trong cả $count thế giới rực rỡ';
  }

  @override
  String lbProPerkCosmetics(String skins, String trails) {
    return 'Tùy chọn trong $skins skin và $trails vệt sáng';
  }

  @override
  String get lbProPerkCoins => 'Đủ xu mua đồ nhanh gấp đôi';

  @override
  String get lbMonthly => 'GÓI THÁNG';

  @override
  String get lbYearly => 'GÓI NĂM';

  @override
  String get lbPerMonth => 'mỗi tháng';

  @override
  String get lbGoPro => 'LÊN PRO';

  @override
  String get lbProActive => 'PRO ĐÃ BẬT';

  @override
  String get lbProActiveLine => 'Cảm ơn bạn đã ủng hộ chú rắn.';

  @override
  String get lbStoreFooter =>
      'Giá do cửa hàng ứng dụng của bạn cung cấp. Hủy bất cứ lúc nào.';

  @override
  String get lbRestorePurchases => 'KHÔI PHỤC GIAO DỊCH';

  @override
  String get lbRestoreAccountHint =>
      'Bạn có nhiều tài khoản? Món đã mua luôn thuộc về tài khoản dùng để mua. Hãy đăng nhập bằng tài khoản đó để khôi phục.';

  @override
  String get settingsRestoreSubtitle =>
      'Đăng nhập bằng tài khoản bạn đã dùng để mua';

  @override
  String get purchaseOtherAccountTitle => 'Đã mua trên tài khoản khác';

  @override
  String get purchaseOtherAccountBody =>
      'Món này được mua khi bạn đăng nhập một tài khoản Snake Classic khác và vẫn thuộc về tài khoản đó. Nếu có nhiều tài khoản, hãy đăng nhập bằng tài khoản bạn đã dùng để mua.';

  @override
  String lbBuyPrice(String price) {
    return 'MUA · $price';
  }

  @override
  String lbBuyCoins(String coins) {
    return 'MUA · $coins¢';
  }

  @override
  String get lbOrFreeWithPro => 'hay miễn phí với Pro';

  @override
  String get lbEquipped => 'ĐÃ CHỌN';

  @override
  String get lbEquip => 'CHỌN';

  @override
  String get lbSkinTagGolden => 'Giàu. Nổi tiếng. Hơi vênh.';

  @override
  String get lbSkinTagFire => 'Chạm vào là bỏng.';

  @override
  String get lbSkinTagIce => 'Áp lực mấy vẫn mát.';

  @override
  String get lbSkinTagElectric => 'Nhanh giật cả mình.';

  @override
  String get lbSkinTagRainbow => 'Đủ mọi màu. Cùng một lúc.';

  @override
  String get lbSkinTagNeon => 'Nhìn thấy từ vũ trụ.';

  @override
  String get lbSkinTagShadow => 'Vừa thấy đó thôi.';

  @override
  String get lbSkinTagGalaxy => 'Chứa cả ngàn vì sao.';

  @override
  String get lbSkinTagCrystal => 'Xin nhẹ tay.';

  @override
  String get lbSkinTagCosmic => 'Khí chất cả vũ trụ.';

  @override
  String get lbSkinTagDragon => 'Theo luật thì không phải rồng.';

  @override
  String get lbSettingsTitle => 'CÀI ĐẶT';

  @override
  String get lbSettingsSubtitle => 'Chỉnh đến khi nào thấy vừa tay.';

  @override
  String get lbControls => 'ĐIỀU KHIỂN';

  @override
  String get lbCtrlSwipe => 'VUỐT';

  @override
  String get lbCtrlSwipeSub => 'ở bất kỳ đâu';

  @override
  String get lbCtrlDpad => 'D-PAD';

  @override
  String get lbCtrlDpadSub => '4 mũi tên';

  @override
  String get lbCtrlTurn => 'NÚT RẼ';

  @override
  String get lbCtrlTurnSub => 'trái · phải';

  @override
  String get lbCtrlStick => 'CẦN GẠT';

  @override
  String get lbCtrlStickSub => 'di động';

  @override
  String get lbCtrlTagSwipe => 'Cổ điển';

  @override
  String get lbCtrlTagDpad => 'Chuẩn';

  @override
  String get lbCtrlTagTurn => 'Thư giãn';

  @override
  String get lbCtrlTagStick => 'Tác giả thích nhất';

  @override
  String get gameJoystickHintDetail => 'Trượt lên, xuống, trái hoặc phải';

  @override
  String get lbGameplay => 'LỐI CHƠI';

  @override
  String get lbMode => 'CHẾ ĐỘ';

  @override
  String get lbBoard => 'BÀN CHƠI';

  @override
  String get lbDifficulty => 'ĐỘ KHÓ';

  @override
  String get lbCrashReplay => 'XEM LẠI VA CHẠM';

  @override
  String get lbCrashReplaySub => 'xát muối vào vết thương bao lâu';

  @override
  String lbHighRefreshRate(String rate) {
    return '$rate HZ';
  }

  @override
  String get lbHighRefreshRateGeneric => 'TẦN SỐ QUÉT CAO';

  @override
  String get settingsHighRefreshUnavailable => 'màn hình này không hỗ trợ';

  @override
  String get lbTheme => 'CHỦ ĐỀ';

  @override
  String lbThemeAside(String theme, String free, String premium) {
    return '$theme · $free MIỄN PHÍ · $premium CAO CẤP';
  }

  @override
  String get lbSoundFeel => 'ÂM THANH & CẢM GIÁC';

  @override
  String get lbSoundFx => 'TIẾNG HIỆU ỨNG';

  @override
  String get lbSoundFxSub => 'giòn rụm, đúng ý đồ';

  @override
  String get lbMusic => 'NHẠC';

  @override
  String get lbHaptics => 'RUNG';

  @override
  String get lbHapticsSub => 'rung nhẹ mỗi miếng ăn';

  @override
  String get lb120Hz => '120 HZ';

  @override
  String get lb120HzSub => 'mượt như bơ (nếu điện thoại bạn cũng thế)';

  @override
  String get lbReplayTutorial => 'XEM LẠI HƯỚNG DẪN';

  @override
  String get lbPrivacy => 'QUYỀN RIÊNG TƯ';

  @override
  String get lbVersusTitle => 'SO TÀI';

  @override
  String get lbVersusSubtitle => 'Người thật. Rắn thật. Ăn thua thật.';

  @override
  String get lbWins => 'THẮNG';

  @override
  String get lbLosses => 'THUA';

  @override
  String get lbDraws => 'HÒA';

  @override
  String get lbRating => 'ELO';

  @override
  String get lbQuickMatch => 'ĐẤU NHANH';

  @override
  String get lbQuickMatchLine =>
      '1v1 Cổ điển. Tìm đối thủ cho bạn chỉ trong vài giây.';

  @override
  String get lbFindMatch => 'TÌM TRẬN';

  @override
  String lbSearching(String secs) {
    return 'ĐANG ĐÁNH HƠI ĐỐI THỦ… ${secs}s';
  }

  @override
  String get lbCancel => 'HỦY';

  @override
  String get lbGotCode => 'CÓ MÃ PHÒNG?';

  @override
  String get lbGotCodeLine =>
      'Sáu chữ cái. Hoa hay thường đều được. Tình bạn thì chưa chắc.';

  @override
  String get lbCreateRoom => 'TẠO PHÒNG';

  @override
  String get lbCreateRoomLine => 'Mời bạn thân. Hoặc bạn thù cũng được.';

  @override
  String get lbHouseSnake =>
      'Không ai dám online? Sau 15 giây rắn chủ nhà sẽ vào. Nó không cà khịa đâu.';

  @override
  String get lbTournamentsLive => 'GIẢI ĐẤU · ĐANG MỞ';

  @override
  String get lbTournamentsLine => 'Vé Đồng miễn phí · Vé Bạc & Vàng';

  @override
  String get lbRoomTitle => 'PHÒNG';

  @override
  String get lbRoomSubtitle => 'Chia sẻ mã. Hồi hộp chờ đợi.';

  @override
  String lbPlayersCount(String count, String max) {
    return 'NGƯỜI CHƠI $count/$max';
  }

  @override
  String get lbYou => 'BẠN';

  @override
  String get lbRival => 'ĐỐI THỦ';

  @override
  String get lbWaitingYou => 'ĐANG CHỜ · bấm sẵn sàng đi nào';

  @override
  String get lbWaiting => 'ĐANG CHỜ';

  @override
  String get lbReadyThem => 'SẴN SÀNG · khởi động đầy sát khí';

  @override
  String get lbReadyYou => 'SẴN SÀNG · thần kinh thép';

  @override
  String get lbReadyCheck => 'SẴN SÀNG CHƯA?';

  @override
  String get lbReady => 'SẴN SÀNG';

  @override
  String get lbLeaveRoom => 'RỜI PHÒNG';

  @override
  String get lbVs => 'VS';

  @override
  String get lbLive => 'ĐANG ĐẤU';

  @override
  String lbMatchBehind(String rival, String gap) {
    return '$rival đang hơn $gap điểm. Thật quá đáng.';
  }

  @override
  String lbMatchAhead(String gap) {
    return 'Bạn đang hơn $gap điểm. Đừng chủ quan.';
  }

  @override
  String get lbMatchTied => 'Bằng điểm. Ăn gì đi chứ.';

  @override
  String get lbVictory => 'THẮNG RỒI';

  @override
  String lbVictoryLine(String rival) {
    return 'Bạn đã hạ $rival.';
  }

  @override
  String get lbDefeat => 'THUA RỒI';

  @override
  String lbDefeatLine(String rival) {
    return '$rival thắng trận này.';
  }

  @override
  String get lbDefeatBothCrashed =>
      'Cả hai rắn cùng đâm. Đối thủ thắng nhờ điểm cao hơn.';

  @override
  String lbDefeatLine2(String rival) {
    return 'Giờ $rival sẽ vênh lắm đây.';
  }

  @override
  String get lbDraw => 'HÒA';

  @override
  String get lbDrawLine => 'Cân bằng hoàn hảo. Đấu lại không?';

  @override
  String get lbVersusFooterVictory =>
      'Mỗi trận thắng là một ngôi vương chờ bảo vệ.';

  @override
  String get lbVersusFooterDraw =>
      'Mỗi trận hòa là một trận phân định đang chờ.';

  @override
  String get lbVersusFooterDefeat =>
      'Mỗi trận thua là một trận phục thù đang chờ.';

  @override
  String get lbFinal => 'HẾT';

  @override
  String get lbMatchOver => 'Trận đấu kết thúc.';

  @override
  String get lbLength => 'ĐỘ DÀI';

  @override
  String get lbSurvived => 'SỐNG SÓT';

  @override
  String get lbRematch => 'ĐẤU LẠI';

  @override
  String get lbBackToLobby => 'VỀ PHÒNG CHỜ';

  @override
  String get lbAdBreak => 'NGHỈ QUẢNG CÁO';

  @override
  String lbAdBreakLine(String coins) {
    return 'Sắp có quảng cáo. Xem hết để nhận $coins xu nhé?';
  }

  @override
  String get lbAdBreakLine2 => 'Hoặc xem quảng cáo ngắn, không có xu.';

  @override
  String lbAdStartsIn(String secs) {
    return 'CHẠY SAU $secs · HOẶC CHỌN QUẢNG CÁO NGẮN';
  }

  @override
  String lbAdRewardWhenEnds(String coins) {
    return '+$coins¢ KHI XEM HẾT';
  }

  @override
  String get lbWatchNow => 'XEM NGAY';

  @override
  String get lbShortAd => 'QUẢNG CÁO NGẮN';

  @override
  String get lbAdBackHint => 'Cử chỉ quay lại cũng chọn quảng cáo ngắn.';

  @override
  String get lbAdStarting => 'QUẢNG CÁO SẮP CHẠY…';

  @override
  String get lbNoAdNow => 'Hiện chưa có quảng cáo. Lát nữa thử lại nhé.';

  @override
  String get lbServerDown =>
      'Máy chủ của chúng tôi vừa cộc đầu. Tiến trình của bạn vẫn an toàn trên máy này.';

  @override
  String get lbHomeVersusSubOffline => '1v1 · đối thủ thật';

  @override
  String lbHomeSeasonClaim(String tier, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quà chờ nhận',
    );
    return 'Bậc $tier · $_temp0';
  }

  @override
  String get lbHomeSeasonSubNone => 'Kiếm XP mỗi ván';

  @override
  String get lbMenuHowToPlay => 'CÁCH CHƠI';

  @override
  String get lbMenuTournaments => 'GIẢI ĐẤU';

  @override
  String get lbMenuAbout => 'THÔNG TIN';

  @override
  String get lbMenuHowToPlaySub => 'Cách vuốt, chế độ, bổ trợ';

  @override
  String get lbMenuAboutSub => 'phiên bản, tác giả, pháp lý';

  @override
  String get lbMenuFriendsSub => 'Thêm đối thủ, xem ai online';

  @override
  String get lbMenuTrophiesSub => 'Cột mốc chờ mở khóa';

  @override
  String get lbLoadFailedTitle => 'Không tải được';

  @override
  String get lbLoadFailedLine =>
      'Hãy kiểm tra mạng rồi thử lại. Tiến trình của bạn vẫn an toàn trên máy này.';

  @override
  String get lbSetupLoadoutNone => 'CHẠM ĐỂ LẮP MỘT CÁI';

  @override
  String lbSetupLoadoutArmedOne(String name) {
    return 'ĐÃ LẮP $name';
  }

  @override
  String lbOwnedCount(String count) {
    return '×$count';
  }

  @override
  String lbArmedChip(String name) {
    return 'ĐÃ LẮP · $name';
  }

  @override
  String get lbGuestNoteApple =>
      'Khách có thể chơi và lưu tiến trình trên máy, nhưng không thể mua hàng. Hãy đăng nhập bằng Apple, Google hoặc email khi bạn sẵn sàng đăng ký gói hoặc mua hàng.';

  @override
  String get lbGuestNoteNoApple =>
      'Khách có thể chơi và lưu tiến trình trên máy, nhưng không thể mua hàng. Hãy đăng nhập bằng Google hoặc email khi bạn sẵn sàng đăng ký gói hoặc mua hàng.';

  @override
  String get lbAuthLegalTitle => 'RIÊNG TƯ + ĐIỀU KHOẢN';

  @override
  String get lbConsentTitle => 'ĐIỀU KHOẢN MỚI';

  @override
  String get lbEmailTitle => 'EMAIL';

  @override
  String get lbEmailLinkTitle => 'LƯU TIẾN TRÌNH';

  @override
  String get lbUsernameTitle => 'TÊN CỦA BẠN';

  @override
  String get lbShowPassword => 'Hiện mật khẩu';

  @override
  String get lbHidePassword => 'Ẩn mật khẩu';

  @override
  String get lbSignedIn => 'ĐÃ ĐĂNG NHẬP';

  @override
  String get lbProviderGoogle => 'GOOGLE';

  @override
  String get lbProviderApple => 'APPLE';

  @override
  String get lbProviderEmail => 'EMAIL';

  @override
  String get lbStatsSubtitle => 'Ván nào cũng được tính. Kể cả ván tệ.';

  @override
  String get lbTrendUp => 'ĐANG TĂNG';

  @override
  String get lbTrendDown => 'ĐANG GIẢM';

  @override
  String get lbTrendFlat => 'ỔN ĐỊNH';

  @override
  String get lbReplaysSubtitle =>
      'Lưu trên thiết bị này. Không bao giờ tải lên.';

  @override
  String get lbReplayTitle => 'BẢN GHI';

  @override
  String get lbReplayEnded => 'KẾT THÚC';

  @override
  String lbSpeedX(String speed) {
    return '$speed×';
  }

  @override
  String get lbPause => 'DỪNG';

  @override
  String get lbReplayPrevFrame => 'KHUNG HÌNH TRƯỚC';

  @override
  String get lbReplayNextFrame => 'KHUNG HÌNH SAU';

  @override
  String get lbFriendsSubtitle =>
      'Những chú rắn quen. Những đối thủ sẽ thua bạn.';

  @override
  String lbDurDayHour(String d, String h) {
    return '${d}n ${h}h';
  }

  @override
  String lbBonusStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'CHUỖI $days NGÀY',
    );
    return '$_temp0';
  }

  @override
  String lbPoints(String points) {
    return '$points ĐIỂM';
  }

  @override
  String get lbRefresh => 'LÀM MỚI';

  @override
  String get lbRouteErrorTitle => 'LẠC ĐƯỜNG RỒI';

  @override
  String get lbRouteErrorBody =>
      'Màn hình đó không có trong phiên bản này của trò chơi.';

  @override
  String get lbRouteErrorHome => 'VỀ SẢNH';

  @override
  String lbVersionShort(String version) {
    return 'v$version';
  }

  @override
  String get lbCtrlReference => 'CỬ CHỈ & PHÍM';

  @override
  String get lbCtrlReferenceSub => 'mỗi cú vuốt và phím làm gì';

  @override
  String lbThemeSwatchLocked(String theme) {
    return '$theme, chưa mở';
  }

  @override
  String get lbLanguageRow => 'NGÔN NGỮ ỨNG DỤNG';

  @override
  String get lbPerYearBestValue => 'mỗi năm · tiết kiệm nhất';

  @override
  String lbPerYearPerMonth(String perMonth) {
    return 'mỗi năm\n$perMonth/tháng';
  }

  @override
  String storeSaleTitle(int percent) {
    return 'ƯU ĐÃI PRO: GIẢM $percent%';
  }

  @override
  String storeSaleEnds(String date) {
    return 'Kết thúc $date. Gói của bạn gia hạn theo giá ưu đãi.';
  }

  @override
  String storeSaleChip(int percent) {
    return '-$percent%';
  }

  @override
  String lbHomeStoreSale(int percent) {
    return 'Pro đang giảm $percent%';
  }

  @override
  String storeSavePercent(int percent) {
    return 'TIẾT KIỆM $percent%';
  }

  @override
  String storePlanTermsTrial(int days, String price, String period) {
    return '$days ngày miễn phí, sau đó $price$period. Hủy trước khi hết dùng thử thì bạn sẽ không bị tính phí.';
  }

  @override
  String storePlanTermsRenew(String price, String period) {
    return '$price$period, tự động gia hạn. Hủy bất cứ lúc nào.';
  }

  @override
  String get lbProAlsoIncluded => 'CÒN CÓ THÊM';

  @override
  String get lbFreeTrack => 'NHÁNH MIỄN PHÍ';

  @override
  String lbSeasonSubtitleSoon(String season, String left) {
    return '$season · $left. Tận dụng nhé.';
  }

  @override
  String get lbEndsIn => 'CÒN LẠI';

  @override
  String get lbStartsIn => 'MỞ SAU';

  @override
  String get dfTitle => 'Bạn thấy trò chơi thế nào?';

  @override
  String get dfBody => 'Chấm từ 1 đến 5. Bình luận nếu bạn muốn.';

  @override
  String get dfLow => 'Chưa ổn';

  @override
  String get dfHigh => 'Rất thích';

  @override
  String dfRatingOption(int rating) {
    return '$rating trên 5';
  }

  @override
  String get dfFixFirst => 'Chúng tôi nên sửa gì trước? (không bắt buộc)';

  @override
  String get dfTooHard => 'Quá khó';

  @override
  String get dfCommentLabel => 'Bình luận (không bắt buộc)';

  @override
  String get dfSend => 'Gửi';

  @override
  String get dfNotNow => 'Để sau';

  @override
  String get dfThanks => 'Cảm ơn bạn — hữu ích lắm!';

  @override
  String get lbHomeFreePowerUp => 'BỔ TRỢ';

  @override
  String get lbHomeFreePowerUpSub => 'miễn phí · quảng cáo ngắn';

  @override
  String get lbHomePowerUps => 'BỔ TRỢ';

  @override
  String lbHomePowerUpsSub(String count) {
    return 'có $count · lắp một cái đi';
  }

  @override
  String get controlsHintSwipe => 'Vuốt để rẽ';

  @override
  String get controlsHintButtons => 'Chạm mũi tên để rẽ';

  @override
  String get controlsHintTurn => 'Chạm trái hoặc phải để rẽ';

  @override
  String get goNextUp => 'SẮP TỚI';

  @override
  String goNextSeasonTier(Object tier) {
    return 'Mùa giải · bậc $tier';
  }

  @override
  String goNextSeasonXp(Object xp) {
    return '+$xp XP';
  }

  @override
  String goNextTomorrow(Object day, Object coins) {
    return 'Ngày mai · ngày $day · +$coins¢';
  }

  @override
  String goNextBonusReady(Object coins) {
    return 'Thưởng hôm nay đang chờ ở Sảnh · +$coins¢';
  }

  @override
  String get goRemindTitle => 'Mai nhắc tôi nhé';

  @override
  String goRemindBody(Object score) {
    return 'Một lời nhắc để phá mốc $score. Vậy thôi.';
  }

  @override
  String get goRemindSet => 'Đã đặt lời nhắc cho ngày mai';

  @override
  String get settingsSectionMoreGames => 'TRÒ CHƠI KHÁC';

  @override
  String get moreGamesTitle => 'GAME KHÁC';

  @override
  String get moreGamesSubtitle =>
      'Những trò chơi khác từ tác giả Snake Classic.';

  @override
  String get moreGamesMenuSub => 'giải đố, chạy, bắn súng';

  @override
  String get moreGamesSpaceShooter =>
      'Bắn súng không gian pixel hoài cổ, như trên điện thoại ngày xưa';

  @override
  String get moreGamesSpaceShooterMore =>
      'Màn hình xanh, pixel to và một con trùm ở cuối mỗi màn. Điều khiển bằng bàn phím số, cần gạt hoặc chỉ bằng ngón tay.';

  @override
  String get moreGamesOurPick => 'LỰA CHỌN CỦA CHÚNG TÔI';

  @override
  String get moreGamesGet => 'TẢI MIỄN PHÍ';

  @override
  String get moreGamesOffline => 'Chơi được offline';

  @override
  String moreGamesLevels(int count) {
    return '$count màn';
  }

  @override
  String moreGamesModes(int count) {
    return '$count chế độ';
  }

  @override
  String get moreGamesDaily => 'Thử thách mới mỗi ngày';

  @override
  String get moreGamesNoTimers => 'Không giới hạn thời gian';

  @override
  String get moreGamesSolvable => 'Luôn có lời giải';

  @override
  String get moreGamesWorldRanks => 'Bảng xếp hạng thế giới';

  @override
  String get moreGamesSunstone =>
      'Chạy trong đền cổ: vuốt, nhảy và bỏ xa lũ báo đốm';

  @override
  String get moreGamesPourfect =>
      'Xếp bóng theo màu thư giãn, chơi được offline';

  @override
  String get moreGamesScrewOut => 'Giải đố nhẹ nhàng: vặn ốc, gỡ từng tấm';

  @override
  String get moreGamesGridwell =>
      'Câu đố logic nonogram: hé lộ bức tranh pixel';

  @override
  String get moreGamesJadewell =>
      'Mạt chược một người: ghép quân, dọn sạch bàn';

  @override
  String get moreGamesFeatherwell =>
      'Xếp chim ấm áp: mỗi đàn góp thêm vào bài hát';

  @override
  String get updatePlayOfferBody =>
      'Đã có phiên bản mới của Snake Classic. Cập nhật mất khoảng một phút, và trò chơi sẽ tự khởi động lại khi xong.';

  @override
  String get updateActionUpdateNow => 'Cập nhật ngay';

  @override
  String get ctrlButtonSize => 'Cỡ nút';

  @override
  String get ctrlSizeSmall => 'Nhỏ';

  @override
  String get ctrlSizeNormal => 'Vừa';

  @override
  String get ctrlSizeLarge => 'Lớn';

  @override
  String get ctrlSizeExtraLarge => 'Rất lớn';

  @override
  String get ctrlSwipeSensitivity => 'Độ nhạy vuốt';

  @override
  String get ctrlSensitivityLow => 'Thấp';

  @override
  String get ctrlSensitivityNormal => 'Vừa';

  @override
  String get ctrlSensitivityHigh => 'Cao';

  @override
  String get ctrlIntroTitle => 'Chọn cách điều khiển';

  @override
  String get ctrlIntroBody =>
      'Vuốt, D-Pad, Nút rẽ hay Cần gạt: cứ lái theo cách bạn thấy thoải mái nhất. Đổi lại lúc nào cũng được.';

  @override
  String get ctrlIntroTune =>
      'Phóng to nút, dời D-Pad hoặc chỉnh độ dài cú vuốt trong Cài đặt → Điều khiển, hay ở menu tạm dừng.';

  @override
  String get ctrlIntroPlay => 'Chơi';

  @override
  String get abTitle => 'Thông tin';

  @override
  String get abSubtitle => 'Trò chơi, và người làm ra nó.';

  @override
  String get abTheGame => 'Trò chơi';

  @override
  String get abGameStory =>
      'Snake Classic là chú rắn đã cùng bạn lớn lên, làm mới cho hôm nay. Chạm một cái là chơi: 8 chế độ, 11 thế giới rực rỡ, thử thách mới mỗi ngày và những trận So tài 1v1 trực tiếp. Không rườm rà, không vội vã. Chỉ có bạn, chú rắn và quả táo tiếp theo.';

  @override
  String get abInside => 'Có gì bên trong';

  @override
  String get abYourStory => 'Hành trình của bạn';

  @override
  String get abNoGamesYet =>
      'Hành trình bắt đầu từ ván đầu tiên. Chơi đi, quả táo đang chờ.';

  @override
  String get abStatGames => 'Số ván';

  @override
  String get abStatBest => 'Kỷ lục';

  @override
  String get abStatFood => 'Số táo đã ăn';

  @override
  String get abStatTime => 'Thời gian chơi';

  @override
  String abPlayingSince(String date) {
    return 'Chơi từ $date';
  }

  @override
  String get abMadeBy => 'Tác giả';

  @override
  String get abDevRole => 'Nhà phát triển độc lập';

  @override
  String get abDevNote =>
      'Chào bạn, mình là Pranta. Mình tự tay làm Snake Classic, và mỗi bản cập nhật đều bắt đầu từ những gì người chơi góp ý. Nếu thấy có gì chưa ổn hoặc có ý tưởng, hãy kể cho mình nhé.';

  @override
  String get abWebsite => 'Website';

  @override
  String get abFeedback => 'Gửi góp ý';

  @override
  String get abFeedbackSub => 'Ý tưởng, lỗi, gì cũng được';

  @override
  String get abThanks => 'Cảm ơn';

  @override
  String get abThanksBody =>
      'Gửi mọi người đã chơi, đánh giá và viết thư: cảm ơn các bạn. Nhờ các bạn mà chú rắn cứ lớn mãi.';

  @override
  String get crChipHowToPlay => 'Cách chơi';

  @override
  String get tuTitle => 'Đã mở chủ đề mới';

  @override
  String tuBody(String theme) {
    return '$theme là của bạn trong 24 giờ tới. Thử ngay, hoặc chọn sau trong Cài đặt hay Cửa hàng.';
  }

  @override
  String get tuTry => 'Thử ngay';

  @override
  String get tuLater => 'Để sau';

  @override
  String get storeProOneTime =>
      'Muốn trả một lần thôi? Gỡ quảng cáo là gói mua một lần.';

  @override
  String get storeProDownloads => 'Hơn 50.000 lượt tải. Cảm ơn bạn!';

  @override
  String storeProRating(String rating) {
    return '$rating ★ trên Google Play';
  }

  @override
  String lbPopShorter(int count) {
    return 'NGẮN ĐI $count';
  }

  @override
  String get hintBonus => 'Mồi thưởng: 25 điểm';

  @override
  String get hintSpecial => 'Mồi sao: 50 điểm';

  @override
  String get hintGolden => 'Táo vàng: 100 điểm!';

  @override
  String get hintBerry => 'Quả xanh: bạn ngắn đi 3';

  @override
  String get hintSpeed => 'Tăng tốc: nhanh hơn, gấp đôi điểm';

  @override
  String get hintShield => 'Bất tử: đi xuyên tường và chính mình';

  @override
  String get hintScore => 'Gấp đôi điểm mỗi miếng ăn';

  @override
  String get hintSlow => 'Làm chậm: thong thả mà lái';

  @override
  String get hintMagnet => 'Hút mồi: mồi ở gần tự bay đến';

  @override
  String get hintRewind => 'Tua lại: cú va chạm tới được hủy';

  @override
  String lbLevelGift(String level) {
    return 'CẤP $level · TẶNG BỔ TRỢ';
  }

  @override
  String lbPowerSpeedDouble(String secs) {
    return 'TĂNG TỐC · 2× · ${secs}s';
  }

  @override
  String get goTipTap => 'Mẹo: chạm vào bàn chơi ở phía bạn muốn rẽ.';

  @override
  String get goTipWall => 'Mẹo: rẽ trước tường vài ô.';

  @override
  String get goTipTail => 'Mẹo: chừa khoảng trống giữa đầu và đuôi.';

  @override
  String goTryMode(String mode) {
    return 'THỬ $mode';
  }

  @override
  String get pfTitle => 'Có gì chưa ổn?';

  @override
  String get pfRowSubtitle => 'Gửi thẳng đến nhà phát triển';

  @override
  String get pfControls => 'Điều khiển';

  @override
  String get pfAds => 'Quảng cáo';

  @override
  String get pfPerformance => 'Giật, lag hoặc lỗi';

  @override
  String get pfOther => 'Chuyện khác';

  @override
  String get pfMessage => 'Đã xảy ra chuyện gì?';

  @override
  String get pfMessageOptional => 'Chuyện gì xảy ra? (tùy chọn)';

  @override
  String get pfSentWith =>
      'Gửi kèm phiên bản trò chơi, mẫu điện thoại và cài đặt điều khiển của bạn.';

  @override
  String get pfFailed => 'Không lưu được. Hãy thử lại nhé.';

  @override
  String get ccQuestion => 'Bạn thấy điều khiển thế nào?';

  @override
  String get ccGood => 'Tốt';

  @override
  String get ccNotGreat => 'Chưa ổn';

  @override
  String get ccPickTitle => 'Tìm kiểu hợp hơn';

  @override
  String get ccPickBody => 'Chạm một kiểu để đổi. Được lưu ngay lập tức.';

  @override
  String get ccPickDone => 'Xong';

  @override
  String get raceTitle => 'Đua với kỷ lục';

  @override
  String get raceLine =>
      'Đuổi theo chú rắn trong suốt từ ván hay nhất của bạn. Cùng mồi, không bổ trợ.';

  @override
  String get raceSetPace => 'LẬP MỐC ĐẦU';

  @override
  String raceAhead(String gap) {
    return 'HƠN $gap';
  }

  @override
  String raceBehind(String gap) {
    return 'KÉM $gap';
  }

  @override
  String get raceEven => 'NGANG NGỬA';

  @override
  String get raceAgain => 'Đua lại';

  @override
  String get raceCourse => 'Sân đua';

  @override
  String get raceRival => 'Đua với';

  @override
  String get raceRivalBest => 'Kỷ lục của bạn';

  @override
  String get raceRivalLast => 'Lần đua trước';

  @override
  String get raceNoRun => 'chưa đua';

  @override
  String get raceNewFood => 'Đổi thứ tự mồi cho sân đua này';

  @override
  String get raceNewFoodConfirm =>
      'Kỷ lục của bạn ở sân này sẽ bị xóa. Chạm lần nữa để đổi.';

  @override
  String get raceStart => 'Đua';

  @override
  String get raceTookLead => 'BẠN ĐÃ VƯỢT LÊN';

  @override
  String get raceRivalDone => 'VÁN CŨ CỦA BẠN DỪNG Ở ĐÂY';

  @override
  String get raceNewBest => 'KỶ LỤC MỚI! TIẾP ĐI';

  @override
  String raceWonBy(String n) {
    return 'BẠN THẮNG: HƠN $n';
  }

  @override
  String raceLostBy(String n) {
    return 'BẠN THUA: KÉM $n';
  }

  @override
  String get raceTied => 'HÒA';

  @override
  String raceStreak(String n) {
    return 'CHUỖI THẮNG: $n';
  }

  @override
  String get raceYou => 'Bạn';

  @override
  String get shareAppTitle => 'Chia sẻ Snake Classic';

  @override
  String get shareAppSub => 'Gửi trò chơi cho bạn bè';

  @override
  String get shareAppText =>
      'Mình đang chơi Snake Classic. Vào phá kỷ lục của mình đi!';

  @override
  String get shareScoreLabel => 'Chia sẻ điểm của tôi';

  @override
  String shareScoreText(String score) {
    return 'Mình được $score điểm trong Snake Classic. Bạn vượt được không?';
  }

  @override
  String get shareRoomLabel => 'Chia sẻ mã phòng';

  @override
  String shareRoomText(String code) {
    return 'Đấu với mình trong Snake Classic nhé! Mã phòng: $code';
  }

  @override
  String get updCheckTitle => 'Kiểm tra cập nhật';

  @override
  String updCheckVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get updCheckChecking => 'Đang kiểm tra…';

  @override
  String get updCheckUpToDate => 'Bạn đang dùng bản mới nhất';

  @override
  String get updCheckFailed => 'Không kiểm tra được. Hãy thử lại sau.';

  @override
  String get notifBlockedTitle => 'Thông báo đang tắt';

  @override
  String get notifBlockedSub => 'Điện thoại đang chặn. Chạm để bật.';

  @override
  String get updateFailedTitle => 'Cập nhật chưa hoàn tất';

  @override
  String get updateFailedBody =>
      'Tiến trình của bạn vẫn an toàn và bạn có thể chơi tiếp. Hãy thử lại hoặc cập nhật từ Google Play.';

  @override
  String get updateOpenPlay => 'Mở Google Play';

  @override
  String get continueRunTitle => 'Tiếp tục ván chơi?';

  @override
  String continueRunBody(String score, String level) {
    return 'Điểm $score, cấp $level. Rắn của bạn vẫn ở đúng chỗ cũ.';
  }

  @override
  String get continueRunNew => 'VÁN MỚI';

  @override
  String get mazesTitle => 'Mê cung';

  @override
  String get mazesHow =>
      '20 mê cung, mỗi mê cung 3 mạng. Giữ đủ 3 mạng để được 3 sao.';

  @override
  String mazeName(String n) {
    return 'MÊ CUNG $n';
  }

  @override
  String mazeGoal(String n) {
    return 'ĂN $n MIẾNG ĐỂ QUA';
  }

  @override
  String get mazeCleared => 'ĐÃ QUA MÊ CUNG';

  @override
  String get mazeNext => 'TIẾP';

  @override
  String get mazeAll => 'TẤT CẢ MÊ CUNG';

  @override
  String mazeStars(String n) {
    return '$n trên 3 sao';
  }

  @override
  String get mazeLocked => 'Hãy qua mê cung trước đó đã';

  @override
  String get stepTitle => 'Chế độ từng bước';

  @override
  String get stepHow =>
      'Rắn chỉ di chuyển khi bạn di chuyển. Đến chỗ quả táo trước khi hết lượt.';

  @override
  String get stepStart => 'MỘT LẦN VUỐT HOẶC CHẠM = MỘT BƯỚC';

  @override
  String stepMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n BƯỚC',
    );
    return '$_temp0';
  }

  @override
  String get stepOutTitle => 'HẾT BƯỚC';

  @override
  String get stepOutLine => 'Hết bước rồi. Quả táo vẫn chờ.';

  @override
  String get stepBoxedTitle => 'MẮC KẸT';

  @override
  String get stepBoxedLine => 'Bốn bề là rắn. Toàn là của bạn.';

  @override
  String get goalsTitle => 'MỤC TIÊU ĐẦU TIÊN';

  @override
  String goalEat(int n) {
    return 'Ăn $n quả táo';
  }

  @override
  String goalScore(int n) {
    return 'Đạt $n điểm trong một ván';
  }

  @override
  String get goalPowerUp => 'Nhặt một vật phẩm hỗ trợ';

  @override
  String goalPlay(int n) {
    return 'Chơi $n ván';
  }

  @override
  String goalsLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Còn $n mục tiêu',
      one: 'Mục tiêu cuối',
    );
    return '$_temp0';
  }

  @override
  String goalDoneNext(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Xong mục tiêu! Còn $n nữa',
      one: 'Xong mục tiêu! Còn một nữa',
    );
    return '$_temp0';
  }

  @override
  String get goalsReward => 'Hoàn thành 6 mục tiêu đầu tiên để nhận Rắn Mầm';

  @override
  String get goalsAllDone => 'Đã xong mọi mục tiêu đầu tiên';

  @override
  String get goalsEarned => 'Rắn Mầm là của bạn';

  @override
  String get skinSprout => 'Rắn Mầm';

  @override
  String get skinSproutDesc => 'Chú rắn xanh non với hai chiếc lá trên đầu';

  @override
  String get streakForgiven => 'Lỡ một ngày vẫn được bỏ qua';

  @override
  String goBestThenMode(String mode) {
    return 'Kỷ lục mới! Giờ hãy thử $mode';
  }

  @override
  String get practiceTitle => 'THỬ LẠI KHOẢNH KHẮC ĐÓ';

  @override
  String get practiceHow => 'Luyện tập. Ở đây không tính gì cả.';

  @override
  String get practiceMadeIt => 'BẠN LÀM ĐƯỢC RỒI';

  @override
  String get practiceAgain => 'THỬ LẠI';

  @override
  String get practiceBack => 'QUAY LẠI';

  @override
  String get dailyBoardTitle => 'Bàn chơi mỗi ngày';

  @override
  String get dailyBoardHow =>
      'Cùng một bàn và cùng thức ăn cho mọi người. Ván hay nhất của bạn được tính.';

  @override
  String get dailyBoardToday => 'Hôm nay';

  @override
  String dailyBoardPlayers(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n người chơi',
    );
    return '$_temp0';
  }

  @override
  String dailyBoardBest(String n) {
    return 'TỐT NHẤT HÔM NAY: $n';
  }

  @override
  String dailyBoardPlace(String rank, String total) {
    return 'Hạng $rank trên $total';
  }

  @override
  String get dailyBoardSee => 'Xem bảng xếp hạng';

  @override
  String get dailyBoardNotPlayed => 'Bạn chưa có ván nào ở đây';

  @override
  String get dailyBoardWaiting => 'Ván hay nhất của bạn chưa được gửi';

  @override
  String get dailyBoardEmpty => 'Chưa ai chơi bàn này';
}
