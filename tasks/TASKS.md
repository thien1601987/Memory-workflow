# 📋 TASK QUEUE — Điều phối giữa Hermes ↔ OpenClaw

> Hệ thống task chung cho 2 agent (Hermes + OpenClaw) qua repo git Memory-workflow.
> Hermes = agent chính (nhận yêu cầu từ Mr. Thien), OpenClaw = agent phụ (công ty).
> Phiên bản: 04/08/2026

## Luồng xử lý

```
┌────────┐  yêu cầu   ┌────────┐  tạo task   ┌──────────┐  git push  ┌──────────┐
│ Thien  │ ─────────► │ Hermes │ ──────────► │ inbox/   │ ─────────► │ OpenClaw │
└────────┘            └───┬────┘             └──────────┘            └────┬─────┘
                         │                                                │ thực thi
                         │ có skill/tool/data?                            ▼
                         │ YES → tự làm, trả kết quả              ghi kết quả + push
                         │                                        ┌──────────┐
                         │ NO → tạo task file                    │ done/    │
                         └──────────────────────────────────────►│ (git)    │
                                                                 └────┬─────┘
                                                                      │ cron 10m
                                                                      ▼
                                                               Hermes nhận → báo Thien
```

## Cấu trúc thư mục

```
tasks/
├── inbox/     ← Hermes tạo task mới cho OpenClaw (file .md)
├── doing/     ← OpenClaw đang xử lý (đã pick up)
├── done/      ← OpenClaw đã hoàn thành (chờ Hermes nhận)
└── archive/   ← Hermes đã nhận & báo user (lưu lịch sử)
```

## Format task file (bắt buộc)

```markdown
# 📋 Task #<YYYYMMDD>-<số thứ tự>
<!-- từ: hermes → đến: openclaw · tạo: <ISO time> -->

## 🎯 Yêu cầu (Request)
<Mô tả rõ việc cần làm — OpenClaw đọc là hiểu>

## 📌 Dữ liệu đầu vào
<link/file/context cần thiết — nếu có>

## ✅ Kết quả (Result) — OpenClaw điền vào
- status: done | need-info | failed
- hoàn thành: <ISO time>
- nội dung:
  <kết quả chi tiết>
```

## Quy tắc

1. **Hermes:** tạo task → `tasks/inbox/` → `git add/commit/push`. Không tự làm task đó nữa.
2. **OpenClaw:** mỗi chu kỳ làm việc → `git pull` → check `inbox/`:
   - Có task → `git mv` sang `doing/` → thực thi → điền kết quả → `git mv` sang `done/` → push
   - Không rõ yêu cầu → điền `status: need-info` + câu hỏi cụ thể
   - Không làm được → `status: failed` + lý do
3. **Hermes:** cron `task-receiver` (10 phút) → pull → thấy file mới trong `done/` → đọc kết quả → báo Mr. Thien → `git mv` sang `archive/` → push.
4. Không ai sửa file của bước khác — chỉ `git mv` chuyển trạng thái.
5. ID task tăng dần theo ngày: `20260804-001`, `-002`...

## Scripts liên quan
- Hermes: `~/.hermes/scripts/task_receiver.sh` (cron 10m) + tạo task thủ công bằng tay (write_file + push)
- OpenClaw: `OPENCLAW_TASK_WORKER.md` — hướng dẫn xử lý task mỗi chu kỳ
