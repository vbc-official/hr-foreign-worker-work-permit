# Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép

> **Nhóm chuyên môn:** Nhân sự, Lao động, Lương & BHXH 2026 | **Kho độc lập:** `vbc-official/hr-foreign-worker-work-permit` | **Giấy phép:** MIT

Hướng dẫn quy trình xin chấp thuận nhu cầu sử dụng lao động nước ngoài, chuẩn bị hồ sơ hợp pháp hóa lãnh sự và xin cấp mới, gia hạn hoặc xác nhận miễn Giấy phép lao động (Work Permit) theo Nghị định 152/2020/NĐ-CP và Nghị định 70/2023/NĐ-CP.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi doanh nghiệp tuyển dụng chuyên gia, nhà quản lý, giám đốc điều hành hoặc lao động kỹ thuật là người nước ngoài.
- Khi rà soát trường hợp thuộc diện miễn Giấy phép lao động (nhà đầu tư góp vốn >= 3 tỷ đồng, kết hôn với người Việt Nam, làm việc dưới 30 ngày và không quá 3 lần/năm...).
- Khi gia hạn hoặc cấp lại Giấy phép lao động sắp hết hạn (tối đa 02 năm/lần).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hr-foreign-worker-work-permit` để thực hiện: Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Bộ luật Lao động 2019 (Điều 151 đến Điều 157 về người lao động nước ngoài làm việc tại Việt Nam).
- Nghị định 152/2020/NĐ-CP quy định về người lao động nước ngoài làm việc tại Việt Nam.
- Nghị định 70/2023/NĐ-CP sửa đổi, bổ sung một số điều của Nghị định 152/2020/NĐ-CP (thẩm quyền Sở LĐTBXH, quy định đăng tuyển lao động Việt Nam trước khi giải trình).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Vị trí công việc và hình thức làm việc** | Nhà quản lý, Giám đốc điều hành, Chuyên gia hay Lao động kỹ thuật; làm việc theo HĐLĐ hay di chuyển nội bộ. |
| **Bằng cấp và xác nhận kinh nghiệm** | Bằng đại học/chứng chỉ đào tạo và văn bản xác nhận kinh nghiệm làm việc tại nước ngoài (3 năm hoặc 5 năm tùy vị trí). |
| **Hồ sơ nhân thân và y tế** | Hộ chiếu còn hạn, Phiếu lý lịch tư pháp (nước ngoài hoặc Việt Nam cấp không quá 06 tháng), Giấy khám sức khỏe (không quá 12 tháng). |
| **Bằng chứng đăng tuyển lao động Việt Nam** | Thông báo tuyển dụng người Việt Nam vào vị trí dự kiến tuyển người nước ngoài trên Cổng thông tin việc làm theo quy định của Nghị định 70/2023/NĐ-CP. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Vị trí công việc và hình thức làm việc": "<Nhà quản lý, Giám đốc điều hành, Chuyên gia hay >",
  "Bằng cấp và xác nhận kinh nghiệm": "<Bằng đại học/chứng chỉ đào tạo và văn bản xác nh>",
  "Hồ sơ nhân thân và y tế": "<Hộ chiếu còn hạn, Phiếu lý lịch tư pháp (nước ng>",
  "Bằng chứng đăng tuyển lao động Việt Nam": "<Thông báo tuyển dụng người Việt Nam vào vị trí d>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Bước 1 - Đăng tuyển lao động Việt Nam và xin Chấp thuận nhu cầu
  - Thực hiện thông báo tuyển dụng NLĐ Việt Nam vào vị trí dự kiến sử dụng NLĐ nước ngoài trên Cổng thông tin điện tử của Cục Việc làm hoặc Trung tâm dịch vụ việc làm cấp tỉnh trước ít nhất 15 ngày kể từ ngày dự kiến báo cáo giải trình.
  - Nộp Báo cáo giải trình nhu cầu sử dụng NLĐ nước ngoài (Mẫu 01/PLI hoặc 02/PLI) trước ít nhất 15 ngày kể từ ngày dự kiến sử dụng NLĐ nước ngoài.

### Bước 2: Bước 2 - Kiểm tra diện miễn hay phải cấp Giấy phép lao động
  - Nếu thuộc diện miễn Work Permit (ví dụ: thành viên góp vốn từ 3 tỷ đồng trở lên, chủ tịch HĐQT/HĐTV góp vốn từ 3 tỷ, người nước ngoài kết hôn với công dân Việt Nam...): làm thủ tục xin Giấy xác nhận không thuộc diện cấp GPLĐ (hoặc báo cáo trước 03 ngày tùy trường hợp).
  - Nếu thuộc diện bắt buộc: đối chiếu chuẩn điều kiện Chuyên gia (đại học + >= 3 năm kinh nghiệm phù hợp), Lao động kỹ thuật (đào tạo >= 1 năm + >= 3 năm kinh nghiệm hoặc >= 5 năm kinh nghiệm).

### Bước 3: Bước 3 - Hợp pháp hóa lãnh sự và dịch thuật công chứng
  - Hợp pháp hóa lãnh sự bằng cấp, giấy xác nhận kinh nghiệm, lý lịch tư pháp nước ngoài tại cơ quan ngoại giao có thẩm quyền (trừ trường hợp được miễn hợp pháp hóa theo điều ước quốc tế).
  - Dịch sang tiếng Việt và chứng thực tư pháp các tài liệu nước ngoài.

### Bước 4: Bước 4 - Nộp hồ sơ đề nghị cấp Giấy phép lao động (Mẫu 11/PLI)
  - Nộp hồ sơ trước ít nhất 15 ngày kể từ ngày NLĐ nước ngoài dự kiến bắt đầu làm việc tại cơ quan có thẩm quyền (Sở Lao động cấp tỉnh).
  - Nhận kết quả Giấy phép lao động trong thời hạn 05 ngày làm việc kể từ ngày nhận đủ hồ sơ hợp lệ.

### Bước 5: Bước 5 - Ký HĐLĐ, nộp bản sao và xin Thẻ tạm trú (TRC)
  - Nếu làm việc theo hình thức HĐLĐ: ký HĐLĐ bằng văn bản trước ngày dự kiến làm việc và gửi bản sao có chứng thực tới cơ quan đã cấp GPLĐ.
  - Phối hợp làm Thẻ tạm trú (ký hiệu LĐ1/LĐ2) và khai báo đóng BHXH/BHYT theo quy định.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thời hạn tối đa của Giấy phép lao động = 02 năm (chỉ được gia hạn 01 lần với thời hạn tối đa thêm 02 năm).
- Mốc thời gian vàng: Đăng tuyển lao động Việt Nam (>= 15 ngày trước khi giải trình) -> Nộp giải trình nhu cầu (>= 15 ngày trước khi sử dụng) -> Nộp hồ sơ cấp GPLĐ (>= 15 ngày trước khi làm việc).
- Ký HĐLĐ với NLĐ nước ngoài không được vượt quá thời hạn ghi trên Giấy phép lao động.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cho người nước ngoài vào làm việc trước khi có Giấy phép lao động (bị phạt tiền rất nặng cả doanh nghiệp và NLĐ, có thể bị trục xuất).
- [!] Quên bước đăng thông báo tuyển dụng lao động Việt Nam ít nhất 15 ngày trước khi nộp giải trình nhu cầu theo Nghị định 70/2023/NĐ-CP.
- [!] Giấy khám sức khỏe hoặc Phiếu lý lịch tư pháp quá hạn (6 tháng / 12 tháng) tại thời điểm nộp hồ sơ.

### Checklist đầu ra bắt buộc
- [ ] Lịch trình đếm ngược (Timeline) chuẩn hóa từng mốc 15 ngày từ đăng tuyển đến nhận Work Permit.
- [ ] Checklist hồ sơ cần hợp pháp hóa lãnh sự và dịch thuật công chứng gửi cho ứng viên nước ngoài.
- [ ] Hồ sơ Giải trình nhu cầu (Mẫu 01/PLI) và Hồ sơ đề nghị cấp GPLĐ (Mẫu 11/PLI).
- [ ] Thủ tục sau cấp phép: Ký HĐLĐ, gửi bản sao về Sở, đăng ký Thẻ tạm trú và báo tăng BHXH.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hr-foreign-worker-work-permit.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hr-foreign-worker-work-permit` (Windows) hoặc `~/.gemini/config/plugins/hr-foreign-worker-work-permit` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hr-foreign-worker-work-permit/` vào `.agents/skills/hr-foreign-worker-work-permit` hoặc `.claude/skills/hr-foreign-worker-work-permit`.

### Cấu trúc tệp trong Repository
```text
hr-foreign-worker-work-permit/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hr-foreign-worker-work-permit/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
