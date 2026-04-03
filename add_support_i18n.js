const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');

const supportStrings = {
  en: {
    cat_install_error: 'Installation/Error',
    cat_account_login: 'Account/Login',
    cat_trade_strategy: 'Trade/Strategy',
    cat_asset_finance: 'Assets/Finance',
    cat_data_security: 'Data/Security',
    
    q_apply_model: 'How do I apply the Quanty AI model?',
    a_apply_model: 'Select your preferred AI strategy (trend/contrarian) on the dashboard and click \'Apply\' to reflect immediately.',
    q_data_loading: 'Analysis data is not loading.',
    a_data_loading: 'Please clear your browser cache or perform a hard refresh (Ctrl+F5).',
    q_mobile_app: 'Is there a mobile app?',
    a_mobile_app: 'Search for \'Quanty\' in Google Play Store and Apple App Store to download the official mobile app. It supports the same signal alerts and trading environment as PC.',
    q_notification: 'Where do I configure notifications?',
    a_notification: 'You can turn trade execution and major market alerts on and off in the Settings > Notifications menu.',
    
    q_unlock_account: 'I want to unlock my account.',
    a_unlock_account: 'For your security, your account will be locked after 5 failed login attempts. Contact customer support to verify your identity and unlock it.',
    q_2fa: 'I want to set up Two-Factor Authentication (2FA).',
    a_2fa: 'Register Google OTP in the Security Settings menu to protect your account safely.',
    
    q_no_trade: 'The AI is not trading.',
    a_no_trade: 'Quanty AI only trades when a clear entry signal occurs. Wait times may be long depending on market conditions.',
    q_backtest_trust: 'Can I trust the backtesting results?',
    a_backtest_trust: 'These results are conservative estimates based on 5 years of tick data, including slippage.',
    q_leverage: 'Can I adjust the leverage?',
    a_leverage: 'Yes, you can manually set the maximum leverage multiplier on the Strategy Settings page.',
    q_stop_loss: 'Is there a Stop-loss feature?',
    a_stop_loss: 'Yes, Quanty AI includes a stop-loss logic according to its strategy, and user forced liquidation is also possible.',
    
    q_increase_fund: 'I want to increase my investment fund.',
    a_increase_fund: 'If you make an additional deposit to your exchange account, adjust the ratio based on the newly increased seed money before the next entry.',
    q_withdraw: 'Can I withdraw profits anytime?',
    a_withdraw: 'Yes, you can withdraw funds from the exchange anytime when the bot does not hold a position.',
    q_other_coin: 'Are other coins supported besides USDT?',
    a_other_coin: 'Currently, Quanty operates exclusively on the USDT futures market.',
    
    q_privacy: 'What is the privacy policy?',
    a_privacy: 'You can check the details via the \'Privacy Policy\' link on the footer of the homepage.',
    
    help_center: 'Quanty Help Center',
    help_center_desc: 'Ask anything about Quanty, your data-driven AI investment partner.',
    search_hint: 'Search for questions (e.g. install, fees)',
    need_more_help: 'Need further assistance?',
    contact_us_desc: 'If FAQs didn\'t help, please contact customer support.\\nWe will answer you quickly and kindly.',
    operating_hours: 'Operating Hours: Weekdays 09:00 ~ 18:00 (Closed on weekends and holidays)'
  },
  ko: {
    cat_install_error: '프로그램 설치/오류',
    cat_account_login: '계정/로그인',
    cat_trade_strategy: '매매/전략 설정',
    cat_asset_finance: '입출금/자산',
    cat_data_security: '데이터/보안',
    
    q_apply_model: 'Quanty AI 모델은 어떻게 적용하나요?',
    a_apply_model: '대시보드에서 원하시는 AI 전략(추세/역추세)을 선택하고 \'적용하기\'를 누르면 즉시 반영됩니다.',
    q_data_loading: '분석 데이터가 로딩되지 않습니다.',
    a_data_loading: '브라우저의 캐시를 삭제하거나 강력 새로고침(Ctrl+F5)을 시도해주세요.',
    q_mobile_app: '모바일 앱이 있나요?',
    a_mobile_app: 'Google Play Store 및 Apple App Store에서 \'Quanty\'를 검색하여 공식 모바일 앱을 다운로드하실 수 있습니다. 모바일에서도 PC와 동일한 시그널 알림 및 매매 환경을 지원합니다.',
    q_notification: '알림 설정은 어디서 하나요?',
    a_notification: '설정 > 알림 메뉴에서 매매 체결 및 주요 시황 알림을 켜고 끄실 수 있습니다.',
    
    q_unlock_account: '계정 잠금을 해제하고 싶습니다.',
    a_unlock_account: '보안을 위해 5회 이상 로그인 실패 시 잠깁니다. 고객센터로 문의주시면 본인 확인 후 해제해 드립니다.',
    q_2fa: '이중 인증(2FA)을 설정하고 싶어요.',
    a_2fa: '보안 설정 메뉴에서 Google OTP를 등록하여 계정을 안전하게 보호할 수 있습니다.',
    
    q_no_trade: 'AI가 매매를 안 해요.',
    a_no_trade: 'Quanty AI는 확실한 진입 시그널이 발생할 때만 매매합니다. 시장 상황에 따라 대기 시간이 길어질 수 있습니다.',
    q_backtest_trust: '백테스팅 결과를 신뢰할 수 있나요?',
    a_backtest_trust: '과거 5년치 틱 데이터를 기반으로 슬리피지를 포함하여 보수적으로 산출된 결과입니다.',
    q_leverage: '레버리지 조절이 가능한가요?',
    a_leverage: '네, 전략 설정 페이지에서 최대 레버리지 배수를 직접 지정하실 수 있습니다.',
    q_stop_loss: '손절매(Stop-loss) 기능이 있나요?',
    a_stop_loss: '네, Quanty AI는 기본적으로 전략에 따른 손절 로직이 포함되어 있으며, 사용자 강제 청산도 가능합니다.',
    
    q_increase_fund: '투자금을 증액하고 싶습니다.',
    a_increase_fund: '거래소 계정에 추가 입금하시면 다음 진입 시점부터 자동으로 늘어난 시드머니에 맞춰 비중을 조절 하시면됩니다.',
    q_withdraw: '수익금 인출은 언제든 가능한가요?',
    a_withdraw: '네, 봇이 포지션을 잡고 있지 않을 때 언제든지 거래소에서 출금하실 수 있습니다.',
    q_other_coin: 'USDT 외에 다른 코인으로도 가능한가요?',
    a_other_coin: '현재 Quanty는 USDT 선물 마켓을 기준으로 작동합니다.',
    
    q_privacy: '개인정보 처리방침이 궁금합니다.',
    a_privacy: '홈페이지 하단 푸터의 \'개인정보 처리방침\' 링크에서 자세한 내용을 확인하실 수 있습니다.',
    
    help_center: 'Quanty 헬프 센터',
    help_center_desc: '데이터 기반 AI 투자, Quanty에 대해 무엇이든 물어보세요.',
    search_hint: '궁금한 내용을 검색해보세요 (예: 설치, 수수료)',
    need_more_help: '추가 문의가 필요하신가요?',
    contact_us_desc: '자주 묻는 질문으로 해결되지 않는다면 고객센터로 문의해주세요.\\n신속하고 친절하게 답변해 드리겠습니다.',
    operating_hours: '운영시간: 평일 09:00 ~ 18:00 (주말/공휴일 휴무)'
  },
  ja: {
    cat_install_error: 'インストール/エラー',
    cat_account_login: 'アカウント/ログイン',
    cat_trade_strategy: '取引/戦略設定',
    cat_asset_finance: '入出金/資産',
    cat_data_security: 'データ/セキュリティ',
    
    q_apply_model: 'Quanty AI モデルはどのように適用しますか？',
    a_apply_model: 'ダッシュボードで希望するAI戦略(トレンド/逆張り)を選択し、「適用」をクリックすると即時反映されます。',
    q_data_loading: '分析データが読み込まれません。',
    a_data_loading: 'ブラウザのキャッシュをクリアするか、スーパーリロード(Ctrl+F5)をお試しください。',
    q_mobile_app: 'モバイルアプリはありますか？',
    a_mobile_app: 'Google Play StoreおよびApple App Storeで「Quanty」を検索して公式アプリをダウンロードできます。PCと同様の環境をサポートします。',
    q_notification: '通知の設定はどこで行いますか？',
    a_notification: '設定 > 通知メニューから取引の約定や主要市場アラートのオン/オフを切り替えられます。',
    
    q_unlock_account: 'アカウントのロックを解除したいです。',
    a_unlock_account: 'セキュリティのため5回以上ログインに失敗するとロックされます。カスタマーサポートにお問い合わせください。',
    q_2fa: '二段階認証(2FA)を設定したいです。',
    a_2fa: 'セキュリティ設定メニューからGoogle OTPを登録し、アカウントを安全に保護できます。',
    
    q_no_trade: 'AIが取引しません。',
    a_no_trade: 'Quanty AIは確実な参入シグナルが発生した時のみ取引します。市場状況により待機が長くなる場合があります。',
    q_backtest_trust: 'バックテストの結果は信頼できますか？',
    a_backtest_trust: '過去5年間のティックデータに基づき、スリッページを含めて保守的に算出された結果です。',
    q_leverage: 'レバレッジの調整は可能ですか？',
    a_leverage: 'はい、戦略設定ページで最大レバレッジ倍率を直接指定できます。',
    q_stop_loss: 'ストップロス機能はありますか？',
    a_stop_loss: 'はい、戦略に基づいたストップロスロジックが含まれており、強制決済も可能です。',
    
    q_increase_fund: '投資金を増額したいです。',
    a_increase_fund: '取引所アカウントに追加入金した場合、次の参入時から自動的に増加した資金に合わせて比率を調整してください。',
    q_withdraw: '利益の引き出しはいつでも可能ですか？',
    a_withdraw: 'はい、ボットがポジションを持っていない時、いつでも取引所から出金可能です。',
    q_other_coin: 'USDT以外のコインも可能ですか？',
    a_other_coin: '現在、QuantyはUSDT先物市場を基準に動作します。',
    
    q_privacy: 'プライバシーポリシーについて知りたいです。',
    a_privacy: 'ホームページ下部の「プライバシーポリシー」リンクから詳細を確認できます。',
    
    help_center: 'Quanty ヘルプセンター',
    help_center_desc: 'データ主導のAI投資、Quantyについて何でもお尋ねください。',
    search_hint: '質問を検索 (例: インストール, 手数料)',
    need_more_help: '追加のサポートが必要ですか？',
    contact_us_desc: 'FAQで解決しない場合はサポートにお問い合わせください。\\n迅速かつ丁寧にお答えします。',
    operating_hours: '営業時間：平日 09:00 ~ 18:00 (土日祝休業)'
  },
  zh: {
    cat_install_error: '安装/错误',
    cat_account_login: '账户/登录',
    cat_trade_strategy: '交易/策略设置',
    cat_asset_finance: '资产/财务',
    cat_data_security: '数据/安全',
    
    q_apply_model: '如何应用 Quanty AI 模型？',
    a_apply_model: '在仪表板中选择您想要的 AI 策略（趋势/逆势），然后点击“应用”即可立即生效。',
    q_data_loading: '分析数据无法加载。',
    a_data_loading: '请清除浏览器缓存或尝试强制刷新（Ctrl+F5）。',
    q_mobile_app: '有移动应用吗？',
    a_mobile_app: '在 Google Play 商店和苹果应用商店搜索 "Quanty" 即可下载官方应用程序。它提供与 PC 相同的通知和环境。',
    q_notification: '在哪里设置通知？',
    a_notification: '您可以在 设置 > 通知 菜单中打开或关闭交易执行和主要市场提醒。',
    
    q_unlock_account: '我想解锁我的账户。',
    a_unlock_account: '为了安全起见，连续5次登录失败将被锁定。请联系客服核实身份以解锁。',
    q_2fa: '我想设置双重认证 (2FA)。',
    a_2fa: '在安全设置菜单中注册 Google OTP，以安全保护您的账户。',
    
    q_no_trade: 'AI 不进行交易。',
    a_no_trade: 'Quanty AI 仅在出现明确的入场信号时才进行交易。视市场情况可能需要较长等待。',
    q_backtest_trust: '回测结果可信吗？',
    a_backtest_trust: '该结果基于过去5年的 Tick 数据，并包含滑点的保守估计。',
    q_leverage: '可以调整杠杆吗？',
    a_leverage: '是的，您可以在策略设置页面手动指定最大杠杆倍数。',
    q_stop_loss: '有止损功能吗？',
    a_stop_loss: '是的，Quanty AI 包含了策略规定的止损逻辑，您也可以手动平仓。',
    
    q_increase_fund: '我想增加投资资金。',
    a_increase_fund: '如果您向交易所账户存入额外资金，请在下一次建仓时根据增加的资金比例进行调整。',
    q_withdraw: '随时都可以提取利润吗？',
    a_withdraw: '是的，只要机器人没有持有仓位，您就可以随时从交易所提取资金。',
    q_other_coin: '除 USDT 外还可以使用其他代币吗？',
    a_other_coin: '目前，Quanty 仅基于 USDT 合约市场运作。',
    
    q_privacy: '我想了解隐私政策。',
    a_privacy: '您可以通过页面底部的“隐私政策”链接查看详情。',
    
    help_center: 'Quanty 帮助中心',
    help_center_desc: '关于数据驱动的人工智能投资项目 Quanty，您有任何问题都可以提问。',
    search_hint: '搜索问题（例如：安装、手续费）',
    need_more_help: '需要更多帮助吗？',
    contact_us_desc: '如果常见问题未能解决，请联系客服。\\n我们将快速且热情地为您解答。',
    operating_hours: '营业时间：平日 09:00 ~ 18:00（周末及节假日休息）'
  },
  vi: {
    cat_install_error: 'Cài đặt/Lỗi',
    cat_account_login: 'Tài khoản/Đăng nhập',
    cat_trade_strategy: 'Giao dịch/Chiến lược',
    cat_asset_finance: 'Tài sản/Tài chính',
    cat_data_security: 'Dữ liệu/Bảo mật',
    
    q_apply_model: 'Làm thế nào để áp dụng mô hình AI Quanty?',
    a_apply_model: 'Chọn chiến lược AI ưa thích (theo xu hướng/đảo ngược) trên bảng điều khiển và nhấp \'Áp dụng\' để có hiệu lực ngay lập tức.',
    q_data_loading: 'Dữ liệu phân tích không tải được.',
    a_data_loading: 'Vui lòng xóa bộ nhớ cache trình duyệt hoặc thử tải lại mạnh (Ctrl+F5).',
    q_mobile_app: 'Có ứng dụng di động không?',
    a_mobile_app: 'Tìm kiếm \'Quanty\' trên Google Play Store và Apple App Store để tải xuống ứng dụng chính thức. Nó hỗ trợ cùng thông báo tín hiệu và môi trường như PC.',
    q_notification: 'Thiết lập thông báo ở đâu?',
    a_notification: 'Bạn có thể bật/tắt thông báo khớp lệnh và cảnh báo thị trường chính từ menu Cài đặt > Thông báo.',
    
    q_unlock_account: 'Tôi muốn mở khóa tài khoản.',
    a_unlock_account: 'Để bảo vệ, tài khoản sẽ bị khóa sau 5 lần đăng nhập sai. Vui lòng liên hệ CSKH để xác minh và mở khóa.',
    q_2fa: 'Tôi muốn cài đặt xác thực 2 bước (2FA).',
    a_2fa: 'Đăng ký Google OTP trong menu Cài đặt Bảo mật để bảo vệ tài khoản an toàn.',
    
    q_no_trade: 'AI không giao dịch.',
    a_no_trade: 'Quanty AI chỉ giao dịch khi có tín hiệu vào lệnh rõ ràng. Tùy điều kiện thị trường mà thời gian chờ có thể lâu.',
    q_backtest_trust: 'Kết quả backtest có đáng tin cậy không?',
    a_backtest_trust: 'Kết quả này được tính toán thận trọng dựa trên dữ liệu tick 5 năm qua, bao gồm cả trượt giá.',
    q_leverage: 'Có thể điều chỉnh đòn bẩy không?',
    a_leverage: 'Có, bạn có thể thiết lập hệ số đòn bẩy tối đa trong trang Cài đặt Chiến lược.',
    q_stop_loss: 'Có tính năng cắt lỗ (Stop-loss) không?',
    a_stop_loss: 'Có, Quanty AI đã bao gồm logic cắt lỗ theo chiến lược, và người dùng cũng có thể thanh lý bắt buộc.',
    
    q_increase_fund: 'Tôi muốn tăng quỹ đầu tư.',
    a_increase_fund: 'Nếu bạn nạp thêm vào sàn, hãy điều chỉnh tỷ lệ vào lệnh cho phù hợp kể từ lượt vào lệnh tiếp theo.',
    q_withdraw: 'Có thể rút tiền bất cứ lúc nào?',
    a_withdraw: 'Vâng, bạn có thể rút bất cứ lúc nào khi bot không giữ vị thế.',
    q_other_coin: 'Hỗ trợ coin khác ngoài USDT không?',
    a_other_coin: 'Hiện tại Quanty chỉ hoạt động trên thị trường hợp đồng tương lai USDT.',
    
    q_privacy: 'Chính sách bảo mật là gì?',
    a_privacy: 'Bạn có thể kiểm tra chi tiết tại liên kết \'Chính sách bảo mật\' ở dưới cùng trang web.',
    
    help_center: 'Trung tâm trợ giúp Quanty',
    help_center_desc: 'Hỏi bất cứ điều gì về đầu tư AI định hướng dữ liệu Quanty.',
    search_hint: 'Tìm kiếm câu hỏi (vd: cài đặt, phí)',
    need_more_help: 'Bạn cần hỗ trợ thêm?',
    contact_us_desc: 'Nếu FAQ không giải quyết được, vui lòng liên hệ CSKH.\\nChúng tôi sẽ trả lời nhanh chóng và tận tình.',
    operating_hours: 'Giờ làm việc: Ngày thường 09:00 ~ 18:00 (Nghỉ cuối tuần/Lễ)'
  }
};

Object.keys(supportStrings).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    
    if(!data['support']) data['support'] = {};
    Object.assign(data['support'], supportStrings[lang]);
    
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Updated ${lang}.json support translations`);
  }
});
