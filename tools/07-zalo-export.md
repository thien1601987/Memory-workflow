# Zalo Group Export Workflow

## Mục tiêu
Export nội dung group Zalo → file .md → AI tóm tắt (đơn hàng, giá, tiến độ, việc cần làm)

## Quy trình
1. Mở Chrome CDP (:9222) → chat.zalo.me (đã login QR)
2. Vào group cần export
3. F12 Console → dán script (skill `social-media-export`)
4. ⚠️ Zalo là SPA — phải **scroll UP** để load tin cũ (ngược Facebook)
5. Script gom tin → tải file .md
6. Agent đọc .md → tóm tắt theo template dự án

## Skill liên quan
- `social-media-export` — script console FB + Zalo, bookmarklet iPhone
- `zalo-project-archive` — tóm tắt + upload Google Drive (tencent/Project/<tên dự án>)
- Upload: `python3 ~/.hermes/scripts/gdrive-upload.py <file.md> "tencent/Project/<Name>"`
- Template tóm tắt: ĐƠN HÀNG / GIẤY TỜ / SẢN XUẤT & GIAO HÀNG / RỦI RO / VIỆC CẦN LÀM / DIỄN BIẾN

## Pitfalls
- Selector DOM Zalo thay đổi thường xuyên → script 0 tin = chụp màn hình + sửa selector
- QR hết hạn ~60s → refresh lấy mã mới
- iPhone không quét QR từ ảnh → cần màn hình thiết bị thứ 2
