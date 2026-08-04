# 🧠 Hermes Knowledge Base — Long-term Memory

> Nơi lưu trữ kiến thức dài hạn của user Thiện (NGUYEN THANH THIEN).
> Index qua codebase-memory MCP (BM25 + semantic search).
> Memory 2,200 ký tự chỉ giữ pointer — chi tiết nằm ở đây.

## 📚 Cấu trúc

| File | Nội dung |
|---|---|
| `user/01-profile.md` | Hồ sơ user, sở thích, style trình bày |
| `work/02-mail-systems.md` | 3 hộp thư: GSENC (EWS), LSTS (Graph), Gmail (Google API) |
| `work/03-vgsi-business.md` | Công việc VGSI PILE: báo giá, PO, HĐ, dự án |
| `work/09-job-search.md` | Tìm việc Planning Manager VN |
| `work/11-project-status.md` | Trạng thái dự án đang chạy |
| `tools/04-search-browser.md` | Thứ tự tool search + Chrome CDP |
| `tools/05-voice-tts.md` | Voice mode + TTS tiếng Việt/Anh |
| `tools/06-findmy.md` | FindMy tracking (Cherry/Minh Minh) |
| `tools/07-zalo-export.md` | Zalo group export workflow |
| `tools/08-proxy-ops.md` | 9router, OmniRoute, LLM proxy |
| `tools/10-email-template.md` | Template trình bày email chuẩn |

## ⚙️ QUY ƯỚC (bắt buộc khi sửa KB)

1. **Search anchor:** MCP không index nội dung md (BM25/grep = 0) → MỖI fact quan trọng
   phải có `## header` mô tả ngắn (vd `## GVCN lớp 7A10`) để search_graph(name_pattern)
   hoặc search_files tìm thấy. Đừng giấu fact trong bullet không header.
2. **Sau khi sửa file → re-index NGAY:** `python3 ~/.hermes/scripts/kb_reindex.py`
   (re-index cùng tên = update, an toàn). Cron daily 5h sáng tự chạy nếu lỡ.
3. **Tra cứu:** ưu tiên `search_files` (ripgrep, ~50ms) cho fact lookup;
   dùng MCP search_graph/semantic khi cần chủ đề liên quan.
4. **Không lưu secret:** pass nằm trong scripts/skills, KB chỉ giữ pointer + facts.
5. **Chỉ ghi CHỌN LỌC:** user yêu cầu "nhớ giúp" hoặc fact ổn định mới lưu. Công việc
   trao đổi hằng ngày (check mail, báo giá, task) KHÔNG lưu — tra qua session_search.
   Memory (2,200 ký tự) đầy → chuyển chi tiết xuống KB file này.
