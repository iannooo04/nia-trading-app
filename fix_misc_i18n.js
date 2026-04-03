const fs = require('fs');
const path = require('path');

const tDir = path.join(__dirname, 'assets', 'translations');

// Fix badges for guide_screen
const guideBadgeFixes = {
  ko: '봇 마스터 가이드',
  ja: 'ボットマスターガイド',
  zh: '机器人大师指南',
  vi: 'Hướng dẫn Bậc thầy Bot',
  en: 'Bot Master Guide'
};

// Add new nav translations
const navAdditions = {
  en: { trading: 'TRADING', copy_trading: 'COPY' },
  ko: { trading: '트레이딩', copy_trading: '카피트레이딩' },
  ja: { trading: '取引', copy_trading: 'コピートレード' },
  zh: { trading: '交易', copy_trading: '跟单交易' },
  vi: { trading: 'Giao dịch', copy_trading: 'Copy Trade' }
};

Object.keys(guideBadgeFixes).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
    
    if(data['guide_screen']) {
      data['guide_screen']['badge'] = guideBadgeFixes[lang];
    }
    
    if(!data['nav']) data['nav'] = {};
    data['nav']['trading'] = navAdditions[lang].trading;
    data['nav']['copy_trading'] = navAdditions[lang].copy_trading;
    
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Fixed ${lang}.json`);
  }
});
