#!/usr/bin/env python3
"""Python runner and input validator for vn-thu-tuc-ho-tich-cu-tru-truc-tuyen."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "514",
  "slug": "vn-thu-tuc-ho-tich-cu-tru-truc-tuyen",
  "title": "Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông",
  "description": "Hướng dẫn quy trình nộp hồ sơ đăng ký thường trú, tạm trú, khai sinh, kết hôn, trích lục hộ tịch trực tuyến trên Cổng Dịch vụ công và VNeID theo nhóm thủ tục liên thông.",
  "category": "Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thủ tục thực hiện",
      "detail": "Đăng ký tạm trú, thường trú, xác nhận thông tin cư trú hay trích lục hộ tịch."
    },
    {
      "field": "Giấy tờ chứng minh",
      "detail": "Hợp đồng thuê nhà, sổ đỏ hoặc văn bản đồng ý của chủ hộ qua VNeID."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn bị hồ sơ và xác nhận chủ hộ",
      "actions": [
        "Chuẩn bị bản chụp rõ nét giấy tờ chứng minh chỗ ở hợp pháp.",
        "Yêu cầu chủ hộ xác nhận đồng ý trực tiếp qua ứng dụng VNeID hoặc ký tờ khai CT01."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ trực tuyến và nhận kết quả điện tử",
      "actions": [
        "Gửi hồ sơ trên Cổng Dịch vụ công Quốc gia hoặc Cổng DVC Bộ Công an.",
        "Theo dõi thông báo xử lý trong 3-5 ngày làm việc và nhận kết quả bản điện tử."
      ]
    }
  ],
  "rules": [
    "Người đến sinh sống tại chỗ ở hợp pháp ngoài đơn vị hành chính cấp xã nơi thường trú từ 30 ngày trở lên phải đăng ký tạm trú.",
    "Chủ hộ có thể xác nhận đồng ý trực tiếp trên VNeID mà không cần ký giấy."
  ],
  "pitfalls": [
    "Thiếu chữ ký/xác nhận của chủ hộ hoặc chủ sở hữu nhà cho thuê.",
    "Tải lên ảnh chụp mờ mất thông tin số thửa đất hoặc địa chỉ."
  ],
  "checklist": [
    "Đủ giấy tờ chứng minh chỗ ở hợp pháp và xác nhận chủ hộ",
    "Nộp hồ sơ DVC thành công và theo dõi hạn trả kết quả"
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
