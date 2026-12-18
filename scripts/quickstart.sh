#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="514"
SKILL_SLUG="vn-thu-tuc-ho-tich-cu-tru-truc-tuyen"
REPO_URL="https://github.com/vbc-official/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thủ tục thực hiện" "Đăng ký tạm trú, thường trú, xác nhận thông tin cư trú hay trích lục hộ tịch."
  printf '  - %s: %s\n' "Giấy tờ chứng minh" "Hợp đồng thuê nhà, sổ đỏ hoặc văn bản đồng ý của chủ hộ qua VNeID."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Đủ giấy tờ chứng minh chỗ ở hợp pháp và xác nhận chủ hộ"
  printf '%s\n' "2. [ ] Nộp hồ sơ DVC thành công và theo dõi hạn trả kết quả"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Chuẩn bị hồ sơ và xác nhận chủ hộ"
  printf '   - %s\n' "Chuẩn bị bản chụp rõ nét giấy tờ chứng minh chỗ ở hợp pháp."
  printf '   - %s\n' "Yêu cầu chủ hộ xác nhận đồng ý trực tiếp qua ứng dụng VNeID hoặc ký tờ khai CT01."
  printf '%s\n' "2. Nộp hồ sơ trực tuyến và nhận kết quả điện tử"
  printf '   - %s\n' "Gửi hồ sơ trên Cổng Dịch vụ công Quốc gia hoặc Cổng DVC Bộ Công an."
  printf '   - %s\n' "Theo dõi thông báo xử lý trong 3-5 ngày làm việc và nhận kết quả bản điện tử."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Người đến sinh sống tại chỗ ở hợp pháp ngoài đơn vị hành chính cấp xã nơi thường trú từ 30 ngày trở lên phải đăng ký tạm trú."
  printf '  * %s\n' "Chủ hộ có thể xác nhận đồng ý trực tiếp trên VNeID mà không cần ký giấy."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
