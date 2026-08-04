#!/bin/bash
# ============================================================
#  OPENCLAW SETUP — Đồng bộ Knowledge Base (1 lần chạy là xong)
#  Repo: https://github.com/thien1601987/Memory-workflow
#  Người tạo: Thien (Hermes Agent) · 04/08/2026
#  Cách chạy:  bash openclaw_setup.sh
# ============================================================
set -euo pipefail

REPO_URL="https://github.com/thien1601987/Memory-workflow.git"
KB_DIR="${KB_DIR:-$HOME/knowledge}"
BRANCH="main"

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
ok()  { echo -e "${GREEN}✔ $1${NC}"; }
warn(){ echo -e "${YELLOW}⚠ $1${NC}"; }
err() { echo -e "${RED}✘ $1${NC}"; }

echo "============================================================"
echo "  OPENCLAW SETUP — Knowledge Base Sync (OpenClaw ↔ Git ↔ Hermes)"
echo "============================================================"

# ---------- 1. Kiểm tra git ----------
if ! command -v git >/dev/null 2>&1; then
    err "Chưa có git. Cài trước: sudo apt install git"
    exit 1
fi
ok "Git sẵn sàng: $(git --version)"

# ---------- 2. Clone repo (nếu chưa có) ----------
if [ -d "$KB_DIR/.git" ]; then
    ok "Repo đã có tại $KB_DIR — cập nhật..."
    cd "$KB_DIR"
    git pull --rebase origin "$BRANCH" 2>&1 | tail -2 || warn "Pull thất bại (mạng/credential) — chạy lại sau"
else
    echo "→ Clone repo vào $KB_DIR ..."
    git clone "$REPO_URL" "$KB_DIR"
    cd "$KB_DIR"
    ok "Clone xong"
fi

# ---------- 3. Branch + tracking ----------
git checkout "$BRANCH" 2>/dev/null || git checkout -b "$BRANCH"
git branch --set-upstream-to="origin/$BRANCH" "$BRANCH" 2>/dev/null || true
ok "Branch: $BRANCH (tracking origin/$BRANCH)"

# ---------- 4. Cấu hình git user (nếu chưa có) ----------
if [ -z "$(git config user.name)" ]; then
    git config user.name "OpenClaw"
    git config user.email "openclaw@company.local"
    ok "Đã đặt git user mặc định (OpenClaw)"
fi

# ---------- 5. Credential cho push (nếu chưa có) ----------
if ! git config credential.helper >/dev/null 2>&1; then
    git config credential.helper store
    ok "Credential helper: store"
fi

# ---------- 6. Test push/pull vòng đầu tiên ----------
echo ""
echo "→ Kiểm tra vòng đồng bộ đầu tiên..."
touch .openclaw_ready
git add .openclaw_ready
git -c user.name="OpenClaw" -c user.email="openclaw@company.local" commit -m "OpenClaw: ready marker" 2>/dev/null || true

if git push origin "$BRANCH" 2>&1; then
    ok "PUSH OK — vòng đồng bộ hoạt động! Hermes sẽ tự pull + cập nhật."
    rm -f .openclaw_ready
    git commit -m "OpenClaw: remove ready marker" --allow-empty 2>/dev/null || true
    git push origin "$BRANCH" 2>/dev/null || true
else
    warn "Push cần xác thực. Bước tiếp theo:"
    echo "  1. Mở https://github.com/settings/tokens → Generate new token (Fine-grained)"
    echo "  2. Repository access: Only select repositories → Memory-workflow"
    echo "  3. Permissions → Contents: Read and write"
    echo "  4. Generate → copy token, rồi chạy:"
    echo ""
    echo "     echo 'https://x-access-token:<TOKEN>@github.com' > ~/.git-credentials"
    echo "     git -C $KB_DIR push origin $BRANCH"
    echo ""
    echo "  (Repo PUBLIC nên clone/pull KHÔNG cần token — chỉ push cần)"
fi

# ---------- 7. In quy ước + quy trình ngày ----------
echo ""
echo "============================================================"
echo "  ✅ SETUP XONG — Quy ước ghi Knowledge (bắt buộc)"
echo "============================================================"
cat <<'EOF'
1. Mỗi fact quan trọng PHẢI có ## header (vd: ## Dự án VGSI Pile)
   → Hermes tìm bằng header; không header = không tìm được.
2. KHÔNG lưu secret/password vào file KB — chỉ lưu pointer.
3. File đánh số theo chủ đề: 01-, 02-, ... (xem README.md).
4. Ngôn ngữ: tiếng Việt chính + thuật ngữ tiếng Anh.
5. Ghi ngắn gọn, đủ ý — không sao chép tài liệu dài.

QUY TRÌNH MỖI NGÀY:
  Đầu phiên : cd ~/knowledge && git pull --rebase
  Ghi kiến thức bằng công cụ của bạn (file .md trong user/ work/ tools/)
  Cuối phiên: cd ~/knowledge && git add -A && git commit -m "OpenClaw: <nội dung>" && git push

KIỂM TRA: 1 file test → Hermes trả lời có thấy nội dung mới → OK
EOF
echo "============================================================"
