#!/usr/bin/env python3
"""Python runner and input validator for hr-foreign-worker-work-permit."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "065",
  "slug": "hr-foreign-worker-work-permit",
  "title": "Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép",
  "description": "Hướng dẫn quy trình xin chấp thuận nhu cầu sử dụng lao động nước ngoài, chuẩn bị hồ sơ hợp pháp hóa lãnh sự và xin cấp mới, gia hạn hoặc xác nhận miễn Giấy phép lao động (Work Permit) theo Nghị định 152/2020/NĐ-CP và Nghị định 70/2023/NĐ-CP.",
  "category": "Nhân sự, Lao động, Lương & BHXH 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Vị trí công việc và hình thức làm việc",
      "detail": "Nhà quản lý, Giám đốc điều hành, Chuyên gia hay Lao động kỹ thuật; làm việc theo HĐLĐ hay di chuyển nội bộ."
    },
    {
      "field": "Bằng cấp và xác nhận kinh nghiệm",
      "detail": "Bằng đại học/chứng chỉ đào tạo và văn bản xác nhận kinh nghiệm làm việc tại nước ngoài (3 năm hoặc 5 năm tùy vị trí)."
    },
    {
      "field": "Hồ sơ nhân thân và y tế",
      "detail": "Hộ chiếu còn hạn, Phiếu lý lịch tư pháp (nước ngoài hoặc Việt Nam cấp không quá 06 tháng), Giấy khám sức khỏe (không quá 12 tháng)."
    },
    {
      "field": "Bằng chứng đăng tuyển lao động Việt Nam",
      "detail": "Thông báo tuyển dụng người Việt Nam vào vị trí dự kiến tuyển người nước ngoài trên Cổng thông tin việc làm theo quy định của Nghị định 70/2023/NĐ-CP."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Bước 1 - Đăng tuyển lao động Việt Nam và xin Chấp thuận nhu cầu",
      "actions": [
        "Thực hiện thông báo tuyển dụng NLĐ Việt Nam vào vị trí dự kiến sử dụng NLĐ nước ngoài trên Cổng thông tin điện tử của Cục Việc làm hoặc Trung tâm dịch vụ việc làm cấp tỉnh trước ít nhất 15 ngày kể từ ngày dự kiến báo cáo giải trình.",
        "Nộp Báo cáo giải trình nhu cầu sử dụng NLĐ nước ngoài (Mẫu 01/PLI hoặc 02/PLI) trước ít nhất 15 ngày kể từ ngày dự kiến sử dụng NLĐ nước ngoài."
      ]
    },
    {
      "stepTitle": "Bước 2 - Kiểm tra diện miễn hay phải cấp Giấy phép lao động",
      "actions": [
        "Nếu thuộc diện miễn Work Permit (ví dụ: thành viên góp vốn từ 3 tỷ đồng trở lên, chủ tịch HĐQT/HĐTV góp vốn từ 3 tỷ, người nước ngoài kết hôn với công dân Việt Nam...): làm thủ tục xin Giấy xác nhận không thuộc diện cấp GPLĐ (hoặc báo cáo trước 03 ngày tùy trường hợp).",
        "Nếu thuộc diện bắt buộc: đối chiếu chuẩn điều kiện Chuyên gia (đại học + >= 3 năm kinh nghiệm phù hợp), Lao động kỹ thuật (đào tạo >= 1 năm + >= 3 năm kinh nghiệm hoặc >= 5 năm kinh nghiệm)."
      ]
    },
    {
      "stepTitle": "Bước 3 - Hợp pháp hóa lãnh sự và dịch thuật công chứng",
      "actions": [
        "Hợp pháp hóa lãnh sự bằng cấp, giấy xác nhận kinh nghiệm, lý lịch tư pháp nước ngoài tại cơ quan ngoại giao có thẩm quyền (trừ trường hợp được miễn hợp pháp hóa theo điều ước quốc tế).",
        "Dịch sang tiếng Việt và chứng thực tư pháp các tài liệu nước ngoài."
      ]
    },
    {
      "stepTitle": "Bước 4 - Nộp hồ sơ đề nghị cấp Giấy phép lao động (Mẫu 11/PLI)",
      "actions": [
        "Nộp hồ sơ trước ít nhất 15 ngày kể từ ngày NLĐ nước ngoài dự kiến bắt đầu làm việc tại cơ quan có thẩm quyền (Sở Lao động cấp tỉnh).",
        "Nhận kết quả Giấy phép lao động trong thời hạn 05 ngày làm việc kể từ ngày nhận đủ hồ sơ hợp lệ."
      ]
    },
    {
      "stepTitle": "Bước 5 - Ký HĐLĐ, nộp bản sao và xin Thẻ tạm trú (TRC)",
      "actions": [
        "Nếu làm việc theo hình thức HĐLĐ: ký HĐLĐ bằng văn bản trước ngày dự kiến làm việc và gửi bản sao có chứng thực tới cơ quan đã cấp GPLĐ.",
        "Phối hợp làm Thẻ tạm trú (ký hiệu LĐ1/LĐ2) và khai báo đóng BHXH/BHYT theo quy định."
      ]
    }
  ],
  "rules": [
    "Thời hạn tối đa của Giấy phép lao động = 02 năm (chỉ được gia hạn 01 lần với thời hạn tối đa thêm 02 năm).",
    "Mốc thời gian vàng: Đăng tuyển lao động Việt Nam (>= 15 ngày trước khi giải trình) -> Nộp giải trình nhu cầu (>= 15 ngày trước khi sử dụng) -> Nộp hồ sơ cấp GPLĐ (>= 15 ngày trước khi làm việc).",
    "Ký HĐLĐ với NLĐ nước ngoài không được vượt quá thời hạn ghi trên Giấy phép lao động."
  ],
  "pitfalls": [
    "Cho người nước ngoài vào làm việc trước khi có Giấy phép lao động (bị phạt tiền rất nặng cả doanh nghiệp và NLĐ, có thể bị trục xuất).",
    "Quên bước đăng thông báo tuyển dụng lao động Việt Nam ít nhất 15 ngày trước khi nộp giải trình nhu cầu theo Nghị định 70/2023/NĐ-CP.",
    "Giấy khám sức khỏe hoặc Phiếu lý lịch tư pháp quá hạn (6 tháng / 12 tháng) tại thời điểm nộp hồ sơ."
  ],
  "checklist": [
    "Lịch trình đếm ngược (Timeline) chuẩn hóa từng mốc 15 ngày từ đăng tuyển đến nhận Work Permit.",
    "Checklist hồ sơ cần hợp pháp hóa lãnh sự và dịch thuật công chứng gửi cho ứng viên nước ngoài.",
    "Hồ sơ Giải trình nhu cầu (Mẫu 01/PLI) và Hồ sơ đề nghị cấp GPLĐ (Mẫu 11/PLI).",
    "Thủ tục sau cấp phép: Ký HĐLĐ, gửi bản sao về Sở, đăng ký Thẻ tạm trú và báo tăng BHXH."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
