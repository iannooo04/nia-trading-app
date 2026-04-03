const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');

const manualStrings = {
  en: {
    no_active_positions: 'No active positions.',
    waiting: 'Waiting...',
    cross_margin: 'Cross',
    isolated_margin: 'Isolated',
    primary_exchange: '[A] Primary Exchange',
    select_account: 'Select Account',
    secondary_exchange: '[B] Secondary Exchange',
    start_session: 'Start Manual Session',
    select_symbol: '⑤ Select Symbol',
    select_symbol_hint: 'Select a symbol',
    investment_size: 'Investment Size',
    margin_mode: 'Margin Mode',
    select_mode_hint: 'Select mode',
    leverage: 'Leverage',
    close_all_positions: 'Close All Positions'
  },
  ko: {
    no_active_positions: '진행 중인 포지션이 없습니다.',
    waiting: '대기 중...',
    cross_margin: 'Cross (교차)',
    isolated_margin: 'Isolated (격리)',
    primary_exchange: '[A] 기준 거래소 (Primary)',
    select_account: '계정을 선택하세요',
    secondary_exchange: '[B] 반대 거래소 (Secondary)',
    start_session: '수동 매매 세션 시작 (Start)',
    select_symbol: '⑤ 종목 선택 (Symbol)',
    select_symbol_hint: '종목을 선택하세요',
    investment_size: '투자 금액 (Size)',
    margin_mode: '마진 모드 (Margin Mode)',
    select_mode_hint: '모드를 선택하세요',
    leverage: '레버리지',
    close_all_positions: '전체 포지션 청산'
  },
  ja: {
    no_active_positions: '進行中のポジションはありません。',
    waiting: '待機中...',
    cross_margin: 'クロスマージン',
    isolated_margin: '分離マージン',
    primary_exchange: '[A] 基準取引所 (Primary)',
    select_account: 'アカウントを選択',
    secondary_exchange: '[B] 反対取引所 (Secondary)',
    start_session: '手動取引セッション開始 (Start)',
    select_symbol: '⑤ 銘柄選択 (Symbol)',
    select_symbol_hint: '銘柄を選択してください',
    investment_size: '投資額 (Size)',
    margin_mode: 'マージンモード (Margin Mode)',
    select_mode_hint: 'モードを選択してください',
    leverage: 'レバレッジ',
    close_all_positions: '全ポジションを決済'
  },
  zh: {
    no_active_positions: '没有进行中的仓位。',
    waiting: '等待中...',
    cross_margin: '全仓 (Cross)',
    isolated_margin: '逐仓 (Isolated)',
    primary_exchange: '[A] 基准交易所 (Primary)',
    select_account: '请选择账户',
    secondary_exchange: '[B] 对方交易所 (Secondary)',
    start_session: '开始手动交易会话 (Start)',
    select_symbol: '⑤ 选择交易对 (Symbol)',
    select_symbol_hint: '请选择交易对',
    investment_size: '投资金额 (Size)',
    margin_mode: '保证金模式 (Margin Mode)',
    select_mode_hint: '请选择模式',
    leverage: '杠杆 (Leverage)',
    close_all_positions: '平仓所有仓位'
  },
  vi: {
    no_active_positions: 'Không có vị thế đang mở.',
    waiting: 'Đang chờ...',
    cross_margin: 'Ký quỹ chéo (Cross)',
    isolated_margin: 'Ký quỹ cô lập (Isolated)',
    primary_exchange: '[A] Sàn chính (Primary)',
    select_account: 'Chọn tài khoản',
    secondary_exchange: '[B] Sàn đối ứng (Secondary)',
    start_session: 'Bắt đầu phiên thủ công (Start)',
    select_symbol: '⑤ Chọn cặp giao dịch (Symbol)',
    select_symbol_hint: 'Chọn cặp giao dịch',
    investment_size: 'Quy mô đầu tư (Size)',
    margin_mode: 'Chế độ ký quỹ (Margin Mode)',
    select_mode_hint: 'Chọn chế độ',
    leverage: 'Đòn bẩy (Leverage)',
    close_all_positions: 'Đóng tất cả vị thế'
  }
};

Object.keys(manualStrings).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    
    if(!data['manual']) data['manual'] = {};
    Object.assign(data['manual'], manualStrings[lang]);
    
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Updated ${lang}.json manual translations`);
  }
});
