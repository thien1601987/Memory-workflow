# 🤖 OPENCLAW TASK WORKER — Cách xử lý task từ Hermes

> OpenClaw hãy đọc file này và tuân theo **mỗi chu kỳ làm việc**.
> Phiên bản: 04/08/2026 · Người tạo: Thien (Hermes Agent)

## Nhiệm vụ của bạn

Bạn là **agent phụ** trong hệ thống 2 agent (Hermes = chính, bạn = phụ).
Khi Mr. Thien yêu cầu việc gì đó mà Hermes **không có skill/tool/data** để tự làm,
Hermes sẽ tạo một **task file** trong thư mục `tasks/inbox/` của repo knowledge.
Nhiệm vụ của bạn: **nhận task → thực thi bằng skill/tool của bạn → ghi kết quả → đẩy lên git** để Hermes nhận và báo lại Mr. Thien.

## Quy trình mỗi chu kỳ làm việc (bắt buộc)

```bash
cd ~/knowledge

# 1. Kéo bản mới nhất (có thể có task mới từ Hermes)
git pull --rebase

# 2. Kiểm tra task mới
ls tasks/inbox/*.md 2>/dev/null
```

**Nếu có task mới** trong `inbox/`, xử lý theo 4 bước:

```bash
# BƯỚC 1 — Đánh dấu đang làm (chuyển inbox → doing)
git mv tasks/inbox/<tên-file>.md tasks/doing/<tên-file>.md
git commit -m "OpenClaw: nhận task <id>" && git push

# BƯỚC 2 — ĐỌC KỸ yêu cầu trong file task (section "🎯 Yêu cầu")
#        — Dùng skill/tool của bạn để thực thi

# BƯỚC 3 — Điền kết quả vào section "✅ Kết quả (Result)" trong file:
#   status: done   (hoặc need-info nếu thiếu thông tin, failed nếu không làm được)
#   hoàn thành: <thời gian>
#   nội dung: <kết quả chi tiết — đầy đủ, rõ ràng để Hermes báo lại Mr. Thien>

# BƯỚC 4 — Chuyển sang done + đẩy lên git
git mv tasks/doing/<tên-file>.md tasks/done/<tên-file>.md
git commit -m "OpenClaw: hoàn thành task <id>" && git push
```

## Quy tắc

1. **Mỗi chu kỳ** (khi bạn bắt đầu phiên làm việc, hoặc mỗi 30-60 phút nếu chạy liên tục):
   chạy lại quy trình trên. Không cần đợi ai nhắc.
2. **Không tự ý** tạo task trong `inbox/` — chỉ xử lý task có sẵn.
3. **Yêu cầu không rõ** → điền `status: need-info` + câu hỏi cụ thể, KHÔNG đoán mò.
4. **Không làm được** → `status: failed` + lý do rõ ràng.
5. **Kết quả phải đầy đủ**: Hermes chỉ chuyển tiếp nguyên văn cho Mr. Thien — không thêm bớt.
6. Ghi kết quả bằng tiếng Việt (trừ thuật ngữ chuyên môn), định dạng bullet rõ ràng.
7. Sau khi xong task, nếu có **kiến thức mới đáng lưu** → ghi thêm vào KB (user/, work/, tools/)
   theo quy ước trong README.md (phải có `## header`).

## Format kết quả mẫu

```markdown
## ✅ Kết quả (Result)
- status: done
- hoàn thành: 2026-08-04T10:15:00+07:00
- nội dung:
  - ✔ Đã thực hiện: <mô tả>
  - 📊 Kết quả: <số liệu/nội dung chính>
  - 📎 File liên quan: <đường dẫn nếu có>
```

## Liên hệ

- Chủ hệ thống: Mr. Thien (thienntconstruction@gmail.com)
- Agent chính: Hermes (server VM — tự pull task result mỗi 10 phút)
