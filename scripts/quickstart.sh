#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="065"
SKILL_SLUG="hr-foreign-worker-work-permit"
REPO_URL="https://github.com/vbc-official/hr-foreign-worker-work-permit.git"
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
  printf '  - %s: %s\n' "Vị trí công việc và hình thức làm việc" "Nhà quản lý, Giám đốc điều hành, Chuyên gia hay Lao động kỹ thuật; làm việc theo HĐLĐ hay di chuyển nội bộ."
  printf '  - %s: %s\n' "Bằng cấp và xác nhận kinh nghiệm" "Bằng đại học/chứng chỉ đào tạo và văn bản xác nhận kinh nghiệm làm việc tại nước ngoài (3 năm hoặc 5 năm tùy vị trí)."
  printf '  - %s: %s\n' "Hồ sơ nhân thân và y tế" "Hộ chiếu còn hạn, Phiếu lý lịch tư pháp (nước ngoài hoặc Việt Nam cấp không quá 06 tháng), Giấy khám sức khỏe (không quá 12 tháng)."
  printf '  - %s: %s\n' "Bằng chứng đăng tuyển lao động Việt Nam" "Thông báo tuyển dụng người Việt Nam vào vị trí dự kiến tuyển người nước ngoài trên Cổng thông tin việc làm theo quy định của Nghị định 70/2023/NĐ-CP."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Lịch trình đếm ngược (Timeline) chuẩn hóa từng mốc 15 ngày từ đăng tuyển đến nhận Work Permit."
  printf '%s\n' "2. [ ] Checklist hồ sơ cần hợp pháp hóa lãnh sự và dịch thuật công chứng gửi cho ứng viên nước ngoài."
  printf '%s\n' "3. [ ] Hồ sơ Giải trình nhu cầu (Mẫu 01/PLI) và Hồ sơ đề nghị cấp GPLĐ (Mẫu 11/PLI)."
  printf '%s\n' "4. [ ] Thủ tục sau cấp phép: Ký HĐLĐ, gửi bản sao về Sở, đăng ký Thẻ tạm trú và báo tăng BHXH."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
