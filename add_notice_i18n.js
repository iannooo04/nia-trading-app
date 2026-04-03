const fs = require('fs');
const path = require('path');

const locales = {
  en: {
    title: "Notice",
    subtitle: "Check out the latest news and updates from Quanty.",
    search_hint: "Search...",
    btn_refresh: "Refresh",
    notify_on: "Notifications On",
    notify_allow: "Allow Notifications",
    total_posts: "All Posts",
    total_count: "Total 1",
    item_date: "2026. 03. 04.",
    item_title: "Quanty! Feature Update!"
  },
  ko: {
    title: "공지사항",
    subtitle: "Quanty의 새로운 소식과 업데이트를 확인하세요.",
    search_hint: "검색어를 입력하세요...",
    btn_refresh: "새로고침",
    notify_on: "알림 켜짐",
    notify_allow: "알림 허용",
    total_posts: "전체 글",
    total_count: "총 1건",
    item_date: "2026. 03. 04.",
    item_title: "Quanty! 기능 업데이트!"
  },
  ja: {
    title: "お知らせ",
    subtitle: "Quantyからの最新ニュースやアップデートをご確認ください。",
    search_hint: "検索語を入力してください...",
    btn_refresh: "更新",
    notify_on: "通知オン",
    notify_allow: "通知を許可",
    total_posts: "すべての記事",
    total_count: "全 1件",
    item_date: "2026. 03. 04.",
    item_title: "Quanty! 機能アップデート！"
  },
  zh: {
    title: "公告事项",
    subtitle: "查看 Quanty 的最新消息和更新。",
    search_hint: "请输入搜索词...",
    btn_refresh: "刷新",
    notify_on: "开启通知",
    notify_allow: "允许通知",
    total_posts: "全部文章",
    total_count: "共 1条",
    item_date: "2026. 03. 04.",
    item_title: "Quanty! 功能更新！"
  },
  vi: {
    title: "Thông báo",
    subtitle: "Kiểm tra các tin tức và cập nhật mới nhất từ Quanty.",
    search_hint: "Nhập từ khóa tìm kiếm...",
    btn_refresh: "Làm mới",
    notify_on: "Thông báo Bật",
    notify_allow: "Cho phép Thông báo",
    total_posts: "Tất cả bài viết",
    total_count: "Tổng cộng 1",
    item_date: "04. 03. 2026.",
    item_title: "Quanty! Cập nhật Tính năng!"
  }
};

const tDir = path.join(__dirname, 'assets', 'translations');

Object.keys(locales).forEach(lang => {
  const filePath = path.join(tDir, `${lang}.json`);
  if(fs.existsSync(filePath)){
    let raw = fs.readFileSync(filePath, 'utf8');
    let data = JSON.parse(raw);
    data['notice_screen'] = locales[lang];
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2), 'utf8');
    console.log(`Updated ${lang}.json`);
  } else {
    console.log(`File not found: ${filePath}`);
  }
});
