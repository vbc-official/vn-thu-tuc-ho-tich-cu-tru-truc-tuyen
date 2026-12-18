# Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông

> **Nhóm chuyên môn:** Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính | **Kho độc lập:** `vbc-official/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen` | **Giấy phép:** MIT

Hướng dẫn quy trình nộp hồ sơ đăng ký thường trú, tạm trú, khai sinh, kết hôn, trích lục hộ tịch trực tuyến trên Cổng Dịch vụ công và VNeID theo nhóm thủ tục liên thông.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 2 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 2 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 2 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Công dân hoặc bộ phận hành chính nhân sự hỗ trợ người lao động làm thủ tục tạm trú, xác nhận cư trú CT07/CT08 hoặc trích lục hộ tịch.
- Cần chuẩn bị đúng giấy tờ chứng minh chỗ ở hợp pháp và tờ khai CT01.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `vn-thu-tuc-ho-tich-cu-tru-truc-tuyen` để thực hiện: Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Cư trú số 68/2020/QH14 và Thông tư hướng dẫn mẫu CT01.
- Luật Hộ tịch và Nghị định 87/2020/NĐ-CP về Cơ sở dữ liệu hộ tịch điện tử.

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
| **Thủ tục thực hiện** | Đăng ký tạm trú, thường trú, xác nhận thông tin cư trú hay trích lục hộ tịch. |
| **Giấy tờ chứng minh** | Hợp đồng thuê nhà, sổ đỏ hoặc văn bản đồng ý của chủ hộ qua VNeID. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thủ tục thực hiện": "<Đăng ký tạm trú, thường trú, xác nhận thông tin >",
  "Giấy tờ chứng minh": "<Hợp đồng thuê nhà, sổ đỏ hoặc văn bản đồng ý của>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Chuẩn bị hồ sơ và xác nhận chủ hộ
  - Chuẩn bị bản chụp rõ nét giấy tờ chứng minh chỗ ở hợp pháp.
  - Yêu cầu chủ hộ xác nhận đồng ý trực tiếp qua ứng dụng VNeID hoặc ký tờ khai CT01.

### Bước 2: Nộp hồ sơ trực tuyến và nhận kết quả điện tử
  - Gửi hồ sơ trên Cổng Dịch vụ công Quốc gia hoặc Cổng DVC Bộ Công an.
  - Theo dõi thông báo xử lý trong 3-5 ngày làm việc và nhận kết quả bản điện tử.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Người đến sinh sống tại chỗ ở hợp pháp ngoài đơn vị hành chính cấp xã nơi thường trú từ 30 ngày trở lên phải đăng ký tạm trú.
- Chủ hộ có thể xác nhận đồng ý trực tiếp trên VNeID mà không cần ký giấy.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Thiếu chữ ký/xác nhận của chủ hộ hoặc chủ sở hữu nhà cho thuê.
- [!] Tải lên ảnh chụp mờ mất thông tin số thửa đất hoặc địa chỉ.

### Checklist đầu ra bắt buộc
- [ ] Đủ giấy tờ chứng minh chỗ ở hợp pháp và xác nhận chủ hộ
- [ ] Nộp hồ sơ DVC thành công và theo dõi hạn trả kết quả

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\vn-thu-tuc-ho-tich-cu-tru-truc-tuyen` (Windows) hoặc `~/.gemini/config/plugins/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen/` vào `.agents/skills/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen` hoặc `.claude/skills/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen`.

### Cấu trúc tệp trong Repository
```text
vn-thu-tuc-ho-tich-cu-tru-truc-tuyen/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
