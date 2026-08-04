# Hệ thống Email của User — 3 hộp thư

## 1. GSENC CÔNG TY (mailbox chính)
- Email: thanhthien@gsenc.com | Pass: asdf1234! | User EWS: `GSENC\thanhthien`
- ⚠️ KHÔNG dùng thanhthien@gsenc.com làm username (trả 401) — dùng `GSENC\thanhthien` hoặc `thanhthien@gsconst.co.kr`
- Loại: Exchange On-Premises 2010 (KHÔNG phải M365 cloud — Graph trả 404)
- Endpoint: `https://autodiscover.gsconst.co.kr/EWS/Exchange.asmx` (SSL CERT_NONE, schema 2010)
- Autodiscover XML trả lỗi 600 "잘못된 요청" → gọi EWS trực tiếp
- Script: `~/.hermes/scripts/gsenc_mail.py` (check nhanh), `vgsimail.py` (lọc ngày/keyword/người gửi, quét TẤT CẢ folder)
- Pitfalls: Deep traversal msgfolderroot → HTTP 500; Restriction/Contains → HTTP 500; GetItem batch tối đa 15 ItemId; body XML-escape cần unescape trước

## 2. LSTS TRƯỜNG HỌC (con Minh Minh)
- Email: p2506195@parent.lsts.edu.vn | Pass: Minh06071986
- Loại: Microsoft 365 + Graph API (OAuth ROPC, client d3590ed6-52b3-4102-aeff-aad2292ab01c)
- Script: `~/.hermes/scripts/lsts_mail.py` — format nhóm + link tài liệu (crm3.lsts.edu.vn, SharePoint, Canvas, Forms)
- ⚠️ TỪ 08/2026: tenant bật MFA → ROPC trả AADSTS50079 (must enroll MFA) — script KHÔNG login được, cần enroll MFA hoặc device code flow
- ⚠️ Basic Auth IMAP/POP bị tắt → đừng thử (khóa tài khoản AADSTS50053)
- Email cô giáo thường kèm link SharePoint dinhthienly-my.sharepoint.com

## 3. GMAIL CÁ NHÂN (riêng biệt)
- Email: thienntconstruction@gmail.com
- Loại: Google API (token ~/.hermes/cache/documents/) — skill `google-apis-oauth`
- Token refresh: google-auth.py; backup: hermes-backup.py

## Bộ lọc người gửi VGSI mặc định
parkhong, nguyendat (hoangnguyendat), tranminh, doantin, mongxiem, thuhang, trongtri, phamtien, nguyentruyen, xuanhung, ph@gsenc.com, vgsipile, einvoice (hoadondientu@vnpt-invoice.vn)

## Người gửi → tên thật + vai trò (map trong vgsimail.py)
- phamtien = Phạm Thùy Tiên (Legal) | sbyun = Sukhyun Byun (GS Legal HQ)
- nguyendat = Hoàng Nguyễn Đạt (P Biz Mgr) | doantin = Đoàn Văn Tín (P Biz Mgr)
- thuhang = Nguyễn Thu Hằng (P Biz Asst) | mongxiem = Lư Mộng Xiêm (P Biz)
- tranminh = Trần Minh (P Biz) | nguyenphong01 = Nguyễn Phong (Giám sát SMVP2)
- nguyenlinh02 = Nguyễn Thùy Linh | ngocba = Ngọc Ba (PD Team)
- ydkim2 = Kim YongDeuk (HQ) | tuyetanh = Tuyết Anh (HR)
