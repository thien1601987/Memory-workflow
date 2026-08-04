# Voice Mode & TTS

## Cấu hình
- STT: local (whisper) + Edge TTS đầu ra
- Tự động detect ngôn ngữ text → chọn giọng:
  - Có dấu tiếng Việt [àáảãạâầấẩẫậăằắẳẵặèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵđ] → `vi-VN-HoaiMyNeural`
  - Ngược lại → `en-US-AriaNeural`
- Cách đổi voice: `hermes config set tts.edge.voice <tên>`
- Command từ user: "voice tiếng việt" / "voice english" / "voice mode"

## Quy tắc
- Văn bản tiếng Việt → luôn đọc giọng Việt (HoaiMy)
- Văn bản tiếng Anh → giọng Mỹ (Aria)
- Số, tỷ giá, khoảng cách → đọc rõ ràng
