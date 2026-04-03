const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');

const successStrings = {
  en: {
    cat_all: 'All Reports',
    cat_trend: 'Trend Following',
    cat_sentiment: 'Sentiment Analysis',
    cat_macro: 'Macro Indicators',
    title_trend: 'AI Trend Master V2',
    desc_trend: 'Precisely predicts and buys at the beginning of a bull market through 5 years of on-chain data learning.',
    metric_annual: 'Annual',
    title_sentiment: 'Fear/Greed Contrarian Strategy',
    desc_sentiment: 'A contrarian AI model that buys in installments when public sentiment reaches extreme fear.',
    metric_mdd: 'MDD Defense',
    title_macro: 'Global Macro Hedging',
    desc_macro: 'Automatically adjusts asset allocation in a bear market by analyzing macroeconomic indicators such as interest rates and exchange rates.',
    metric_risk: 'Risk Reduction',
    header_title: 'Quanty AI Analysis Report',
    header_desc: 'Market trends predicted by big data and machine learning,\nstrategies proven by data.',
    verified: 'Verified',
    core_report: 'Core Performance Report',
    view_details: 'View Detailed Report'
  },
  ko: {
    cat_all: '전체 리포트',
    cat_trend: '추세 추종',
    cat_sentiment: '심리 분석',
    cat_macro: '매크로 지표',
    title_trend: 'AI 트렌드 마스터 V2',
    desc_trend: '과거 5년치 온체인 데이터 학습을 통해 상승장의 초입을 정확히 예측하여 매수합니다.',
    metric_annual: '연간',
    title_sentiment: '공포/탐욕 역추세 전략',
    desc_sentiment: '대중의 심리가 극단적 공포에 달했을 때 분할 매수하는 역발상 AI 모델입니다.',
    metric_mdd: 'MDD 방어',
    title_macro: '글로벌 매크로 헷징',
    desc_macro: '금리, 환율 등 거시 경제 지표를 분석하여 하락장에서 자동으로 자산 비중을 조절합니다.',
    metric_risk: '리스크 감소',
    header_title: 'Quanty AI 분석 리포트',
    header_desc: '빅데이터와 머신러닝이 예측한 시장의 흐름,\n데이터로 증명된 전략입니다.',
    verified: '실검증 완료',
    core_report: '핵심 성과 리포트',
    view_details: '상세 리포트 보기'
  },
  ja: {
    cat_all: '全レポート',
    cat_trend: 'トレンドフォロー',
    cat_sentiment: 'センチメント分析',
    cat_macro: 'マクロ指標',
    title_trend: 'AI トレンドマスター V2',
    desc_trend: '過去5年分のオンチェーンデータ学習を通じて、強気相場の初期を正確に予測して購入します。',
    metric_annual: '年間',
    title_sentiment: '恐怖/強欲 逆張り戦略',
    desc_sentiment: '大衆の心理が極端な恐怖に達した際、分割買いを行う逆転の発想のAIモデルです。',
    metric_mdd: 'MDD 防御',
    title_macro: 'グローバルマクロヘッジング',
    desc_macro: '金利、為替レートなどのマクロ経済指標を分析し、弱気相場で自動的に資産配分を調整します。',
    metric_risk: 'リスク削減',
    header_title: 'Quanty AI 分析レポート',
    header_desc: 'ビッグデータと機械学習が予測した市場のトレンド、\nデータで証明された戦略です。',
    verified: '検証完了',
    core_report: '中核パフォーマンスレポート',
    view_details: '詳細レポートを表示'
  },
  zh: {
    cat_all: '所有报告',
    cat_trend: '趋势跟踪',
    cat_sentiment: '情绪分析',
    cat_macro: '宏观指标',
    title_trend: 'AI 趋势大师 V2',
    desc_trend: '通过5年的链上数据学习，准确预测并在牛市初进行买入。',
    metric_annual: '年度',
    title_sentiment: '恐惧/贪婪 逆势策略',
    desc_sentiment: '一个在公众情绪达到极度恐惧时分批买入的逆向思维人工智能模型。',
    metric_mdd: 'MDD 防御',
    title_macro: '全球宏观对冲',
    desc_macro: '通过分析利率和汇率等宏观经济指标，在熊市自动调整资产配置。',
    metric_risk: '风险降低',
    header_title: 'Quanty AI 分析报告',
    header_desc: '大数据和机器学习预测的市场趋势，\n数据证明的策略。',
    verified: '已验证',
    core_report: '核心绩效报告',
    view_details: '查看详细报告'
  },
  vi: {
    cat_all: 'Tất cả báo cáo',
    cat_trend: 'Theo xu hướng',
    cat_sentiment: 'Phân tích tâm lý',
    cat_macro: 'Chỉ báo vĩ mô',
    title_trend: 'AI Trend Master V2',
    desc_trend: 'Dự đoán chính xác và mua vào ở đầu chu kỳ tăng trưởng thông qua việc học dữ liệu on-chain 5 năm.',
    metric_annual: 'Hằng năm',
    title_sentiment: 'Chiến lược Ngược xu hướng Sợ hãi/Tham lam',
    desc_sentiment: 'Mô hình AI đi ngược đám đông, mua dần khi tâm lý công chúng đạt mức cực kỳ sợ hãi.',
    metric_mdd: 'Bảo vệ MDD',
    title_macro: 'Phòng ngừa rủi ro vĩ mô toàn cầu',
    desc_macro: 'Tự động điều chỉnh phân bổ tài sản trong thị trường giá xuống bằng cách phân tích các chỉ báo kinh tế vĩ mô như lãi suất và tỷ giá hối đoái.',
    metric_risk: 'Giảm rủi ro',
    header_title: 'Báo cáo Phân tích AI Quanty',
    header_desc: 'Xu hướng thị trường được dự đoán bởi dữ liệu lớn và học máy,\ncác chiến lược được chứng minh bằng dữ liệu.',
    verified: 'Đã xác minh',
    core_report: 'Báo cáo hiệu suất cốt lõi',
    view_details: 'Xem báo cáo chi tiết'
  }
};

Object.keys(successStrings).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    
    if(!data['success']) data['success'] = {};
    Object.assign(data['success'], successStrings[lang]);
    
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Updated ${lang}.json success translations`);
  }
});
