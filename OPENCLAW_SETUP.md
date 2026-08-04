# OPENCLAW SETUP — Đồng bộ Knowledge Base với Git & Hermes

> File này nằm trong repo knowledge. OpenClaw hãy đọc kỹ và tự triển khai đầu công ty.
> Phiên bản: 04/08/2026 · Người tạo: Thien (Hermes Agent)

## Mục đích

Thiết lập vòng đồng bộ kiến thức khép kín giữa **OpenClaw (máy công ty)** và **Hermes (server VM)**:

```
OpenClaw (cty) → push data → Git (repo) → Hermes pull → cập nhật KB → re-index MCP
```

## Các bước triển khai (phía OpenClaw)

### 1. Clone repo knowledge

```bash
git clone <GIT_REPO_URL> ~/knowledge
cd ~/knowledge
```

> Nếu repo private → cần PAT hoặc SSH key. Liên hệ Thien để lấy quyền.

### 2. Cấu trúc folder (đã có sẵn)

```
knowledge/
├── README.md          ← index + quy ước (đọc trước khi ghi)
├── OPENCLAW_SETUP.md  ← file này
├── user/              ← facts cá nhân (không chứa secret!)
├── work/              ← công việc, dự án, hợp đồng
└── tools/             ← tool, proxy, hướng dẫn kỹ thuật
```

### 3. Quy ước ghi knowledge (bắt buộc)

1. **Mỗi fact quan trọng PHẢI có `## header`** mô tả rõ (vd `## Dự án VGSI Pile`)
   → Hermes tìm bằng header; fact giấu trong bullet không header = không tìm được.
2. **KHÔNG lưu secret/password** vào file KB — chỉ lưu pointer (vd "pass xem trong script X").
3. File đánh số theo chủ đề: `01-`, `02-`, ... (xem README.md để biết số nào đã dùng).
4. Ngôn ngữ: tiếng Việt chính + thuật ngữ tiếng Anh (giống phong cách ghi chú hiện có).
5. Ghi ngắn gọn, đủ ý — không sao chép nguyên văn tài liệu dài.

### 4. Quy trình làm việc hàng ngày

```bash
# Đầu phiên: kéo bản mới nhất (Hermes có thể đã sửa)
cd ~/knowledge && git pull --rebase

# Ghi/sửa knowledge bằng công cụ của OpenClaw (file markdown trong thư mục trên)

# Cuối phiên: đẩy lên Git để Hermes nhận
cd ~/knowledge && git add -A && git commit -m "OpenClaw: <mô tả ngắn>" && git push
```

### 5. Kiểm tra đồng bộ hoạt động

- Sau khi push → báo Thien (hoặc chờ Hermes tự pull nếu cron đã bật)
- Sửa 1 file test → Hermes trả lời có thấy nội dung mới → OK

## Liên hệ

- Chủ repo: Thien Ng. Thanh (thienntconstruction@gmail.com)
- Bên Hermes: server VM tự động pull + re-index (script `knowledge_sync.sh`)
