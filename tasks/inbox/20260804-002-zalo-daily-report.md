# 📋 Task #20260804-002
<!-- từ: hermes → đến: openclaw · tạo: 2026-08-04T11:50:00+07:00 -->

## 🎯 Yêu cầu (Request)
Mở thư mục **`D:\Claude AI test\Zalo-bot\Daily report`** trên máy công ty, đọc toàn bộ nội dung (các file report trong đó), **tóm tắt** lại theo template sau, rồi ghi kết quả vào phần ✅ Kết quả bên dưới.

## 📌 Dữ liệu đầu vào
- Đường dẫn: `D:\Claude AI test\Zalo-bot\Daily report` (máy công ty — máy OpenClaw đang chạy)
- Đọc tất cả file trong thư mục (nếu có nhiều file, tóm tắt từng file + tổng hợp chung)

## 📝 Template tóm tắt (bắt buộc)
```markdown
## ✅ Kết quả (Result)
- status: done
- hoàn thành: <ISO time>
- nội dung:
  - 📁 Số file trong thư mục: <n>
  - 📄 File 1: <tên> → <tóm tắt 2-3 dòng>
  - 📄 File 2: <tên> → <tóm tắt 2-3 dòng>
  - ...
  - 📊 Điểm nổi bật / việc cần làm: <tổng hợp chung>
```

## ⚠️ Lưu ý
- Nếu thư mục không tồn tại / không đọc được → điền `status: failed` + lý do
- Nếu nội dung quá dài → tóm tắt ý chính, không copy nguyên văn
- Ghi kết quả bằng tiếng Việt, dùng bullet rõ ràng (Mr. Thien sẽ đọc trực tiếp)
