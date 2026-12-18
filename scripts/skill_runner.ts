import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
