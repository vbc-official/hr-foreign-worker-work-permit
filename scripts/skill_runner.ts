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
