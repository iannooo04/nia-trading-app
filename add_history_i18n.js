const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');

const historyStrings = {
  en: {
    header_title: 'Trade History',
    header_desc: 'View execution and liquidation records filtered by your bot.',
    closed: 'Closed',
    total_records: 'Total {count}',
    status: 'Status',
    exchange_symbol: 'Exchange/Symbol',
    direction: 'Direction',
    leverage: 'Leverage',
    entry_price: 'Entry Price',
    entry_amount: 'Entry Amount',
    pnl: 'Realized PnL (USDT)',
    roi: 'ROI',
    entry_time: 'Entry Time',
    close_time: 'Close Time',
    all_exchanges: 'All Exchanges',
    all_markets: 'All Markets',
    all_symbols: 'All Symbols',
    exchange: 'Exchange',
    market: 'Market',
    symbol: 'Symbol',
    search: 'Search'
  },
  ko: {
    header_title: '거래 히스토리',
    header_desc: '나의 봇 기준으로 필터링된 체결 및 청산 기록을 확인하세요.',
    closed: '종료됨',
    total_records: '총 {count} 건',
    status: '상태',
    exchange_symbol: '거래소/심볼',
    direction: '방향',
    leverage: '레버리지',
    entry_price: '진입가',
    entry_amount: '진입금액',
    pnl: '실현손익 (USDT)',
    roi: '수익률 (ROI)',
    entry_time: '진입일시',
    close_time: '청산일시',
    all_exchanges: '전체 거래소',
    all_markets: '전체 마켓',
    all_symbols: '전체 심볼',
    exchange: '거래소',
    market: '마켓',
    symbol: '심볼',
    search: '조회'
  },
  ja: {
    header_title: '取引履歴',
    header_desc: 'ボット基準でフィルタリングされた約定および決済履歴を確認します。',
    closed: '終了',
    total_records: '計 {count} 件',
    status: '状態',
    exchange_symbol: '取引所/シンボル',
    direction: '方向',
    leverage: 'レバレッジ',
    entry_price: '参入価格',
    entry_amount: '参入金額',
    pnl: '実現損益 (USDT)',
    roi: '収益率 (ROI)',
    entry_time: '参入日時',
    close_time: '決済日時',
    all_exchanges: '全取引所',
    all_markets: '全市場',
    all_symbols: '全シンボル',
    exchange: '取引所',
    market: '市場',
    symbol: 'シンボル',
    search: '照会'
  },
  zh: {
    header_title: '交易历史',
    header_desc: '查看按您的机器人过滤的成交和清算记录。',
    closed: '已结束',
    total_records: '共 {count} 条',
    status: '状态',
    exchange_symbol: '交易所/交易对',
    direction: '方向',
    leverage: '杠杆',
    entry_price: '进场价格',
    entry_amount: '进场金额',
    pnl: '已实现盈亏 (USDT)',
    roi: '收益率 (ROI)',
    entry_time: '进场时间',
    close_time: '平仓时间',
    all_exchanges: '所有交易所',
    all_markets: '所有市场',
    all_symbols: '所有交易对',
    exchange: '交易所',
    market: '市场',
    symbol: '交易对',
    search: '查询'
  },
  vi: {
    header_title: 'Lịch sử Giao dịch',
    header_desc: 'Xem hồ sơ khớp lệnh và thanh lý được lọc bởi bot của bạn.',
    closed: 'Đã đóng',
    total_records: 'Tổng {count}',
    status: 'Trạng thái',
    exchange_symbol: 'Sàn/Cặp',
    direction: 'Hướng',
    leverage: 'Đòn bẩy',
    entry_price: 'Giá vào',
    entry_amount: 'Số lượng mua',
    pnl: 'Lợi nhuận thực tế (USDT)',
    roi: 'Tỷ suất (ROI)',
    entry_time: 'Thời gian vào',
    close_time: 'Thời gian đóng',
    all_exchanges: 'Tất cả Sàn',
    all_markets: 'Tất cả Thị trường',
    all_symbols: 'Tất cả Cặp',
    exchange: 'Sàn',
    market: 'Thị trường',
    symbol: 'Cặp',
    search: 'Tra cứu'
  }
};

Object.keys(historyStrings).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    
    if(!data['history']) data['history'] = {};
    Object.assign(data['history'], historyStrings[lang]);
    
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Updated ${lang}.json history translations`);
  }
});
