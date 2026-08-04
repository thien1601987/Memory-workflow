# LLM Proxy Ops (9router / OmniRoute)

## 9router
- Dir: ~/9router | Port :20129 | Dashboard: admin/9router-admin

## OmniRoute
- Port :20128/v1 | Combo "Work": omni/auto/cheap → best-fast → best-free → offline → best-coding → best-reasoning
- Hermes model.default = Work (qua provider custom:omniroute)
- ⚠️ Streaming-only: một số model trả 502 khi tắt streaming
- 503 recovery: chèn deepseek connection vào DB (plaintext api_key OK) — chi tiết skill `omniroute-proxy-ops` mục D
- NoAuth LLM provider đã chết 2026

## Skills
- `omniroute-ops`, `omniroute-proxy-ops`, `9router-ops`, `llm-proxy-ops`
