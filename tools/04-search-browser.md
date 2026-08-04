# Tool & Chiến lược tìm kiếm

## Thứ tự ưu tiên (đã chốt)
1. `curl` với iPhone User-Agent
2. DuckDuckGo HTML (delay 10s giữa các request)
3. Google News RSS
- ❌ LOẠI: Jina, Mojeek, SearXNG, Bing, DDG-API

## Chrome CDP (browser automation)
- Service: hermes-chrome.service — headless, port 9222
- Điều khiển qua Telegram OK (cdp_url đã set)
- Dùng cho: Zalo Web, Facebook, trang cần JS/login

## IP datacenter bị chặn
- ❌ Google search/login, YouTube (cần cookies máy user)
- ❌ VietnamWorks, TopCV, Indeed
- ✅ Zalo Web (cần QR login), Facebook (đăng nhập sẵn)

## Quirks
- OSM (Nominatim) sai địa danh: Tân Hưng → Thủ Đức (lệch quận)
- Gmail cá nhân dùng Google API riêng, không IMAP
